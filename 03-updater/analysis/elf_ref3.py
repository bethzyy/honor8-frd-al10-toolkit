import struct, sys, io, re
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
p = sys.argv[1]
d = open(p, 'rb').read()
base = 0x400000
words = struct.unpack_from('<%dI' % (0x1d1c50 // 4), d, 0)
for arg in sys.argv[2:]:
    t = int(arg, 16)
    lo = t & 0xfff
    hits = []
    for i, w in enumerate(words):
        if (w & 0xFF800000) == 0x91000000 and ((w >> 10) & 0xFFF) == lo:
            va = base + i * 4
            hits.append(va)
    print('imm %#x adds: %s' % (lo, ' '.join('%x' % h for h in hits[:40])))
    # also adrp/ldr literal via .got: adrp + ldr xN,[xM,#imm] where the GOT slot holds t
    needle = struct.pack('<Q', t)
    for m in re.finditer(re.escape(needle), d):
        print('  ptr at vaddr %x' % (m.start() + base))