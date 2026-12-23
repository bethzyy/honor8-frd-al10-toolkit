import struct, sys, io, re
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(sys.argv[1], 'rb').read()
base = 0x400000
def strat(v):
    o = v - base
    if o < 0 or o >= len(d): return None
    e = d.find(b'\0', o)
    s = d[o:min(e, o + 70)]
    if len(s) >= 2 and all(0x20 <= c < 0x7f for c in s):
        return s.decode()
    return None
o = int(sys.argv[2], 16) - base
end = int(sys.argv[3], 16) - base
while o < end:
    a, b = struct.unpack_from('<QQ', d, o)
    print('%x: %016x %016x  %s | %s' % (o + base, a, b, strat(a) or '', strat(b) or ''))
    o += 16