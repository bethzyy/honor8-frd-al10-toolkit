import sys, io, struct
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(sys.argv[1], 'rb').read()
e_phoff = struct.unpack_from('<Q', d, 0x20)[0]
e_phentsize, e_phnum = struct.unpack_from('<HH', d, 0x36)
segs = []
dyn = None
for i in range(e_phnum):
    pt, fl, off, va, pa, fsz, msz, al = struct.unpack_from('<IIQQQQQQ', d, e_phoff + i * e_phentsize)
    if pt == 1: segs.append((va, va+fsz, off))
    if pt == 2: dyn = (off, va, fsz)
def v2o(v):
    for a,b,o in segs:
        if a <= v < b: return o + (v-a)
    return None
rela = relasz = relaent = None
o = dyn[0]
while True:
    tag, val = struct.unpack_from('<Qq', d, o)
    if tag == 0: break
    if tag == 7: rela = val
    if tag == 8: relasz = val
    if tag == 9: relaent = val
    o += 16
print('rela', hex(rela), 'size', relasz, 'ent', relaent)
ro = v2o(rela)
addrs = {}
for j in range(relasz // relaent):
    off, info, add = struct.unpack_from('<QQq', d, ro + j * relaent)
    addrs[off] = add
# find keyword slot for bootchart_init
for off, add in sorted(addrs.items()):
    if add == 0xe6f71:
        print('slot for bootchart_init at %x' % off)
        base = off
        # dump previous/next slots: names & handler ptrs
        for k in range(-16, 64):
            s = base + k * 8
            if s in addrs:
                a = addrs[s]
                v = v2o(a)
                if v is not None:
                    e = d.find(b'\0', v)
                    t = d[v:e]
                    if 0 < len(t) < 40 and all(32 <= c < 127 for c in t):
                        print('  slot %x name=%r' % (s, t.decode()))
                        nxt = addrs.get(s + 8, 0)
                        print('     next slot value (addend)=%x' % nxt)