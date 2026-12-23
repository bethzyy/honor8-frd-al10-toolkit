"""Build v2 B171 recovery: init.rc reads BCB from /sdcard/bcb.bin and copies diagnostics to SD card.
usage: mkrec2.py <orig_recovery.img> <ramdisk.cpio> <out.img>
"""
import sys, io, struct, gzip
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')

orig_img = sys.argv[1]
cpio_path = sys.argv[2]
out_path = sys.argv[3]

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

patch = """
    mount vfat /dev/block/mmcblk1p1 /sdcard rw
    copy /sdcard/bcb.bin /dev/block/platform/hi_mci.0/by-name/misc
    mount ext4 /dev/block/platform/hi_mci.0/by-name/cache /cache
    copy /cache/recovery/last_hota /sdcard/diag_last_hota
    copy /cache/recovery/last_hota /splash2/diag_last_hota
    copy /cache/recovery/last_log /sdcard/diag_last_log
    copy /cache/recovery/last_log /splash2/diag_last_log
    copy /cache/recovery/last_log.1 /sdcard/diag_last_log1
    copy /cache/recovery/last_install /sdcard/diag_last_install
    copy /cache/recovery/last_recovery_log_upload /sdcard/diag_last_recovery_log_upload
    copy /cache/recovery/last_kmsg /sdcard/diag_last_kmsg
"""

def patch_rc(txt):
    assert 'copy /sdcard/bcb.bin' not in txt
    marker = "\n    write /sys/class/android_usb/android0/iSerial ${ro.serialno}\n"
    assert marker in txt, 'marker not found in init.rc'
    txt = txt.replace(marker, marker + patch, 1)
    return txt

new_entries = []
for hdr, name, data in entries:
    if name == 'init.rc':
        t = data.decode('utf-8')
        t2 = patch_rc(t)
        data = t2.encode('utf-8')
        print('patched init.rc: %d -> %d' % (len(t), len(data)))
    new_entries.append((hdr, name, data))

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
