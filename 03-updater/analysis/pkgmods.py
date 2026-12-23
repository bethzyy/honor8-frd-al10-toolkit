import struct, sys, io
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
f = open(sys.argv[1], 'rb')
pos = 0x5c
n = 0
while n < 60:
    f.seek(pos)
    h = f.read(0x100)
    if len(h) < 0x62: break
    magic, hlen, one = struct.unpack_from('<III', h, 0)
    dlen = struct.unpack_from('<I', h, 0x18)[0]
    name = h[0x3c:0x4c].split(b'\0')[0].decode('ascii', 'replace')
    extra = ''
    if name in ('CURVER', 'VERLIST', 'PACKAGE_TYPE'):
        f.seek(pos + hlen); extra = ' = %r' % f.read(min(dlen, 200))
    print('#%2d off=%#x hlen=%-7d dlen=%-10d %s%s' % (n, pos, hlen, dlen, name, extra))
    if magic != 0xa55aaa55:
        print('bad magic at %x: %08x' % (pos, magic)); break
    pos += hlen + dlen
    pos = (pos + 3) & ~3
    n += 1