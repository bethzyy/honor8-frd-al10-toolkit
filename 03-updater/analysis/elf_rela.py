import struct, sys, io, re
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
p = sys.argv[1]
d = open(p, 'rb').read()
targets = set(int(x, 16) for x in sys.argv[2:])
e_shoff = struct.unpack_from('<Q', d, 0x28)[0]
e_shentsize, e_shnum, e_shstrndx = struct.unpack_from('<HHH', d, 0x3a)
shs = [struct.unpack_from('<IIQQQQIIQQ', d, e_shoff + i * e_shentsize) for i in range(e_shnum)]
strtab_off = shs[e_shstrndx][4]
for sh in shs:
    nm = d[strtab_off + sh[0]:d.index(b'\0', strtab_off + sh[0])].decode()
    print('%-20s type %2d addr %x off %x size %x' % (nm, sh[1], sh[3], sh[4], sh[5]))
for sh in shs:
    if sh[1] == 4:  # RELA
        n = sh[5] // 24
        for j in range(n):
            off, info, add = struct.unpack_from('<QQq', d, sh[4] + j * 24)
            if add in targets:
                print('RELA slot %x -> %x (type %d)' % (off, add, info & 0xffffffff))