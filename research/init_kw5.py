import sys, io, struct, re
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(sys.argv[1], 'rb').read()
base = 0x400000
s = d.find(b'bootchart_init\x00') + base
nd = struct.pack('<Q', s)
hits = [m.start() for m in re.finditer(re.escape(nd), d)]
print('str vaddr %x, ptr at %s' % (s, [hex(h) for h in hits]))
for h in hits:
    # dump table of {name_ptr, func_ptr} pairs
    for k in range(-4, 70):
        a, b = struct.unpack_from('<QQ', d, h - 16 + k * 8)
        nm = '?'
        if 0 <= a - base < len(d):
            e = d.find(b'\0', a - base)
            t = d[a - base:e]
            if 0 < len(t) < 40 and all(32 <= c < 127 for c in t): nm = t.decode()
        print('  %x: %x %-14s -> %x' % (h - 16 + k * 8, a, nm, b))
    break