import re, sys, io, struct
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
# usage: bl_xref.py <bin> <substr> [substr...]   -> find strings and ADRP+ADD xrefs (file offsets)
path = sys.argv[1]
d = open(path, 'rb').read()
n = len(d)
words = struct.unpack_from('<%dI' % (n // 4), d, 0)


def adrp_add_refs():
    refs = {}
    for i in range(len(words) - 10):
        w = words[i]
        if (w & 0x9F000000) != 0x90000000:
            continue
        rd = w & 31
        immlo = (w >> 29) & 3
        immhi = (w >> 5) & 0x7FFFF
        imm = (immhi << 2) | immlo
        if imm & (1 << 20):
            imm -= (1 << 21)
        pc_off = i * 4
        page = (pc_off & ~0xFFF) + (imm << 12)
        for j in range(1, 9):
            w2 = words[i + j]
            if (w2 & 0xFF800000) == 0x91000000 and ((w2 >> 5) & 31) == rd:
                off = page + ((w2 >> 10) & 0xFFF)
                refs.setdefault(off, []).append((pc_off, j))
                break
            if (w2 & 0xFC000000) == 0x94000000 or (w2 & 0xFFFFFC1F) == 0xD61F0000:
                break
    return refs


refs = adrp_add_refs()
for s in sys.argv[2:]:
    sb = s.encode('utf-8')
    hits = [m.start() for m in re.finditer(re.escape(sb), d)]
    print('==== %r hits %d' % (s, len(hits)))
    for h in hits:
        # walk back to the start of the string
        st = h
        while st > 0 and 0x20 <= d[st - 1] < 0x7f:
            st -= 1
        txt = d[st:d.find(b'\0', st)].decode('ascii', 'replace')
        r = refs.get(st, [])
        print('  str@%06x (+%d) xrefs %s : %s' % (st, h - st, ['%06x(+%d)' % x for x in r[:12]], txt[:110]))
