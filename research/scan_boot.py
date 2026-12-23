import struct, sys, os, re, gzip, io
app, off, ln, outdir = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), sys.argv[4]
os.makedirs(outdir, exist_ok=True)
with open(app, 'rb') as f:
    f.seek(off)
    boot = f.read(ln)
open(os.path.join(outdir, 'boot_raw.bin'), 'wb').write(boot)
def hexdump(b, start=0, n=256):
    for i in range(0, n, 16):
        chunk = b[i:i+16]
        print('%08x  %s  %s' % (start + i, chunk.hex(' '), ''.join(chr(c) if 32 <= c < 127 else '.' for c in chunk)))
hexdump(boot, 0, 0x120)
print('---- magic scans')
for magic, name in [(b'ANDROID!', 'android'), (b'\x1f\x8b\x08', 'gzip'), (b'\x02!L\x18', 'lz4'), (b'\xfd7zXZ\x00', 'xz'), (b'ARM\x64', 'arm64'), (b'IKCFG_ST', 'ikcfg'), (b'\x89LZO', 'lzo'), (b'BZh', 'bzip2'), (b'\x5d\x00\x00', 'lzma?'), (b'\x04\x22\x4d\x18', 'lz4-frame')]:
    idx = []
    start = 0
    while len(idx) < 6:
        i = boot.find(magic, start)
        if i < 0:
            break
        idx.append(i)
        start = i + 1
    print(name, idx)
print('---- tail')
hexdump(boot, len(boot) - 64, 64)
