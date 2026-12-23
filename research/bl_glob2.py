import struct, sys, io, re
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
# usage: bl_glob2.py <bin> <hexaddr>...  -> find adrp+ldr/str references to global addresses (64/32-bit, unscaled and scaled)
path = sys.argv[1]
d = open(path, 'rb').read()
w = struct.unpack_from('<%dI' % (len(d) // 4), d, 0)
syms = {}
funcs = []
try:
    for line in open(path + '.syms.txt', encoding='utf-8'):
        p = line.split(None, 5)
        if len(p) >= 6:
            a = int(p[0], 16); sz = int(p[1])
            syms[a] = p[5].strip()
            if sz and p[3] == 'F':
                funcs.append((a, a + sz, p[5].strip()))
    funcs.sort()
except Exception as ex:
    print('no syms', ex)
import bisect


def fname(t):
    i = bisect.bisect_right(funcs, (t, 1 << 62, '\xff')) - 1
    if i >= 0 and funcs[i][0] <= t < funcs[i][1]:
        return '%s+0x%x' % (funcs[i][2], t - funcs[i][0])
    return None


targets = set(int(x, 16) for x in sys.argv[2:])
for i in range(len(w) - 10):
    ins = w[i]
    if (ins & 0x9F000000) != 0x90000000:
        continue
    imm = (((ins >> 5) & 0x7FFFF) << 2) | ((ins >> 29) & 3)
    if imm & (1 << 20):
        imm -= 1 << 21
    pc = i * 4
    page = (pc & ~0xFFF) + (imm << 12)
    rn = ins & 31
    for j in range(1, 9):
        k = w[i + j]
        if (k & 0xFFC00000) in (0xF9400000, 0xF9000000) and ((k >> 5) & 31) == rn:
            off = ((k >> 10) & 0xFFF) * 8
        elif (k & 0xFFC00000) in (0xB9400000, 0xB9000000) and ((k >> 5) & 31) == rn:
            off = ((k >> 10) & 0xFFF) * 4
        elif (k & 0xFF800000) == 0x91000000 and ((k >> 5) & 31) == rn:
            off = (k >> 10) & 0xFFF
        else:
            if (k & 0xFC000000) == 0x94000000:
                break
            continue
        t = page + off
        if t in targets:
            print('%06x: %s -> %06x %s  in %s' % (pc + j * 4, 'ldr' if (k & 0x00400000) else 'str', t, syms.get(t, ''), fname(pc + j * 4)))
        break
