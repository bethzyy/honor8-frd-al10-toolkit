import struct, sys, io
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
def hdr(path, off):
    d = open(path, 'rb').read()
    print('==', path.split('\\')[-1], 'at 0x%x' % off)
    for i in range(0, 0x60, 4):
        v = struct.unpack_from('<I', d, off + 8 + i)[0]
        print('  +%#04x: %08x (%d)' % (i, v, v))
    # product name / cmdline etc
    print('  name:', d[off+0x20:off+0x40])
    print('  cmdline:', d[off+0x40:off+0x200].split(b'\0')[0][:120])
hdr(r'<WORKDIR>\elev\bl\b391\RECOVERY.img', 0x1000)
hdr(r'<WORKDIR>\elev\bl\recovery_B171.img', 0)