import struct, sys, io, re
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
p = sys.argv[1]
d = open(p, 'rb').read()
targets = [int(x, 16) for x in sys.argv[2:]]
base = 0x400000
# 64-bit pointer table refs
for t in targets:
    needle = struct.pack('<Q', t)
    for m in re.finditer(re.escape(needle), d):
        print('ptr to %x at file %x (vaddr %x)' % (t, m.start(), m.start() + base))
    needle32 = struct.pack('<I', t)
    for m in re.finditer(re.escape(needle32), d):
        if (m.start() + base) < 0x5d35e0:
            print('ptr32 to %x at vaddr %x' % (t, m.start() + base))
# instruction scan: add xN, xN, #imm  where imm == (t & 0xfff) preceded within 6 instrs by adrp to page
words = struct.unpack_from('<%dI' % (0x1d1c50 // 4), d, 0)
for t in targets:
    page = t & ~0xfff
    lo = t & 0xfff
    for i, w in enumerate(words):
        if (w & 0xFF800000) == 0x91000000 and ((w >> 10) & 0xFFF) == lo:
            rn = (w >> 5) & 31
            for j in range(max(0, i - 8), i):
                k = words[j]
                if (k & 0x9F000000) == 0x90000000 and (k & 31) == rn:
                    imm = (((k >> 5) & 0x7FFFF) << 2) | ((k >> 29) & 3)
                    if imm & (1 << 20):
                        imm -= 1 << 21
                    va = base + j * 4
                    if (va & ~0xFFF) + (imm << 12) == page:
                        print('adrp+add -> %x at vaddr %x' % (t, base + i * 4))
                        break