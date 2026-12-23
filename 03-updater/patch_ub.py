import sys, io, struct
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
src = r'<WORKDIR>\elev\bl\ota391_update-binary_fromzip'
dst = r'<WORKDIR>\elev\bl\ota391_update-binary_patched'
d = bytearray(open(src, 'rb').read())
off = 0x4e680  # vaddr 0x44e680 - 0x400000
import capstone
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
print('before:', '; '.join('%08x %s %s' % (i.address, i.mnemonic, i.op_str) for i in md.disasm(bytes(d[off:off+12]), 0x44e680)))
d[off:off+8] = bytes.fromhex('00008052c0035fd6')  # mov w0,#0 ; ret
print('after :', '; '.join('%08x %s %s' % (i.address, i.mnemonic, i.op_str) for i in md.disasm(bytes(d[off:off+12]), 0x44e680)))
open(dst, 'wb').write(d)
print('written', dst, len(d))