import struct, sys, io, re
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
p = sys.argv[1]
d = open(p, 'rb').read()
targets = set(int(x, 16) for x in sys.argv[2:])
e_phoff = struct.unpack_from('<Q', d, 0x20)[0]
e_phentsize, e_phnum = struct.unpack_from('<HH', d, 0x36)
dyn = None
segs = []
for i in range(e_phnum):
    pt, fl, off, va, pa, fsz, msz, al = struct.unpack_from('<IIQQQQQQ', d, e_phoff + i * e_phentsize)
    if pt == 1:
        segs.append((va, va + fsz, off))
    if pt == 2:
        dyn = (off, va, fsz)


def v2o(v):
    for s, e, o in segs:
        if s <= v < e:
            return o + (v - s)
    return None


rela = None
o = dyn[0]
while True:
    tag, val = struct.unpack_from('<Qq', d, o)
    if tag == 0:
        break
    if tag in (7, 17):  # DT_RELA, DT_JMPREL
        print('DT_RELA vaddr %x' % val)
        rela = val
    if tag == 8:
        relasz = val
    if tag == 9:
        relaent = val
    o += 16
if rela is not None:
    ro = v2o(rela)
    n = relasz // 24
    print('rela entries', n)
    for j in range(n):
        off, info, add = struct.unpack_from('<QQq', d, ro + j * 24)
        if add in targets:
            print('RELA slot %x -> %x type %d' % (off, add, info & 0xffffffff))