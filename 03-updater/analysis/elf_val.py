import struct, sys, io, re
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(sys.argv[1], 'rb').read()
base = 0x400000
for val in (0x09100888, 0x09100880, 0x09100884, 0x0910088c, 0x9100888):
    nd = struct.pack('<Q', val)
    for m in re.finditer(re.escape(nd), d):
        print('%x at vaddr %x (file %x)' % (val, m.start() + base, m.start()))
# also look for adrp x8, #0x5e4000 patterns? skip