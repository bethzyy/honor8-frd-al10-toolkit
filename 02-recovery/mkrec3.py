"""v3: recovery-domain shell service that copies recovery logs to /sdcard (SD card) after 20s.
usage: mkrec3.py <orig_recovery.img> <ramdisk.cpio> <out.img>
"""
import sys, io, struct, gzip
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')

orig_img, cpio_path, out_path = sys.argv[1], sys.argv[2], sys.argv[3]

raw = open(cpio_path, 'rb').read()
pos = 0
entries = []
while True:
    if raw[pos:pos+6] not in (b'070701', b'070702'):
        raise SystemExit('bad cpio magic at %d' % pos)
    f = [int(raw[pos+6+i*8:pos+6+i*8+8], 16) for i in range(13)]
    (ino, mode, uid, gid, nlink, mtime, filesize, devmaj, devmin, rdevmaj, rdevmin, namesize, check) = f
    name = raw[pos+110:pos+110+namesize-1].decode('ascii')
    dpos = (pos + 110 + namesize + 3) & ~3
    data = raw[dpos:dpos+filesize]
    hdr = dict(ino=ino, mode=mode, uid=uid, gid=gid, nlink=nlink, mtime=mtime, devmaj=devmaj, devmin=devmin, rdevmaj=rdevmaj, rdevmin=rdevmin)
    if name == 'TRAILER!!!':
        break
    entries.append((hdr, name, data))
    pos = (dpos + filesize + 3) & ~3
print('cpio entries:', len(entries))

DIAG_SH = r'''#!/system/bin/sh
PATH=/system/bin:/sbin
log=/sdcard/diag_log.txt
echo "diag start" > $log 2>/dev/null
sleep 20
mount -t vfat /dev/block/mmcblk1p1 /sdcard 2>>$log
echo "mount rc=$?" >> $log 2>/dev/null
ls -l /cache/recovery >> $log 2>&1
ls -l /tmp >> $log 2>&1
mkdir -p /sdcard/diag 2>>$log
cp /cache/recovery/last_hota /sdcard/diag/last_hota 2>>$log
cp /cache/recovery/last_log /sdcard/diag/last_log 2>>$log
cp /cache/recovery/last_log.1 /sdcard/diag/last_log1 2>>$log
cp /cache/recovery/last_install /sdcard/diag/last_install 2>>$log
cp /cache/recovery/last_recovery_log_upload /sdcard/diag/last_recovery_log_upload 2>>$log
cp /cache/recovery/last_kmsg /sdcard/diag/last_kmsg 2>>$log
cp /tmp/recovery.log /sdcard/diag/recovery_log 2>>$log
cp /tmp/recovery_hw_install /sdcard/diag/recovery_hw_install 2>>$log
cp /splash2/kmsg_log /sdcard/diag/kmsg_log 2>>$log
sync
echo "diag done" >> $log
sleep 3
reboot
setprop sys.powerctl reboot
sleep 5
reboot -f
'''
print('diag.sh', len(DIAG_SH))

def patch_rc(txt):
    assert 'service diagsh' not in txt
    marker = "on boot\n    ifup lo\n"
    assert marker in txt, 'boot marker missing'
    txt = txt.replace(marker, "on boot\n    start diagsh\n    ifup lo\n", 1)
    svc = ("\nservice diagsh /system/bin/sh /diag.sh\n"
           "    user root\n"
           "    group root\n"
           "    oneshot\n"
           "    disabled\n"
           "    seclabel u:r:recovery:s0\n")
    txt = txt.rstrip('\n') + '\n' + svc
    return txt

maxino = max(h['ino'] for h, n, d in entries)
new_entries = []
for hdr, name, data in entries:
    if name == 'init.rc':
        t = data.decode('utf-8')
        t2 = patch_rc(t)
        data = t2.encode('utf-8')
        print('patched init.rc: %d -> %d' % (len(t), len(data)))
    new_entries.append((hdr, name, data))
    if name == 'init.rc':
        h = dict(ino=maxino + 1, mode=0o100755, uid=0, gid=0, nlink=1, mtime=0, devmaj=0, devmin=0, rdevmaj=0, rdevmin=0)
        new_entries.append((h, 'diag.sh', DIAG_SH.encode('utf-8')))

def entry_bytes(h, name, data):
    nb = name.encode('ascii') + b'\0'
    hdr = ('070701' + ''.join('%08x' % v for v in (h['ino'], h['mode'], h['uid'], h['gid'], h['nlink'], h['mtime'], len(data), h['devmaj'], h['devmin'], h['rdevmaj'], h['rdevmin'], len(nb), 0))).encode('ascii')
    out = hdr + nb
    out += b'\0' * ((4 - len(out) % 4) % 4)
    out += data
    out += b'\0' * ((4 - len(data) % 4) % 4)
    return out

out = b''.join(entry_bytes(h, n, d) for h, n, d in new_entries)
trailer_h = dict(ino=0, mode=0, uid=0, gid=0, nlink=1, mtime=0, devmaj=0, devmin=0, rdevmaj=0, rdevmin=0)
out += entry_bytes(trailer_h, 'TRAILER!!!', b'')
out += b'\0' * ((512 - len(out) % 512) % 512)
gz = gzip.compress(out, 9, mtime=0)
print('new ramdisk gzip size:', len(gz))

img = open(orig_img, 'rb').read()
assert img[:8] == b'ANDROID!'
ks, ka, rs, ra, ss, sa, ta, ps = struct.unpack_from('<8I', img, 8)
koff = 2048
kdata = img[koff:koff + ks]
kpad = (ks + ps - 1) // ps * ps
hdr = bytearray(img[:2048])
struct.pack_into('<I', hdr, 16, len(gz))
blob = bytes(hdr) + kdata + b'\0' * (kpad - ks) + gz
blob += b'\0' * ((ps - len(blob) % ps) % ps)
print('new image size:', len(blob))
if len(blob) > 67108864:
    raise SystemExit('too big')
open(out_path, 'wb').write(blob)
print('wrote', out_path)
