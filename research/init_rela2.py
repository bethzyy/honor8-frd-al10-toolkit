import sys, io, struct
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(sys.argv[1], 'rb').read()
print('type', struct.unpack_from('<H', d, 0x10)[0])
e_shoff = struct.unpack_from('<Q', d, 0x28)[0]
e_shentsize, e_shnum, e_shstrndx = struct.unpack_from('<HHH', d, 0x3a)
shs = [struct.unpack_from('<IIQQQQIIQQ', d, e_shoff + i * e_shentsize) for i in range(e_shnum)]
st = shs[e_shstrndx][4]
for i, sh in enumerate(shs):
    nm = d[st+sh[0]:d.index(b'\0', st+sh[0])].decode()
    print('%2d %-20s type %2d addr %x off %x size %x' % (i, nm, sh[1], sh[3], sh[4], sh[5]))
str_off = 0xe6f71
for sh in shs:
    if sh[1] == 4:
        n = sh[5] // 24
        slot = None
        for j in range(n):
            off, info, add = struct.unpack_from('<QQq', d, sh[4] + j * 24)
            if add == str_off:
                slot = off
                print('RELATIVE slot %x -> %x' % (off, add))
        if slot:
            # dump table entries: pairs (name slot, func slot)
            for k in range(-8, 40):
                s = slot + k * 8
                for j in range(n):
                    off, info, add = struct.unpack_from('<QQq', d, sh[4] + j * 24)
                    if off == s:
                        if 0 <= add < len(d):
                            e = d.find(b'\0', add)
                            t = d[add:e]
                            if 0 < len(t) < 40 and all(32 <= c < 127 for c in t):
                                print('  %x: %r' % (s, t.decode()))
                        break