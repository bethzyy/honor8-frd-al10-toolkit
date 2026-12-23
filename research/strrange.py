import re, sys, io, os
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
p = sys.argv[1]
d = open(p, 'rb').read()
ranges = sys.argv[2:]
for r in ranges:
    a, b = [int(x, 0) for x in r.split('-')]
    print('===== %08x-%08x' % (a, b))
    for m in re.finditer(rb'[\x20-\x7e]{4,}', d[a:b]):
        print('%08x %s' % (a + m.start(), m.group().decode('ascii')[:220]))
