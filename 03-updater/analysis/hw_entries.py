import struct, sys, io, os
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
path = sys.argv[1]
f = open(path, 'rb')
def rd(off, n):
    f.seek(off); return f.read(n)
pos = 0x5c
want = sys.argv[2].split(',') if len(sys.argv) > 2 else ['CURVER', 'VERLIST', 'PACKAGE_TYPE', 'RECOVERY']
while True:
    eh = rd(pos, 0x100)
    if eh[0:2] != b'\x55\xaa': break
    hlen = struct.unpack_from('<I', eh, 4)[0]
    length = struct.unpack_from('<I', eh, 0x18)[0]
    name = eh[0x3C:0x4C].split(b'\0')[0].decode('ascii', 'replace')
    data = pos + ((hlen + 3) & ~3)
    if name in want:
        print('=====', name, 'hlen', hlen, 'len', length)
        print('header hex (0x5C):', eh[:0x5c].hex())
        print('header ascii:', ''.join(chr(c) if 32 <= c < 127 else '.' for c in eh[:0x5c]))
        print('header tail (last 32):', eh[hlen-32:hlen].hex())
        if length <= 4096:
            b = rd(data, length)
            print('data:', b)
        else:
            print('data head:', rd(data, 96).hex())
    pos = ((data + length + 3) & ~3)
    if pos >= os.path.getsize(path): break
