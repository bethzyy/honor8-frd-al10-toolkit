import struct, sys, io
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(r'<WORKDIR>\elev\bl\fastboot_B171.bin', 'rb').read()
syms = {}
for line in open(r'<WORKDIR>\elev\bl\fastboot_B171.bin.syms.txt', encoding='utf-8'):
    p = line.split(None, 5)
    if len(p) >= 6: syms.setdefault(int(p[0], 16), p[5].strip())
def q(a): return struct.unpack_from('<Q', d, a)[0]
def dump(name, ops, n=0x80):
    print('== %s ops @%06x' % (name, ops))
    for j in range(0, n, 8):
        fv = q(ops + j)
        print('   ops[%2d] +%#05x -> %06x %s' % (j // 8, j, fv, syms.get(fv, '')))
dump('secboot', 0x24bb10, 0x90)
dump('rescue', 0x24e598, 0x40)