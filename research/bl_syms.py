import re, sys, io
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
# usage: bl_syms.py <bin> [substr...]   -> extract nm-style symbol listing from the image
path = sys.argv[1]
d = open(path, 'rb').read()
pat = re.compile(rb'([0-9a-f]{16})\s+([a-zA-Z])\s+([A-Za-z])\s+(\S+)\s+([0-9a-f]{16})\s+([^\x00\n\r]+?)(?=\x00|\n|\r|[0-9a-f]{16}\s+[a-zA-Z]\s)')
syms = {}
order = []
for m in pat.finditer(d):
    addr = int(m.group(1), 16)
    typ = m.group(2).decode()
    cls = m.group(3).decode()
    sec = m.group(4).decode()
    size = int(m.group(5), 16)
    name = m.group(6).decode('ascii', 'replace').strip()
    syms.setdefault(addr, []).append((name, size, typ, cls, sec, m.start()))
    order.append(addr)
print('symbols', len(order), 'unique addrs', len(syms))
out = open(path + '.syms.txt', 'w', encoding='utf-8')
for a in sorted(syms):
    for s in syms[a]:
        out.write('%08x %8d %s %s %s %s\n' % (a, s[1], s[2], s[3], s[4], s[0]))
out.close()
subs = sys.argv[2:]
for a in sorted(syms):
    for s in syms[a]:
        if s[2] in 'TtFf' and (not subs or any(x in s[0] for x in subs)):
            print('%08x %6d %s %s' % (a, s[1], s[2], s[0]))
