import sys, io, re, struct
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(sys.argv[1], 'rb').read()
pats = [b'this is boot-recovery for HOTAUPDATE', b'this is boot-recovery for SDUPDATE', b'this is boot-recovery for USERSDUPDATE', b'this is boot-recovery for UPDATEDATAIMG', b'the misc.recovery is', b'the misc.command is', b'buffer overflow']
for p in pats:
    i = d.find(p)
    print('%s @ %x' % (p.decode(), i))
    if i >= 0:
        # find adrp/add refs
        page = i & ~0xfff
        lo = i & 0xfff
        name = d.rfind(b'\0', 0, i) + 1
        # scan words for adrp+add
        n = len(d) // 4
        words = struct.unpack_from('<%dI' % n, d, 0)
        for k, w in enumerate(words):
            if (w & 0xFF800000) == 0x91000000 and ((w >> 10) & 0xFFF) == lo:
                rn = (w >> 5) & 31
                for j in range(max(0, k - 8), k):
                    a = words[j]
                    if (a & 0x9F000000) == 0x90000000 and (a & 31) == rn:
                        imm = (((a >> 5) & 0x7FFFF) << 2) | ((a >> 29) & 3)
                        if imm & (1 << 20): imm -= 1 << 21
                        va = j * 4
                        if (va & ~0xFFF) + (imm << 12) == page:
                            print('   ref at %x' % (k * 4))