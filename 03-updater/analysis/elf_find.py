import struct, sys, io, re
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(sys.argv[1], 'rb').read()
base = 0x400000
needle = struct.pack('<I', int(sys.argv[2], 16))
for m in re.finditer(re.escape(needle), d[:0x1d1c50]):
    va = m.start() + base
    if va & 3:
        continue
    # print surrounding words
    ws = struct.unpack_from('<6I', d, m.start() - 8)
    print('%x: %s' % (va, ' '.join('%08x' % w for w in ws)))