import struct, sys, io, re
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(sys.argv[1], 'rb').read()
base = 0x400000
def strat(v):
    o = v - base
    if o < 0 or o >= len(d): return None
    e = d.find(b'\0', o)
    s = d[o:min(e, o + 60)]
    if len(s) >= 2 and all(0x20 <= c < 0x7f for c in s):
        return s.decode()
    return None
# find pointers to the UPDATE: strings
for tgt in [0x52e9b8, 0x52e9fc, 0x52ea06, 0x52ea15, 0x52ea20]:
    nd = struct.pack('<Q', tgt)
    for m in re.finditer(re.escape(nd), d):
        va = m.start() + base
        print('str %s ptr at %x' % (strat(tgt), va))
        o = m.start()
        for k in range(o, o + 0x28 * 8, 0x28):
            vals = struct.unpack_from('<5Q', d, k)
            nm = strat(vals[0])
            if nm:
                print('   entry @%x: %-16s pre=%x upd=%x post=%x type=%d' % (k + base, nm, vals[1], vals[2], vals[3], vals[4]))
        break