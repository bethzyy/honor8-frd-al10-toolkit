import re, sys, io
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(r'<WORKDIR>\elev\bl\fastboot_B171.bin', 'rb').read()

def dump(a, b, minlen=4):
    for m in re.finditer(rb'[\x20-\x7e]{%d,}' % minlen, d[a:b]):
        print('%06x %s' % (a + m.start(), m.group().decode('ascii')[:150]))

print('===== 193580-193e00'); dump(0x193580, 0x193e00)
print('===== search')
for pat in [rb'(?i)emmc', rb'(?i)userdata', rb'(?i)internal', rb'(?i)media', rb'(?i)exfat', rb'(?i)vfat', rb'(?i)ntfs', rb'FAT32', rb'(?i)hota', rb'(?i)erecovery', rb'(?i)unlocked', rb'(?i)userlock']:
    ms = [(m.start(), d[max(0, m.start() - 30):m.start() + 60]) for m in re.finditer(pat, d)]
    print('----', pat, len(ms))
    for off, ctx in ms[:14]:
        print('  %06x %s' % (off, re.sub(rb'[^\x20-\x7e]', b'.', ctx).decode()))
