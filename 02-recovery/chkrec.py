import sys, io, struct, gzip
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
img = open(r'<WORKDIR>\elev\bl\recovery_B171_bcb.img', 'rb').read()
print('magic', img[:8], 'size', len(img))
ks, ka, rs, ra, ss, sa, ta, ps = struct.unpack_from('<8I', img, 8)
print('ks', ks, 'rs', rs, 'ps', ps)
rd = img[2048 + ((ks + ps - 1) // ps * ps): 2048 + ((ks + ps - 1) // ps * ps) + rs]
data = gzip.decompress(rd)
print('cpio len', len(data))
# scan entries for init.rc and bcb.bin
pos = 0
found = {}
while True:
    if data[pos:pos+6] != b'070701': print('bad magic', pos); break
    f = [int(data[pos+6+i*8:pos+6+i*8+8], 16) for i in range(13)]
    ino, mode, uid, gid, nlink, mtime, filesize, devmaj, devmin, rdevmaj, rdevmin, namesize, check = f
    name = data[pos+110:pos+110+namesize-1].decode('ascii', 'replace')
    dpos = (pos + 110 + namesize + 3) & ~3
    if name == 'TRAILER!!!': break
    if name in ('init.rc', 'bcb.bin'):
        found[name] = data[dpos:dpos+filesize]
    pos = (dpos + filesize + 3) & ~3
rc = found['init.rc'].decode('utf-8')
print('--- init.rc has copy:', 'copy /bcb.bin' in rc, 'start bcbwrite:' , 'start bcbwrite' in rc, 'service bcbwrite:', 'service bcbwrite' in rc)
i = rc.find('write /sys/class/android_usb/android0/iSerial')
print(rc[i:i+400])
print('bcb.bin len', len(found['bcb.bin']), 'cmd', found['bcb.bin'][:16], 'rec', found['bcb.bin'][64:64+45])