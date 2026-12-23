import sys, io, re
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(sys.argv[1], 'rb').read()
lo, hi = int(sys.argv[2], 16), int(sys.argv[3], 16)
for m in re.finditer(rb'[\x20-\x7e]{4,}', d[lo:hi]):
    print('%x %s' % (m.start() + lo, m.group().decode()[:150]))