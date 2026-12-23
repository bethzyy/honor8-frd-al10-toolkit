#!/usr/bin/env python3
"""Extract the embedded dex files from an oat ELF and print the binder transaction codes
used by Landroid/net/wifi/IWifiManager$Stub$Proxy; (or any class given) for every method."""
import struct, sys

def uleb(b, o):
    r = 0; s = 0
    while True:
        x = b[o]; o += 1
        r |= (x & 0x7f) << s; s += 7
        if not (x & 0x80): return r, o

class Dex:
    def __init__(self, b):
        self.b = b
        (self.str_n, self.str_off, self.typ_n, self.typ_off, self.pro_n, self.pro_off,
         self.fld_n, self.fld_off, self.meth_n, self.meth_off, self.cls_n, self.cls_off) = struct.unpack_from('<12I', b, 56)
    def string(self, i):
        o = struct.unpack_from('<I', self.b, self.str_off + 4 * i)[0]
        n, o = uleb(self.b, o)
        e = self.b.index(b'\0', o)
        return self.b[o:e].decode('utf-8', 'replace')
    def typename(self, i):
        return self.string(struct.unpack_from('<I', self.b, self.typ_off + 4 * i)[0])
    def method(self, i):
        c, p, n = struct.unpack_from('<HHI', self.b, self.meth_off + 8 * i)
        return self.typename(c), self.string(n)
    def classes(self):
        for i in range(self.cls_n):
            cd = struct.unpack_from('<8I', self.b, self.cls_off + 32 * i)
            yield cd
    def methods_of_class(self, cd):
        off = cd[6]
        if not off: return []
        b = self.b
        sf, off = uleb(b, off); inf, off = uleb(b, off); dm, off = uleb(b, off); vm, off = uleb(b, off)
        for _ in range(sf + inf):
            _, off = uleb(b, off); _, off = uleb(b, off)
        out = []
        for cnt, kind in ((dm, 'direct'), (vm, 'virtual')):
            idx = 0
            for _ in range(cnt):
                d, off = uleb(b, off); acc, off = uleb(b, off); code, off = uleb(b, off)
                idx += d
                out.append((kind, idx, acc, code))
        return out
    def code_insns(self, code_off):
        b = self.b
        regs, ins, outs, tries, dbg, sz = struct.unpack_from('<HHHHII', b, code_off)
        insns = struct.unpack_from('<%dH' % sz, b, code_off + 16)
        return regs, insns

def transact_codes(dex, want_desc):
    res = {}
    for cd in dex.classes():
        if dex.typename(cd[0]) != want_desc: continue
        for kind, midx, acc, code in dex.methods_of_class(cd):
            cls, name = dex.method(midx)
            if not code: continue
            regs, insns = dex.code_insns(code)
            consts = {}
            found = []
            i = 0
            while i < len(insns):
                u = insns[i]
                op = u & 0xff
                if op == 0x12:  # const/4 vA, #+B
                    consts[(u >> 12) & 0xf] = (u >> 8) & 0xf
                    if ((u >> 8) & 0xf) >= 8: consts[(u >> 12) & 0xf] -= 16
                elif op == 0x13:  # const/16 vAA, #+BBBB
                    consts[(u >> 8) & 0xff] = struct.unpack('<h', struct.pack('<H', insns[i + 1]))[0]
                elif op == 0x14:  # const vAA, #+BBBBBBBB
                    consts[(u >> 8) & 0xff] = struct.unpack('<i', struct.pack('<HH', insns[i + 1], insns[i + 2]))[0]
                elif op == 0x72 or op == 0x74 or op == 0x71 or op == 0x70 or op == 0x77 or op == 0x6e:  # invokes
                    m = insns[i + 1]
                    if i + 1 < len(insns) and m < dex.meth_n:
                        c, n = dex.method(m)
                        if c == 'Landroid/os/IBinder;' and n == 'transact':
                            nregs = (u >> 12) & 0xf
                            a = (u >> 8) & 0xf
                            regs_ = list(insns[i + 2:i + 2 + (nregs + 1) // 2])
                            args = []
                            for r in regs_:
                                args.append((r >> 8) & 0xff); args.append(r & 0xff)
                            if nregs == 5: args.append(a)
                            args = args[:nregs]
                            found.append((args[0], consts.get(args[0])))
                # advance by a rough instruction length (only accurate for the formats we care about)
                if op in (0x00, 0x01, 0x04, 0x07, 0x08, 0x09, 0x0a, 0x0b, 0x0c, 0x0d, 0x0e, 0x0f, 0x10, 0x11, 0x12, 0x1d, 0x1e, 0x21, 0x27, 0x28, 0x7b, 0x7c, 0x7d, 0x7e, 0x7f, 0x80, 0x81, 0x82, 0x83, 0x84, 0x85, 0x86, 0x87, 0x88, 0x89, 0x8a, 0x8b, 0x8c, 0x8d, 0x8e, 0x8f): ln = 1
                elif op in (0x02, 0x05, 0x06, 0x13, 0x15, 0x16, 0x17, 0x19, 0x1a, 0x1c, 0x1f, 0x20, 0x22, 0x23, 0x29, 0x2a, 0x2b, 0x2c, 0x44, 0x45, 0x46, 0x47, 0x48, 0x49, 0x4a, 0x90, 0x91, 0x92, 0x93, 0x94, 0x95, 0x96, 0x97, 0x98, 0x99, 0x9a, 0x9b, 0x9c, 0x9d, 0x9e, 0x9f, 0xa0, 0xa1, 0xa2, 0xa3, 0xa4, 0xa5, 0xa6, 0xa7, 0xa8, 0xa9, 0xaa, 0xab, 0xac, 0xad, 0xae, 0xaf, 0xb0, 0xb1, 0xb2, 0xb3, 0xb4, 0xb5, 0xb6, 0xb7, 0xb8, 0xb9, 0xba, 0xbb, 0xbc, 0xbd, 0xbe, 0xbf, 0xc0, 0xc1, 0xc2, 0xc3, 0xc4, 0xc5, 0xc6, 0xc7, 0xc8, 0xc9, 0xca, 0xcb, 0xcc, 0xcd, 0xce, 0xcf, 0xd0, 0xd1, 0xd2, 0xd3, 0xd4, 0xd5, 0xd6, 0xd7, 0xd8): ln = 2
                elif op in (0x03, 0x06, 0x14, 0x18, 0x1b, 0x24, 0x25, 0x26, 0x2a, 0x2b, 0x2c, 0x6e, 0x6f, 0x70, 0x71, 0x72, 0x74, 0x75, 0x76, 0x77): ln = 3
                elif op == 0x18 or op == 0x29: ln = 5
                elif op == 0x73 or op == 0x79 or op == 0x7a or op == 0xfc or op == 0xfd: ln = 3
                elif op == 0xfa or op == 0xfb: ln = 4
                elif op == 0x2d or op == 0x2e or op == 0x2f or op == 0x30 or op == 0x31 or op == 0x32 or op == 0x33 or op == 0x34 or op == 0x35 or op == 0x36 or op == 0x37 or op == 0x38 or op == 0x39 or op == 0x3a or op == 0x3b or op == 0x3c or op == 0x3d or op == 0x3e or op == 0x3f or op == 0x40 or op == 0x41 or op == 0x42 or op == 0x43: ln = 2
                else: ln = 1
                i += ln
            res.setdefault(name, []).extend(found)
    return res

def main():
    path = sys.argv[1]
    want = sys.argv[2] if len(sys.argv) > 2 else 'Landroid/net/wifi/IWifiManager$Stub$Proxy;'
    b = open(path, 'rb').read()
    pos = 0; n = 0
    while True:
        pos = b.find(b'dex\n03', pos)
        if pos < 0: break
        ver = b[pos + 4:pos + 8]
        if ver[3] != 0 or ver[2] not in b'56789':
            pos += 4; continue
        size = struct.unpack_from('<I', b, pos + 32)[0]
        if size < 100 or pos + size > len(b): pos += 4; continue
        n += 1
        d = Dex(b[pos:pos + size])
        res = transact_codes(d, want)
        if res:
            print("== dex #%d at 0x%x size %d: %s" % (n, pos, size, want))
            for name in sorted(res):
                codes = sorted(set(c for _, c in res[name] if c is not None))
                print("%-40s transact=%s" % (name, codes if codes else '?'))
        pos += size
    print("dex files scanned:", n)

if __name__ == '__main__':
    main()
