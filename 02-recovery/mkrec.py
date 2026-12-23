"""Build a patched B171 recovery boot image that writes the HOTA BCB to misc via init.rc.
usage: mkrec.py <orig_recovery.img> <ramdisk.cpio> <bcb.bin> <out.img>
"""
import sys, io, struct, gzip, os
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')

orig_img = sys.argv[1]
cpio_path = sys.argv[2]
bcb_path = sys.argv[3]
out_path = sys.argv[4]

# ---------- parse cpio newc ----------
raw = open(cpio_path, 'rb').read()
pos = 0
entries = []  # (hdr_fields dict, name, data)
while True:
    if raw[pos:pos+6] not in (b'070701', b'070702'):
        raise SystemExit('bad cpio magic at %d' % pos)
    f = [int(raw[pos+6+i*8:pos+6+i*8+8], 16) for i in range(13)]
    (ino, mode, uid, gid, nlink, mtime, filesize, devmaj, devmin, rdevmaj, rdevmin, namesize, check) = f
    name = raw[pos+110:pos+110+namesize-1].decode('ascii')
    dpos = pos + 110 + namesize
    dpos = (dpos + 3) & ~3
    data = raw[dpos:dpos+filesize]
    hdr = dict(ino=ino, mode=mode, uid=uid, gid=gid, nlink=nlink, mtime=mtime, devmaj=devmaj, devmin=devmin, rdevmaj=rdevmaj, rdevmin=rdevmin)
    if name == 'TRAILER!!!':
        break
    entries.append((hdr, name, data))
    pos = (dpos + filesize + 3) & ~3
print('cpio entries:', len(entries))

# ---------- modify init.rc ----------
def patch_rc(txt):
    assert 'copy /bcb.bin' not in txt
    marker = "\n    write /sys/class/android_usb/android0/iSerial ${ro.serialno}\n"
    assert marker in txt, 'marker not found in init.rc'
    add = ("\n    copy /bcb.bin /dev/block/platform/hi_mci.0/by-name/misc\n"
           "    start bcbwrite\n")
    txt = txt.replace(marker, marker + add, 1)
    svc = ("\nservice bcbwrite /system/bin/dd if=/bcb.bin of=/dev/block/platform/hi_mci.0/by-name/misc bs=4096 count=1\n"
           "    user root\n"
           "    group root\n"
           "    oneshot\n"
           "    disabled\n"
           "    seclabel u:r:recovery:s0\n")
    txt = txt.rstrip('\n') + '\n' + svc
    return txt

bcb = open(bcb_path, 'rb').read()
assert len(bcb) == 4096
maxino = max(h['ino'] for h, n, d in entries)

new_entries = []
for hdr, name, data in entries:
    if name == 'init.rc':
        txt = data.decode('utf-8')
        txt2 = patch_rc(txt)
        data = txt2.encode('utf-8')
        print('patched init.rc: %d -> %d bytes' % (len(txt), len(data)))
    new_entries.append((hdr, name, data))
    if name == 'init.rc':
        # add new files right after init.rc (root dir)
        h = dict(ino=maxino + 1, mode=0o100644, uid=0, gid=0, nlink=1, mtime=0, devmaj=0, devmin=0, rdevmaj=0, rdevmin=0)
        new_entries.append((h, 'bcb.bin', bcb))

# ---------- rebuild cpio ----------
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
# pad to 512
out += b'\0' * ((512 - len(out) % 512) % 512)
print('new cpio size:', len(out), '(orig', len(raw), ')')
gz = gzip.compress(out, 9, mtime=0)
print('new ramdisk gzip size:', len(gz))

# ---------- build boot image ----------
img = open(orig_img, 'rb').read()
assert img[:8] == b'ANDROID!'
ks, ka, rs, ra, ss, sa, ta, ps = struct.unpack_from('<8I', img, 8)
koff = 2048
kdata = img[koff:koff + ks]
kpad = (ks + ps - 1) // ps * ps
assert img[koff + ks:koff + kpad] == b'\0' * (kpad - ks), 'kernel padding not zero'

hdr = bytearray(img[:2048])
struct.pack_into('<I', hdr, 16, len(gz))  # ramdisk_size
# keep everything else (cmdline, id, etc.)

blob = bytes(hdr) + kdata + b'\0' * (kpad - ks) + gz
blob += b'\0' * ((ps - len(blob) % ps) % ps)
print('new image size:', len(blob), 'partition 67108864')
if len(blob) > 67108864:
    raise SystemExit('image too big')
open(out_path, 'wb').write(blob)
print('wrote', out_path)
