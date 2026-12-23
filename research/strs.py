import re, sys, io, os
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
base = sys.argv[1]
names = sys.argv[2].split(',')
keys = sys.argv[3].split(',')
maxn = int(sys.argv[4]) if len(sys.argv) > 4 else 40
for nm in names:
    p = os.path.join(base, nm)
    if not os.path.exists(p):
        print('missing', p); continue
    d = open(p, 'rb').read()
    # ascii and utf-16le strings
    strs = [(m.start(), m.group().decode('ascii')) for m in re.finditer(rb'[\x20-\x7e]{5,}', d)]
    u16 = []
    for m in re.finditer(rb'(?:[\x20-\x7e]\x00){5,}', d):
        u16.append((m.start(), m.group().decode('utf-16le')))
    print('#####', nm, 'size', len(d), 'ascii', len(strs), 'utf16', len(u16))
    for k in keys:
        hits = [(o, s) for o, s in strs if k in s]
        if hits:
            print('=====', k, len(hits))
            for o, s in hits[:maxn]:
                print('  %08x %s' % (o, s[:200]))
