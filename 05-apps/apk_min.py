import zipfile, struct, sys, io
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
apk = r'%USERPROFILE%\Downloads\com.larus.nova_16.1.0.apk'
z = zipfile.ZipFile(apk)
data = z.read('AndroidManifest.xml')
print('manifest size', len(data))
# minimal AXML parse for minSdkVersion & package/versionName
strpool = None
def parse():
    global strpool
    pos = 8  # after header
    # string pool chunk
    chunks = []
    p = 8
    n = len(data)
    while p + 8 <= n:
        t, hs, sz = struct.unpack_from('<HHI', data, p)
        chunks.append((t, p, hs, sz))
        if sz == 0: break
        p += sz
    # string pool is first chunk type 0x0001
    for t, p, hs, sz in chunks:
        if t == 0x0001:
            cnt, stylecnt, flags, stroff, styoff = struct.unpack_from('<IIIII', data, p + 8)
            utf8 = (flags & 0x100) != 0
            offs = struct.unpack_from('<%dI' % cnt, data, p + hs)
            strs = []
            base = p + stroff
            for o in offs:
                q = base + o
                if utf8:
                    l = data[q]; q += 1
                    if l & 0x80: l = ((l & 0x7f) << 8) | data[q]; q += 1
                    e = data.index(b'\0', q)
                    strs.append(data[q:e].decode('utf-8', 'replace'))
                else:
                    l = struct.unpack_from('<H', data, q)[0]; q += 2
                    e = data.index(b'\0\0', q)
                    strs.append(data[q:e].decode('utf-16-le', 'replace'))
            strpool = strs
            break
parse()
print('strings', len(strpool) if strpool else None)
# find minSdkVersion via resource map: scan for attr names in strpool
for i, s in enumerate(strpool):
    if s in ('minSdkVersion', 'targetSdkVersion', 'versionName', 'versionCode', 'package', 'compileSdkVersion'):
        print(i, s)
# walk XML: find all elements & attrs containing minSdkVersion string index
min_idx = strpool.index('minSdkVersion') if 'minSdkVersion' in strpool else -1
print('min_idx', min_idx)
# scan for android namespace: attrs refer to string index by name field (u32 at attr+4)
for p in range(8, len(data) - 20, 4):
    # attr chunk: find struct pattern where name string index == min_idx in attr structures (size 20)
    if p % 4: continue
    try:
        ns, name, rawv, vsize, res0, vtype, vdata = struct.unpack_from('<IIIIHBxI', data, p)[0:7]
    except Exception:
        continue
    if name == min_idx and res0 == 8 and vtype in (0x10, 0x11, 0x12):
        print('minSdkVersion attr at', hex(p), 'type', hex(vtype), 'data', vdata)
# also package/version from elements: find 'manifest' element
print('manifest strings:', [s for s in strpool if s.startswith('android:')][:5])