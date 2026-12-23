import sys, io, capstone
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
src = r'<WORKDIR>\elev\bl\b558\ub558'
dst = r'<WORKDIR>\elev\bl\b558\ub558_patched'
d = bytearray(open(src, 'rb').read())
off = 0x73284
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
print('before:', '; '.join('%08x %s %s' % (i.address + 0x400000, i.mnemonic, i.op_str) for i in md.disasm(bytes(d[off:off+12]), 0x473284)))
d[off:off+8] = bytes.fromhex('00008052c0035fd6')
print('after :', '; '.join('%08x %s %s' % (i.address + 0x400000, i.mnemonic, i.op_str) for i in md.disasm(bytes(d[off:off+12]), 0x473284)))
open(dst, 'wb').write(d)
print('written', dst, len(d))