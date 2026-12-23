import struct, sys, io
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(r'<WORKDIR>\elev\bl\fastboot_B171.bin', 'rb').read()
syms = {}
for line in open(r'<WORKDIR>\elev\bl\fastboot_B171.bin.syms.txt', encoding='utf-8'):
    p = line.split(None, 5)
    if len(p) >= 6: syms[int(p[0], 16)] = p[5].strip()
want = 0x139650
for off in range(0x180000, 0x260000, 8):
    v = struct.unpack_from('<Q', d, off)[0]
    if v == want:
        base = off - 0x40
        print('table near %06x' % off)
        for i in range(0, 0x100, 8):
            a = base + i
            v = struct.unpack_from('<Q', d, a)[0]
            if v < 0x400000:
                print('  [%3d] +%#05x @%06x -> %06x %s' % (i // 8, i, a, v, syms.get(v, '')))