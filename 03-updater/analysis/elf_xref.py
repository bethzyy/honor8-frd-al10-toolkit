import struct, sys, io, re, bisect
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
# usage: elf_xref.py <elf> <substr>...   -> find strings and adrp+add / adrp+ldr references (AArch64 ELF)
path = sys.argv[1]
d = open(path, 'rb').read()
assert d[:4] == b'\x7fELF', 'not ELF'
e_phoff = struct.unpack_from('<Q', d, 0x20)[0]
e_phentsize, e_phnum = struct.unpack_from('<HH', d, 0x36)
segs = []
for i in range(e_phnum):
    p_type, p_flags, p_offset, p_vaddr, p_paddr, p_filesz, p_memsz, p_align = struct.unpack_from('<IIQQQQQQ', d, e_phoff + i * e_phentsize)
    if p_type == 1:
        segs.append((p_vaddr, p_vaddr + p_filesz, p_offset, p_flags))
        print('LOAD vaddr %x-%x off %x-%x flags %d' % (p_vaddr, p_vaddr + p_filesz, p_offset, p_offset + p_filesz, p_flags))
# section headers for symbol table (if any)
e_shoff = struct.unpack_from('<Q', d, 0x28)[0]
e_shentsize, e_shnum, e_shstrndx = struct.unpack_from('<HHH', d, 0x3a)
syms = {}
if e_shoff:
    shs = [struct.unpack_from('<IIQQQQIIQQ', d, e_shoff + i * e_shentsize) for i in range(e_shnum)]
    for sh in shs:
        if sh[1] in (2, 11):  # SYMTAB / DYNSYM
            stroff = shs[sh[6]][4]
            for j in range(sh[5] // sh[9]):
                st_name, st_info, st_other, st_shndx, st_value, st_size = struct.unpack_from('<IBBHQQ', d, sh[4] + j * sh[9])
                nm = d[stroff + st_name:d.index(b'\0', stroff + st_name)].decode('ascii', 'replace')
                if st_value:
                    syms.setdefault(st_value, nm)
print('symbols:', len(syms))


def v2o(v):
    for a, b, o, f in segs:
        if a <= v < b:
            return o + (v - a)
    return None


def o2v(o):
    for a, b, off, f in segs:
        if off <= o < off + (b - a):
            return a + (o - off)
    return None


exec_segs = [s for s in segs if s[3] & 1]
# build instruction words for exec segments
words = []  # (vaddr, word)
for a, b, o, f in exec_segs:
    n = (b - a) // 4
    ws = struct.unpack_from('<%dI' % n, d, o)
    for i, w in enumerate(ws):
        words.append((a + i * 4, w))
print('instrs:', len(words))
# adrp register page tracking: map page -> list of (idx, reg); then find add/ldr with matching reg within 8 instrs
refs = {}  # target -> list of (addr)
adrp_pages = {}
for i, (va, w) in enumerate(words):
    if (w & 0x9F000000) == 0x90000000:
        imm = (((w >> 5) & 0x7FFFF) << 2) | ((w >> 29) & 3)
        if imm & (1 << 20):
            imm -= 1 << 21
        page = (va & ~0xFFF) + (imm << 12)
        rn = w & 31
        for j in range(i + 1, min(i + 9, len(words))):
            va2, k = words[j]
            if va2 - va > 40:
                break
            if (k & 0xFF800000) == 0x91000000 and ((k >> 5) & 31) == rn:
                t = page + ((k >> 10) & 0xFFF)
                refs.setdefault(t, []).append(va2)
                rd = k & 31
                # follow: ldr xN,[rd,#imm] -> string pointer loads (pointer tables)
                for m in range(j + 1, min(j + 5, len(words))):
                    k2 = words[m][1]
                    if (k2 & 0xFFC00000) == 0xF9400000 and ((k2 >> 5) & 31) == rd:
                        t2 = page + ((k >> 10) & 0xFFF) + ((k2 >> 10) & 0xFFF) * 8
                        refs.setdefault(('ldr', t2), []).append(words[m][0])
                        break
                break
            if (k2 := k) & 0xFC000000 == 0x94000000:
                break
subs = [s.encode() for s in sys.argv[2:]]
for sub in subs:
    for m in re.finditer(rb'[\x20-\x7e]{3,}', d):
        if sub in m.group():
            s = m.group()
            if len(s) > 200:
                continue
            v = o2v(m.start())
            r = refs.get(v, [])
            print('str %06x vaddr %s "%s"' % (m.start(), ('%x' % v) if v else None, s.decode('ascii', 'replace')[:120]))
            for a in r:
                print('     xref @ %x %s' % (a, syms.get(a, '')))
