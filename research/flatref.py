import struct, sys, io
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(sys.argv[1], 'rb').read()
targets = [int(x, 16) for x in sys.argv[2:]]
words = struct.unpack_from('<%dI' % (len(d) // 4), d, 0)
for t in targets:
    page = t & ~0xfff; lo = t & 0xfff
    for k, w in enumerate(words):
        if (w & 0xFF800000) == 0x91000000 and ((w >> 10) & 0xFFF) == lo:
            rn = (w >> 5) & 31
            for j in range(max(0, k - 8), k):
                a = words[j]
                if (a & 0x9F000000) == 0x90000000 and (a & 31) == rn:
                    imm = (((a >> 5) & 0x7FFFF) << 2) | ((a >> 29) & 3)
                    if imm & (1 << 20): imm -= 1 << 21
                    va = j * 4
                    if (va & ~0xFFF) + (imm << 12) == page:
                        print('%x ref at %x' % (t, k * 4))