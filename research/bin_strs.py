import sys, io, re
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(sys.argv[1], 'rb').read()
pats = [p for p in sys.argv[2:]]
seen = set()
for m in re.finditer(rb'[\x20-\x7e]{4,}', d):
    s = m.group().decode()
    if s in seen: continue
    if any(p in s for p in pats):
        seen.add(s)
        print(s[:140])