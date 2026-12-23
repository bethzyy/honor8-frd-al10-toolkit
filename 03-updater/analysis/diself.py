import sys, io, struct, re
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
import capstone
# usage: diself.py <elf> <vaddr_start_hex> <vaddr_end_hex> [maxlines]  -- AArch64 ELF, addresses are virtual
path = sys.argv[1]
a = int(sys.argv[2], 16)
b = int(sys.argv[3], 16)
maxl = int(sys.argv[4]) if len(sys.argv) > 4 else 100000
d = open(path, 'rb').read()
e_phoff = struct.unpack_from('<Q', d, 0x20)[0]
e_phentsize, e_phnum = struct.unpack_from('<HH', d, 0x36)
segs = []
for i in range(e_phnum):
    p_type, p_flags, p_offset, p_vaddr, p_paddr, p_filesz, p_memsz, p_align = struct.unpack_from('<IIQQQQQQ', d, e_phoff + i * e_phentsize)
    if p_type == 1:
        segs.append((p_vaddr, p_vaddr + p_filesz, p_offset))


def v2o(v):
    for s, e, o in segs:
        if s <= v < e:
            return o + (v - s)
    return None


md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.detail = False
code = d[v2o(a):v2o(a) + (b - a)]


def strat(v):
    o = v2o(v)
    if o is None:
        return None
    e = d.find(b'\0', o)
    s = d[o:min(e, o + 90)]
    if len(s) >= 2 and all(0x20 <= c < 0x7f or c in (9, 10, 13) for c in s):
        return s.decode('ascii', 'replace')
    return None


# function starts: find 'stp x29, x30' / 'sub sp, sp' prologues? we only mark call targets seen
pend = {}
targets = set()
n = 0
lines = []
for ins in md.disasm(code, a):
    off = ins.address
    m = ins.mnemonic
    note = ''
    if m == 'adrp':
        pend[ins.op_str.split(',')[0].strip()] = int(ins.op_str.split('#')[1], 0)
    elif m == 'add' and '#' in ins.op_str:
        p = [x.strip() for x in ins.op_str.split(',')]
        if len(p) == 3 and p[0] in pend and p[1] == p[0]:
            try:
                t = pend[p[0]] + int(p[2].lstrip('#'), 0)
                s = strat(t)
                note = '  ; -> %x%s' % (t, (' "%s"' % s) if s else '')
                pend[p[0]] = t
            except ValueError:
                pass
    elif m == 'ldr' and pend:
        # ldr xN, [xM, #imm] -> pointer in data
        p = [x.strip() for x in ins.op_str.split(',')]
        if len(p) == 2 and p[1].startswith('[') :
            base = p[1][1:].strip()
            if base in pend:
                try:
                    imm = int(p[1].split('#')[1].rstrip(']'), 0) if '#' in p[1] else 0
                    t = pend[base] + imm
                    o = v2o(t)
                    if o is not None:
                        val = struct.unpack_from('<Q', d, o)[0]
                        s = strat(val)
                        note = '  ; [%x] = %x%s' % (t, val, (' "%s"' % s) if s else '')
                        if s:
                            pend[p[0]] = val
                except Exception:
                    pass
    elif m in ('bl', 'b') or m.startswith('b.'):
        try:
            t = int(ins.op_str.lstrip('#'), 0)
            note = '  ; => %x' % t
            if m == 'bl':
                targets.add(t)
        except ValueError:
            pass
    if m == 'ret':
        pend.clear()
    lines.append((off in targets, '%08x  %08x  %-8s %s%s' % (off, struct.unpack_from('<I', d, v2o(off))[0], m, ins.op_str, note)))
for t, l in lines[:maxl]:
    if t:
        print('-' * 60)
    print(l)
