import struct, sys, io
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(sys.argv[1], 'rb').read()
targets = set(int(x, 16) for x in sys.argv[2:])
n = len(d) // 4
words = struct.unpack_from('<%dI' % n, d, 0)
for i, w in enumerate(words):
    if (w & 0x7C000000) == 0x14000000:
        imm = w & 0x3FFFFFF
        if imm & (1 << 25): imm -= 1 << 26
        t = i * 4 + imm * 4
        if t in targets:
            print('%s -> %x from %x' % ('bl' if (w >> 31) else 'b', t, i * 4))