import struct, sys, io, bisect
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
path = r'<WORKDIR>\elev\bl\fastboot_B171.bin'
d = open(path, 'rb').read()
w = struct.unpack_from('<%dI' % (len(d)//4), d, 0)
funcs = []
syms = {}
for line in open(path + '.syms.txt', encoding='utf-8'):
    p = line.split(None, 5)
    if len(p) >= 6:
        a = int(p[0], 16); sz = int(p[1]); syms[a] = p[5].strip()
        if sz and p[3] == 'F': funcs.append((a, a+sz, p[5].strip()))
funcs.sort()
def fname(t):
    i = bisect.bisect_right(funcs, (t, 1 << 62, '\xff')) - 1
    return '%s+0x%x' % (funcs[i][2], t - funcs[i][0]) if i >= 0 and funcs[i][0] <= t < funcs[i][1] else None
target = int(sys.argv[1], 16)
page = target & ~0xfff
for i in range(len(w) - 40):
    ins = w[i]
    if (ins & 0x9F000000) != 0x90000000: continue
    imm = (((ins >> 5) & 0x7FFFF) << 2) | ((ins >> 29) & 3)
    if imm & (1 << 20): imm -= 1 << 21
    pc = i * 4
    if (pc & ~0xFFF) + (imm << 12) != page: continue
    rn = ins & 31
    for j in range(1, 40):
        k = w[i + j]
        if (k & 0xFFC00000) in (0xF9000000, 0xF9400000, 0xB9000000, 0xB9400000) and ((k >> 5) & 31) == rn:
            off = ((k >> 10) & 0xFFF) * (8 if (k & 0xFFC00000) in (0xF9000000, 0xF9400000) else 4)
            if page + off == target:
                print('%06x: str/ldr [%s] (adrp %06x)  in %s' % (pc + j*4, hex(target), pc, fname(pc + j*4)))
            break
        if (k & 0xFF800000) == 0x91000000 and ((k >> 5) & 31) == rn:
            off = (k >> 10) & 0xFFF
            if page + off == target:
                rd = k & 31
                for m in range(j + 1, j + 12):
                    k2 = w[i + m]
                    if (k2 & 0xFFC00000) in (0xF9000000,) and ((k2 >> 5) & 31) == rd and ((k2 >> 10) & 0xFFF) == 0:
                        print('%06x: str [%s] via add (adrp %06x) in %s' % (pc + m*4, hex(target), pc, fname(pc + m*4)))
                        break
            break