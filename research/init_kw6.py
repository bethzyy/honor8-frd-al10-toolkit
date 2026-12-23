import sys, io, struct
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(sys.argv[1], 'rb').read()
base = 0x400000
h = 0x125858
# entries are 32 bytes: name, func, nargs, next?
for k in range(0, 140):
    a, b, c, e = struct.unpack_from('<QQQQ', d, h + k * 32)
    if 0 <= a - base < len(d):
        t0 = d[a - base:d.find(b'\0', a - base)]
        if 0 < len(t0) < 30 and all(32 <= ch < 127 for ch in t0):
            print('%-24s func=%x nargs=%x' % (t0.decode(), b, c))
        else:
            break
    else:
        break