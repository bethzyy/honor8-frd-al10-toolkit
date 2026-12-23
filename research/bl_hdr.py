import struct, sys, io, re
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(r'<WORKDIR>\elev\bl\fastboot_B171.bin', 'rb').read()
print('size', len(d))
for i in range(0, 0x200, 32):
    print('%06x: %s' % (i, ' '.join('%08x' % v for v in struct.unpack_from('<8I', d, i))))
# find absolute-looking 64-bit words in first 0x1000 bytes
cands = {}
for off in range(0, 0x2000, 8):
    v = struct.unpack_from('<Q', d, off)[0]
    if 0x10000000 <= v < 0x100000000 and (v & 0xfff) < 0x100:
        cands.setdefault(v & ~0xfffff, []).append((off, v))
for k, lst in sorted(cands.items(), key=lambda kv: -len(kv[1]))[:8]:
    print('base-ish %08x count %d sample %s' % (k, len(lst), ['%x:%x' % x for x in lst[:6]]))
# nonzero density to locate code start
for a in range(0, 0x4000, 0x100):
    nz = sum(1 for c in d[a:a+0x100] if c)
    if nz: print('first nonzero at %x' % a); break