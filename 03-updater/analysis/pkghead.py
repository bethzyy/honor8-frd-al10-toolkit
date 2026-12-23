import struct, sys, io
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
f = open(sys.argv[1], 'rb')
pos = 0x5c
n = 0
while n < 12:
    f.seek(pos)
    h = f.read(0x100)
    if len(h) < 0x62: break
    magic, hlen, one = struct.unpack_from('<III', h, 0)
    dlen = struct.unpack_from('<I', h, 0x18)[0]
    name = h[0x3c:0x4c].split(b'\0')[0].decode('ascii', 'replace')
    if name in ('CURVER', 'VERLIST', 'PACKAGE_TYPE'):
        f.seek(pos + hlen)
        data = f.read(min(dlen, 512))
        print('%s: %r' % (name, data))
    if magic != 0xa55aaa55:
        print('bad magic at %x: %08x' % (pos, magic)); break
    pos += hlen + dlen
    pos = (pos + 3) & ~3
    n += 1