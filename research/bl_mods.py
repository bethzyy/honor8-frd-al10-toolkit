import struct, sys, io
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(r'<WORKDIR>\elev\bl\fastboot_B171.bin', 'rb').read()
syms = {}
for line in open(r'<WORKDIR>\elev\bl\fastboot_B171.bin.syms.txt', encoding='utf-8'):
    p = line.split(None, 5)
    if len(p) >= 6: syms.setdefault(int(p[0], 16), p[5].strip())
def q(a): return struct.unpack_from('<Q', d, a)[0]
for modname, modaddr in (('secboot', 0x252278), ('kernel', 0x2522c0), ('rescue', 0x252298), ('load_kernel_ops', 0x24e6c0)):
    print('== module %s @%06x' % (modname, modaddr))
    base = modaddr
    for i in range(0, 0x60, 8):
        v = q(base + i)
        s = ''
        if v < len(d):
            raw = d[v:v+24]
            try:
                txt = raw.split(b'\0')[0].decode('ascii')
                if txt.isprintable() and len(txt) > 1: s = 'str "%s"' % txt
            except Exception: pass
        print('  +%#04x -> %06x %s %s' % (i, v, syms.get(v, ''), s))
    # follow first code pointer as ops table and dump
    for i in range(0, 0x40, 8):
        v = q(base + i)
        if 0x60000 < v < 0x180000:
            print('  ops table at %06x:' % v)
            for j in range(0, 0x80, 8):
                fv = q(v + j)
                if not (0x60000 < fv < 0x180000): break
                print('     ops[%2d] -> %06x %s' % (j // 8, fv, syms.get(fv, '')))