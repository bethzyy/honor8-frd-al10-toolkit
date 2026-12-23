import sys, io, re, struct
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(sys.argv[1], 'rb').read()
words = struct.unpack_from('<%dI' % (len(d)//4), d, 0)
def refs_to(t):
    page = t & ~0xfff; lo = t & 0xfff
    out = []
    for k, w in enumerate(words):
        if (w & 0xFF800000) == 0x91000000 and ((w >> 10) & 0xFFF) == lo:
            rn = (w >> 5) & 31
            for j in range(max(0, k-12), k):
                a = words[j]
                if (a & 0x9F000000) == 0x90000000 and (a & 31) == rn:
                    imm = (((a >> 5) & 0x7FFFF) << 2) | ((a >> 29) & 3)
                    if imm & (1 << 20): imm -= 1 << 21
                    va = j * 4
                    if (va & ~0xFFF) + (imm << 12) == page:
                        out.append(k * 4); break
    return out
for t in [0x145520, 0x1453d8, 0x1453f8, 0x145428, 0x145390, 0x1453b0]:
    print('%x refs %s' % (t, [hex(x) for x in refs_to(t)]))