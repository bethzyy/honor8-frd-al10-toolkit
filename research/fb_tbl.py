import sys, io, re
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(sys.argv[1], 'rb').read()
for kw in [b'getvar:', b'flash:', b'erase:', b'download:', b'oem ']:
    i = d.find(kw)
    print(kw, hex(i))
i = d.find(b'getvar:')
j = d.find(b'oem ', i)
print(repr(d[i-100:i+600]))