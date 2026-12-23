import sys, io, re, struct
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(sys.argv[1], 'rb').read()
s = d.find(b'bootchart_init\x00')
print('str at', hex(s))
nd = struct.pack('<Q', s)
hits = [m.start() for m in re.finditer(re.escape(nd), d)]
print('ptrs at', [hex(h) for h in hits])
for h in hits:
    for start in range(h - 16, h + 32, 8):
        vals = struct.unpack_from('<4Q', d, start)
        names = []
        for v in vals[:2]:
            if 0 <= v < len(d):
                e = d.find(b'\0', v)
                t = d[v:e]
                names.append(t.decode('ascii','replace') if all(32 <= c < 127 for c in t) and 0 < len(t) < 40 else '?')
            else: names.append('?')
        print('%x: %s | %s' % (start, names[0], names[1]))