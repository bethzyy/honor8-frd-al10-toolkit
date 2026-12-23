import sys, io, struct
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
import capstone
d = open(r'<WORKDIR>\elev\bl\fastboot_B171.bin', 'rb').read()
a = 0x13acb8
print('a', hex(a), d[a:a+16].hex())
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
for ins in md.disasm(d[a:a+32], a):
    print(hex(ins.address), ins.bytes.hex(), ins.mnemonic, ins.op_str)
    break
print(type(md.disasm(d[a:a+32], a)))
for ins in list(md.disasm(d[a:a+32], a))[:3]:
    print(hex(ins.address), ins.bytes.hex(), ins.mnemonic, ins.op_str)