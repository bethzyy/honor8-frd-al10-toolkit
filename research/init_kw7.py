import sys, io, struct
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(sys.argv[1], 'rb').read()
base = 0x400000
h = 0x125858
for k in range(0, 120):
    a, b, c = struct.unpack_from('<QQQ', d, h + k * 24)
    if not (0 <= a - base < len(d)): break
    t0 = d[a - base:d.find(b'\0', a - base)]
    if not (0 < len(t0) < 30 and all(32 <= ch < 127 for ch in t0)): break
    print('%-24s func=%x nargs=%x' % (t0.decode(), b, c))