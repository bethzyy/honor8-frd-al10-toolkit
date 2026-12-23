import zipfile, sys, io, re, os
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
src = r'<WORKDIR>\elev\bl\rec391\dload\update_huawei_dload.zip'
out = r'<WORKDIR>\elev\bl\dloadzip391'
os.makedirs(out, exist_ok=True)
z = zipfile.ZipFile(src)
for i in z.infolist():
    print('%10d %s' % (i.file_size, i.filename))
z.extractall(out)
ub = None
for i in z.infolist():
    if i.filename.endswith('update-binary'):
        ub = os.path.join(out, i.filename)
d = open(ub, 'rb').read()
print('update-binary', ub, len(d))
pats = [b'UPDATE:', b'/usb', b'/sdcard', b'/data/media', b'/mnt/', b'copy_data_pkg', b'/tmp/', b'Version list', b'userdata changed', b'partition in UPDATE.APP', b'NOT OTA', b'curver', b'/hw_sp', b'/storage']
seen = set()
for m in re.finditer(rb'[\x20-\x7e]{5,}', d):
    s = m.group().decode('ascii')
    if s in seen: continue
    if any(p.decode() in s for p in pats):
        seen.add(s)
        print('%06x %s' % (m.start(), s[:150]))