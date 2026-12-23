import struct, sys, io
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
f = open(r'<WORKDIR>\UPDATE_B391.app', 'rb')
d = f.read(0x100)
print('pkg head:', d[:0x5c].hex())
pos = 0x5c
n = 0
while n < 40:
    f.seek(pos)
    h = f.read(0x100)
    if len(h) < 0x62: break
    magic, hlen, one = struct.unpack_from('<III', h, 0)
    dlen = struct.unpack_from('<I', h, 0x18)[0]
    name = h[0x3c:0x4c].split(b'\0')[0].decode('ascii', 'replace')
    u16_5e = struct.unpack_from('<H', h, 0x5e)[0]
    u32_48 = struct.unpack_from('<I', h, 0x48)[0]
    print('#%2d off=%#x magic=%08x hlen=%d one=%d dlen=%d name=%-18s u16@5e=%d u32@48=%#x u32@50=%#x u32@54=%#x u32@58=%#x' % (n, pos, magic, hlen, one, dlen, name, u16_5e, u32_48, struct.unpack_from('<I', h, 0x50)[0], struct.unpack_from('<I', h, 0x54)[0], struct.unpack_from('<I', h, 0x58)[0]))
    pos += hlen
    if hlen < 0x62 or magic != 0xa55aaa55:
        print('bad'); break
    pos += dlen
    pos = (pos + 3) & ~3
    n += 1
