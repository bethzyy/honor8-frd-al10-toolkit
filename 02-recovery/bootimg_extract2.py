import re, sys, io, struct, gzip, zlib, os, lzma
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
# usage: bootimg_extract2.py <img> <outdir> [search_skip]  -- finds ANDROID! magic (at any offset) and extracts kernel/ramdisk/dtb
p = sys.argv[1]
outdir = sys.argv[2]
os.makedirs(outdir, exist_ok=True)
d = open(p, 'rb').read()
base = d.find(b'ANDROID!')
print('ANDROID! at 0x%x' % base)
ks, ka, rs, ra, ss, sa, ta, ps, hv, osv = struct.unpack_from('<10I', d, base + 8)
if ps not in (512, 1024, 2048, 4096, 8192, 16384):
    ps = 2048
print('kernel size %d addr %x; ramdisk size %d addr %x; second %d; page %d; hdr_ver %d' % (ks, ka, rs, ra, ss, ps, hv))
koff = base + ps
roff = koff + (ks + ps - 1) // ps * ps
soff = roff + (rs + ps - 1) // ps * ps
dtoff = soff + (ss + ps - 1) // ps * ps
print('kernel @ 0x%x ramdisk @ 0x%x second @ 0x%x dtb @ 0x%x (len %d) total file %d' % (koff, roff, soff, dtoff, ta, len(d)))
print('kernel head:', d[koff:koff+16].hex())
print('ramdisk head:', d[roff:roff+16].hex())
open(os.path.join(outdir, 'kernel.bin'), 'wb').write(d[koff:koff+ks])
if ta:
    open(os.path.join(outdir, 'dtb.bin'), 'wb').write(d[dtoff:dtoff+ta])
rd = d[roff:roff+rs]
def try_decomp(b):
    for name, fn in [('gzip', lambda x: gzip.decompress(x)), ('zlib', lambda x: zlib.decompress(x)), ('lzma', lambda x: lzma.decompress(x)), ('raw-deflate', lambda x: zlib.decompress(x, -15))]:
        try:
            out = fn(b)
            return name, out
        except Exception as e:
            pass
    return None, None
name, out = try_decomp(rd)
print('ramdisk decompress:', name, len(out) if out else None)
if out is None:
    for m in re.finditer(rb'\x1f\x8b\x08', rd[:65536]):
        name, out = try_decomp(rd[m.start():])
        print('  gzip at +%d -> %s %s' % (m.start(), name, len(out) if out else None))
        if out:
            rd = rd[m.start():]
            break
if out:
    print('decompressed head:', out[:8])
    # could be a cpio containing further compressed ramdisks (Huawei: recovery_kd / recovery_ramdisk)
    open(os.path.join(outdir, 'ramdisk.cpio'), 'wb').write(out)
    pos = 0
    files = []
    while pos + 110 <= len(out):
        if out[pos:pos+6] not in (b'070701', b'070702'):
            print('cpio stop at', pos, out[pos:pos+16])
            break
        def f(i): return int(out[pos+6+i*8:pos+6+i*8+8], 16)
        mode, fsize, namesize = f(1), f(6), f(11)
        name = out[pos+110:pos+110+namesize-1].decode('ascii', 'replace')
        dpos = pos + 110 + namesize
        dpos = (dpos + 3) & ~3
        data = out[dpos:dpos+fsize]
        if name == 'TRAILER!!!':
            break
        files.append((name, mode, fsize, data))
        pos = (dpos + fsize + 3) & ~3
    print('files:', len(files))
    for n, m, s, data in files:
        fp = os.path.join(outdir, n.replace('..', '__'))
        if (m & 0o170000) == 0o040000:
            os.makedirs(fp, exist_ok=True)
        elif (m & 0o170000) == 0o120000:
            os.makedirs(os.path.dirname(fp), exist_ok=True)
            try: open(fp, 'wb').write(b'-> ' + data)
            except Exception as e: pass
        else:
            os.makedirs(os.path.dirname(fp), exist_ok=True)
            open(fp, 'wb').write(data)
        if s > 0:
            print('  %9d %05o %s %s' % (s, m, n, data[:8].hex()))
