import sys, io, struct, re
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
import capstone
# usage: dis.py <bin> <start_hex> <end_hex>   (file offsets; AArch64)
path = sys.argv[1]
a = int(sys.argv[2], 16)
b = int(sys.argv[3], 16)
d = open(path, 'rb').read()
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.detail = False
code = d[a:b]


def strat(off):
    if off < 0 or off >= len(d):
        return None
    e = d.find(b'\0', off)
    s = d[off:min(e, off + 90)]
    if len(s) >= 2 and all(0x20 <= c < 0x7f or c in (9, 10, 13) for c in s):
        return s.decode('ascii', 'replace')
    return None


pend = {}
syms = {}
funcs = []
try:
    import os
    sp = path + '.syms.txt'
    if os.path.exists(sp):
        for line in open(sp, encoding='utf-8'):
            p = line.split(None, 5)
            if len(p) >= 6:
                sa = int(p[0], 16); sz = int(p[1])
                syms.setdefault(sa, p[5].strip())
                if sz:
                    funcs.append((sa, sa + sz, p[5].strip()))
    funcs.sort()
except Exception as ex:
    print('syms load failed', ex)


def fname(t):
    if t in syms:
        return syms[t]
    import bisect
    i = bisect.bisect_right(funcs, (t, 1 << 62, '\xff')) - 1
    if i >= 0 and funcs[i][0] <= t < funcs[i][1]:
        return '%s+0x%x' % (funcs[i][2], t - funcs[i][0])
    return None


label_pending = False
for ins in md.disasm(code, a):
    off = ins.address
    if off in syms and off != a:
        print('%s:' % syms[off])
    note = ''
    m = ins.mnemonic
    if m == 'adrp':
        pend[ins.op_str.split(',')[0].strip()] = int(ins.op_str.split('#')[1], 0)
    elif m == 'add' and '#' in ins.op_str:
        p = [x.strip() for x in ins.op_str.split(',')]
        if len(p) == 3 and p[0] in pend and p[1] == p[0]:
            try:
                t = pend[p[0]] + int(p[2].lstrip('#'), 0)
                s = strat(t)
                note = '  ; -> %06x%s' % (t, (' "%s"' % s) if s else '')
                pend[p[0]] = t
            except ValueError:
                pass
    elif m in ('bl', 'b') or m.startswith('b.') or m in ('ret', 'cbz', 'cbnz', 'tbz', 'tbnz'):
        if m in ('bl', 'b') or m.startswith('b.'):
            try:
                t = int(ins.op_str.lstrip('#'), 0)
                note = '  ; => %06x%s' % (t, (' <%s>' % fname(t)) if fname(t) else '')
            except ValueError:
                pass
        if m in ('ret',):
            pend.clear()
    print('%06x  %08x  %-8s %s%s' % (off, struct.unpack_from('<I', d, off)[0], ins.mnemonic, ins.op_str, note))
