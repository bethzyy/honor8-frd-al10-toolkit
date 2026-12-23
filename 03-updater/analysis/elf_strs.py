import sys, io, re
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(sys.argv[1], 'rb').read()
base = 0x400000
pats = [p.encode() for p in sys.argv[2:]]
seen = set()
for m in re.finditer(rb'[\x20-\x7e]{4,}', d):
    s = m.group()
    low = s.lower()
    if any(p.lower() in low for p in pats):
        t = s.decode()
        if t in seen: continue
        seen.add(t)
        print('%x %s' % (m.start() + base, t[:120]))