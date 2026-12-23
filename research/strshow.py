import sys, io, re
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(sys.argv[1], 'rb').read()
for a in [0x1408b8, 0x1405e0, 0x140600, 0x140618, 0x140320, 0x143cd0]:
    e = d.find(b'\0', a)
    print('%x: %r' % (a, d[a:a+120].split(b'\0')[0].decode('ascii', 'replace')))