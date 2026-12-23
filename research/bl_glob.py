import struct, sys, io, re
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(r'<WORKDIR>\elev\bl\fastboot_B171.bin', 'rb').read()
w = struct.unpack_from('<%dI' % (len(d)//4), d, 0)
# find adrp xN, page 0x251000 followed within 12 instrs by str/ldr xM,[xN,#0x7c0] or #0xea8
def rd(ins): return ins & 31
for i in range(len(w) - 12):
    ins = w[i]
    if (ins & 0x9F000000) != 0x90000000: continue
    imm = (((ins >> 5) & 0x7FFFF) << 2) | ((ins >> 29) & 3)
    if imm & (1 << 20): imm -= 1 << 21
    pc = i * 4
    page = (pc & ~0xFFF) + (imm << 12)
    if page != 0x251000: continue
    rn = rd(ins)
    for j in range(1, 13):
        k = w[i + j]
        # str Xt,[Xn,#imm] (0xF9000000) or ldr (0xF9400000), 64-bit, unsigned offset
        if (k & 0xFFC00000) in (0xF9000000, 0xF9400000) and ((k >> 5) & 31) == rn:
            off = ((k >> 10) & 0xFFF) * 8
            if off in (0x7c0, 0xea8):
                print('%06x: %s x%d, [x%d, #0x%x]  (adrp@%06x)' % (pc + j*4, 'str' if (k & 0xFFC00000) == 0xF9000000 else 'ldr', rd(k), rn, off, pc))
            break
        if (k & 0xFC000000) == 0x94000000: break
# also data: what is at 0x2517c0 region (initialized data)?
print('data@2517c0:', d[0x2517b0:0x2517d8].hex())
print('data@251ea8:', d[0x251e90:0x251ec0].hex())