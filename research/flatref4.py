import struct, sys, io, re
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(sys.argv[1], 'rb').read()
for t in [0x1453d8, 0x145390, 0x145370]:
    for size, fmt in ((8, '<Q'), (4, '<I')):
        n = struct.pack(fmt, t)
        hits = [m.start() for m in re.finditer(re.escape(n), d)]
        print('%x size%d: %s' % (t, size, [hex(h) for h in hits[:10]]))
# maybe error stacks composed at runtime from code list; find references to the HOTA string table via nearby strings: search xrefs to "HOTA_ERR_STACK:" at 0x144f70 (generic format)
words = struct.unpack_from('<%dI' % (len(d)//4), d, 0)
for t in [0x144f70]:
    page = t & ~0xfff; lo = t & 0xfff
    cnt = 0
    for k, w in enumerate(words):
        if (w & 0xFF800000) == 0x91000000 and ((w >> 10) & 0xFFF) == lo:
            rn = (w >> 5) & 31
            for j in range(max(0, k-8), k):
                a = words[j]
                if (a & 0x9F000000) == 0x90000000 and (a & 31) == rn:
                    imm = (((a >> 5) & 0x7FFFF) << 2) | ((a >> 29) & 3)
                    if imm & (1 << 20): imm -= 1 << 21
                    va = j * 4
                    if (va & ~0xFFF) + (imm << 12) == page:
                        print('generic Ref at %x' % (k * 4)); cnt += 1