import struct, sys, os, re

path = sys.argv[1]
outdir = sys.argv[2] if len(sys.argv) > 2 and sys.argv[2] != '-' else None
maxdump = int(sys.argv[3]) if len(sys.argv) > 3 else 32 * 1024 * 1024
f = open(path, 'rb')
size = os.path.getsize(path)

def align4(v):
    return (v + 3) & ~3

pos = 0x5c
entries = []
while pos + 16 <= size:
    f.seek(pos)
    eh = f.read(0x100)
    if len(eh) < 0x4C or eh[0:2] != b'\x55\xaa':
        print('stop: bad magic at 0x%X' % pos)
        break
    hlen = struct.unpack_from('<I', eh, 4)[0]
    img_id = struct.unpack_from('<I', eh, 0x14)[0]
    length = struct.unpack_from('<I', eh, 0x18)[0]
    name = eh[0x3C:0x4C].split(b'\0')[0].decode('ascii', 'replace')
    data = pos + align4(hlen)
    fs = ''
    if length > 0 and data + 512 <= size:
        f.seek(data)
        head = f.read(1024)
        if head[510:512] == b'\x55\xAA':
            if head[0] in (0xEB, 0xE9):
                if head[0x36:0x3E].startswith(b'FAT'):
                    fs = head[0x36:0x3E].decode('ascii', 'replace').strip()
                elif head[0x52:0x5A].startswith(b'FAT'):
                    fs = head[0x52:0x5A].decode('ascii', 'replace').strip()
                else:
                    fs = 'boot?'
                fs += ' OEM=' + head[3:11].decode('ascii', 'replace')
            else:
                fs = 'MBR/GPT 55AA first=' + head[:8].hex()
        elif head[0x438:0x43A] == b'\x53\xEF':
            fs = 'ext4'
        elif head[:4] == b'\xd0\x0d\xfe\xed' or head[:4] == b'\x27\x05\x19\x56':
            fs = 'Android boot img'
        elif head[:8] == b'AVBf\x00\x00\x00\x00':
            fs = 'AVB'
        elif head[:2] == b'\x1f\x8b':
            fs = 'gzip'
        elif head[:4] == b'\x02\x00\x00\x00' or head[:4] == b'\x00\x00\x00\x02':
            fs = 'sparse?'
        else:
            fs = 'first=' + head[:12].hex() + ' nz=' + str(next((i for i, b in enumerate(head) if b), -1))
    entries.append((name, img_id, data, length, fs, hlen))
    nxt = align4(data + length)
    if nxt <= pos:
        print('bad next', nxt, pos)
        break
    pos = nxt

for name, img_id, data, length, fs, hlen in entries:
    print('%-16s id=%3d off=%12d len=%12d hlen=%3d %s' % (name, img_id, data, length, hlen, fs))

if outdir:
    os.makedirs(outdir, exist_ok=True)
    for name, img_id, data, length, fs, hlen in entries:
        if length == 0:
            continue
        f.seek(data)
        d = f.read(min(length, maxdump))
        with open(os.path.join(outdir, re.sub(r'[^A-Za-z0-9_.-]', '_', name) + '.img'), 'wb') as o:
            o.write(d)
    print('dumped to', outdir)
