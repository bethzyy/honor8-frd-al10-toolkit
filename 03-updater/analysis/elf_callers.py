import struct, sys, io, re
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
# usage: elf_callers.py <elf> <target_hex>... -> find bl/b instructions to targets (static ELF, vaddr base from PT_LOAD)
d = open(sys.argv[1], 'rb').read()
e_phoff = struct.unpack_from('<Q', d, 0x20)[0]
e_phentsize, e_phnum = struct.unpack_from('<HH', d, 0x36)
segs = []
for i in range(e_phnum):
    pt, fl, off, va, pa, fsz, msz, al = struct.unpack_from('<IIQQQQQQ', d, e_phoff + i * e_phentsize)
    if pt == 1 and (fl & 1):
        segs.append((va, off, fsz))
targets = set(int(x, 16) for x in sys.argv[2:])
for va, off, fsz in segs:
    n = fsz // 4
    words = struct.unpack_from('<%dI' % n, d, off)
    for i, w in enumerate(words):
        if (w & 0x7C000000) == 0x14000000:
            imm = w & 0x3FFFFFF
            if imm & (1 << 25):
                imm -= 1 << 26
            t = va + i * 4 + imm * 4
            if t in targets:
                print('%s -> %x from %x' % ('bl' if (w >> 31) else 'b', t, va + i * 4))
