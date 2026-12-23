import sys, io, re
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(r'<WORKDIR>\elev\bl\dloadzip\META-INF\com\google\android\update-binary', 'rb').read()
pats = [b'UPDATE:', b'udisk', b'usb', b'USB', b'/sdcard', b'/data/media', b'/mnt', b'/tmp/', b'storage', b'/hw_sp', b'/cache']
seen = set()
for m in re.finditer(rb'[\x20-\x7e]{4,}', d):
    s = m.group().decode('ascii')
    if any(p.decode() in s for p in pats) and s not in seen and ('/' in s or 'UPDATE' in s or 'SD' in s):
        seen.add(s)
        print('%06x %s' % (m.start(), s[:140]))