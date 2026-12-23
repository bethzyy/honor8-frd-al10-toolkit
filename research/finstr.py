import sys, io, re, struct
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(sys.argv[1], 'rb').read()
pats = [b'/HWUserData/', b'OTA update from: %s', b'/sdcard/', b'--update_package', b'update_package']
for p in pats:
    i = d.find(p)
    print('%s @ %x' % (p.decode(), i))