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
for pat in [b'Failed to check the update files.', b'Failed to apply the differential update file.', b'Failed to decompress the update package.']:
    i = d.find(pat)
    print(pat, hex(i), [hex(x) for x in refs_to(i)])
# also list all strings on page 0x145000 that look like error msgs
for m in re.finditer(rb'[\x20-\x7e]{8,}', d[0x144e00:0x145600]):
    print('%x %s' % (0x144e00 + m.start(), m.group().decode()[:110]))