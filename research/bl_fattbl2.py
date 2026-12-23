import struct, sys, io
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(r'<WORKDIR>\elev\bl\fastboot_B171.bin', 'rb').read()
syms = {}
for line in open(r'<WORKDIR>\elev\bl\fastboot_B171.bin.syms.txt', encoding='utf-8'):
    p = line.split(None, 5)
    if len(p) >= 6: syms.setdefault(int(p[0], 16), p[5].strip())
p = struct.unpack_from('<Q', d, 0x251408)[0]
print('[0x251408] -> %06x %s' % (p, syms.get(p, '')))
for i in range(0, 0xa0, 8):
    v = struct.unpack_from('<Q', d, p + i)[0]
    print('  ops[%2d] +%#05x -> %06x %s' % (i // 8, i, v, syms.get(v, '')))