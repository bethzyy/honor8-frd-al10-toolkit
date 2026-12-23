import struct, sys, io
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(r'<WORKDIR>\elev\bl\fastboot_B171.bin', 'rb').read()
syms = {}
for line in open(r'<WORKDIR>\elev\bl\fastboot_B171.bin.syms.txt', encoding='utf-8'):
    p = line.split(None, 5)
    if len(p) >= 6: syms.setdefault(int(p[0], 16), p[5].strip())
def q(a): return struct.unpack_from('<Q', d, a)[0]
def s(v):
    raw = d[v:v+40].split(b'\0')[0]
    try:
        t = raw.decode('ascii')
        return 'str "%s"' % t if t.isprintable() and len(t) > 1 else ''
    except Exception: return ''
def dump(name, pv, n=0x40):
    print('== %s prv @%06x' % (name, pv))
    for i in range(0, 0x30, 8):
        v = q(pv + i)
        print('  +%#04x -> %06x %s %s' % (i, v, syms.get(v, ''), s(v)))
    ops = q(pv + 0x10)
    print('  ops table %06x:' % ops)
    for j in range(0, n, 8):
        fv = q(ops + j)
        if not (0x60000 < fv < 0x180000):
            print('     [%2d] -> %06x %s %s (stop)' % (j // 8, fv, syms.get(fv, ''), s(fv))); break
        print('     ops[%2d] -> %06x %s' % (j // 8, fv, syms.get(fv, '')))
dump('secboot', 0x24baf0, 0x90)
dump('rescue', 0x24e578, 0x40)
dump('load_kernel', 0x24e6a0, 0x40)
dump('seclock?', q(0x25eea8) if False else 0x24f370, 0x40)