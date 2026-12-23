import struct, sys, io, re
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(sys.argv[1], 'rb').read()
base = 0x400000
n = 0x12e008 // 4
words = struct.unpack_from('<%dI' % n, d, 0)
page = int(sys.argv[2], 16)
cnt = 0
for i, k in enumerate(words):
    if (k & 0x9F000000) == 0x90000000:
        imm = (((k >> 5) & 0x7FFFF) << 2) | ((k >> 29) & 3)
        if imm & (1 << 20):
            imm -= 1 << 21
        va = base + i * 4
        if (va & ~0xFFF) + (imm << 12) == page:
            rn = k & 31
            # find following add with same reg within 12 instrs
            for j in range(i + 1, min(i + 13, n)):
                w = words[j]
                if (w & 0xFF800000) == 0x91000000 and ((w >> 5) & 31) == rn:
                    print('adrp@%x add@%x -> %x' % (va, base + j * 4, page + ((w >> 10) & 0xFFF)))
                    cnt += 1
                    break
                if (w & 0xFFC00000) == 0xF9400000 and ((w >> 5) & 31) == rn:
                    print('adrp@%x ldr@%x [%x]' % (va, base + j * 4, page + ((w >> 10) & 0xFFF) * 8))
                    break
print('count', cnt)