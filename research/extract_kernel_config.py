"""Extract the embedded kernel config (IKCONFIG) from an Android boot image
inside a Huawei UPDATE .app file.

usage: python extract_kernel_config.py <UPDATE.app> <offset> <length> <outdir>
"""
import struct, sys, gzip, io, os, re

def decomp_gzip(b):
    out = b''
    with gzip.GzipFile(fileobj=io.BytesIO(b)) as f:
        out = f.read()
    return out

def main():
    app, off, ln, outdir = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), sys.argv[4]
    os.makedirs(outdir, exist_ok=True)
    with open(app, 'rb') as f:
        f.seek(off)
        boot = f.read(ln)
    base = boot.find(b'ANDROID!')
    print('ANDROID! at', base)
    boot = boot[base:]
    print('boot image magic', boot[:8])
    kernel_size, kernel_addr, ramdisk_size, ramdisk_addr, second_size, second_addr, tags_addr, page_size, dt_size, unused = struct.unpack_from('<10I', boot, 8)
    name = boot[48:64]
    cmdline = boot[64:576]
    print('kernel_size', kernel_size, 'ramdisk_size', ramdisk_size, 'second', second_size, 'dt', dt_size, 'page', page_size, 'name', name)
    print('cmdline', cmdline.rstrip(b'\0'))
    kernel = boot[page_size:page_size + kernel_size]
    open(os.path.join(outdir, 'kernel.bin'), 'wb').write(kernel)
    print('kernel first bytes', kernel[:8].hex(), len(kernel))
    data = kernel
    # detect compression
    if kernel[:3] == b'\x1f\x8b\x08':
        data = decomp_gzip(kernel)
        print('kernel gzip -> ', len(data))
    elif kernel[:4] == b'\x02\x21\x4c\x18':
        print('kernel lz4 compressed')
    elif kernel[:5] == b'\xfd7zXZ\x00':
        import lzma
        data = lzma.decompress(kernel)
    elif kernel[:6] == b'\x3f\x5a\x4c\x5a\x00' or kernel[:4] == b'\x89LZO':
        print('kernel lzo compressed')
    else:
        # maybe multiple concatenated gzip members or raw
        pass
    if data[:4] != b'ARM\x64':
        print('decompressed image magic', data[:8].hex())
    open(os.path.join(outdir, 'Image'), 'wb').write(data)
    i = data.find(b'IKCFG_ST')
    if i < 0:
        print('IKCFG_ST not found')
        return
    j = data.find(b'IKCFG_ED', i)
    blob = data[i + 8:j]
    print('ikconfig blob', len(blob), blob[:3].hex())
    cfg = decomp_gzip(blob)
    open(os.path.join(outdir, 'ikconfig.txt'), 'wb').write(cfg)
    print('config lines', cfg.count(b'\n'))
    # also look for a version string
    m = re.search(rb'Linux version [0-9][^\x00]{0,120}', data)
    if m:
        print('VERSION:', m.group(0)[:140])
    for line in cfg.decode(errors='replace').splitlines():
        if re.match(r'CONFIG_(LOCALVERSION|MODULES|MODVERSIONS|MODULE_UNLOAD|MODULE_SIG|MODULE_FORCE_LOAD|IKCONFIG|SMP|PREEMPT|PREEMPT_VOLUNTARY|KEYS|DEBUG_CREDENTIALS|UIDGID_STRICT_TYPE|SECURITY|DEBUG_SET_MODULE_RONX|EVENT_TRACING|TRACING|FTRACE|KALLSYMS|SYSFS|GENERIC_BUG|LOCALVERSION_AUTO|USER_NS|SECCOMP|CC_STACKPROTECTOR|DEBUG_INFO|AUDIT|AUDITSYSCALL)(=| )', line):
            print('  ', line)

main()
