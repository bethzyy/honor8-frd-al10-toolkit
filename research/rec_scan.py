import re, sys, io, struct, gzip, zlib, os
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
p = sys.argv[1]
d = open(p, 'rb').read()
print('size', len(d), 'head', d[:64].hex())
print('head ascii:', d[:300].replace(b'\x00', b'.'))
# find compressed blobs
for magic, name in [(b'\x1f\x8b\x08', 'gzip'), (b'\x02\x21\x4c\x18', 'lz4'), (b'\xfd7zXZ', 'xz'), (b'BZh', 'bzip2'), (b'\x89LZO', 'lzo'), (b'070701', 'cpio-newc')]:
    offs = [m.start() for m in re.finditer(re.escape(magic), d)]
    print(name, len(offs), offs[:20])
# huawei kernel header: look for 'UNCOMPRESSED_IMG'? or 'KERNEL'
for s in [b'ANDROID!', b'HSIN', b'RAMDISK', b'KERNEL', b'VERSION', b'DTB']:
    offs = [m.start() for m in re.finditer(re.escape(s), d)]
    print(s, len(offs), offs[:10])
# strings of interest in raw image
strs = [(m.start(), m.group().decode('ascii')) for m in re.finditer(rb'[\x20-\x7e]{6,}', d)]
print('strings', len(strs))
keys = ['VERLIST', 'CURVER', 'dload', 'UPDATE.APP', 'update_package', 'media', 'USERSD', 'HOTA', 'HWUPDATER', 'hwupdater', 'sdcard', 'last_hota', 'last_locale', 'upgrade', 'version', 'misc', 'boot-recovery', '--', 'cache/recovery']
for k in keys:
    hits = [(o, s) for o, s in strs if k in s]
    print('=====', k, len(hits))
    for o, s in hits[:20]:
        print('  %08x %s' % (o, s[:150]))
