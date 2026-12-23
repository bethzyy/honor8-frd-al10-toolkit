import struct, sys, io, re
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(sys.argv[1], 'rb').read()
base = 0x400000
va = int(sys.argv[2], 16)
needle = struct.pack('<Q', va)
for m in re.finditer(re.escape(needle), d):
    o = m.start()
    if o < 0x1d2640: continue
    print('ptr at vaddr %x' % (o + base))
    start = o - 8
    for k in range(start, start + 0x80, 8):
        v = struct.unpack_from('<Q', d, k)[0]
        print('  +%02x: %016x' % (k - start, v))