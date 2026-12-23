#!/usr/bin/env python3
"""nvme_unlock.py - build a modified nvme partition image for the Honor 8 (FRD-AL10).

Reads the dump of /dev/block/mmcblk0p7 (nvme), verifies that the 7 redundant copies
(0x20000 bytes each, starting at 0x20000) are identical, and writes a new image in
which WVLOCK = <unlock code> and USRKEY = SHA256(<unlock code>) (PotatoNV method).
FBLOCK is left untouched (the bootloader performs the unlock itself with
`fastboot oem unlock <code>`).

Record layout (24-byte header + data, records aligned to 0x80):
    u32 id | char name[8] | u32 valid | u32 len | u32 rsv | u8 data[len]

usage: python nvme_unlock.py <dump.bin> <out.bin> [--code CODE] [--check]
"""
import hashlib, random, struct, sys

COPY = 0x20000
NCOPIES = 7
CODE_ALPHABET = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789'


def iter_records(buf, base):
    off = base
    end = base + COPY
    while off + 24 <= end:
        rid, name, valid, ln, rsv = struct.unpack_from('<I8sIII', buf, off)
        if rid == 0 and name.strip(b'\0') == b'' and valid == 0 and ln == 0:
            # zero padding: jump to the next 0x80 boundary
            off = (off & ~0x7F) + 0x80
            continue
        if off + 24 + ln > end:
            break
        yield off, rid, name.rstrip(b'\0').decode('latin1'), valid, ln, rsv
        off = (off + 24 + ln + 0x7F) & ~0x7F


def main():
    args = [a for a in sys.argv[1:] if not a.startswith('--')]
    opts = [a for a in sys.argv[1:] if a.startswith('--')]
    if len(args) < 2:
        print(__doc__); return 2
    src, dst = args
    code = None
    for o in opts:
        if o.startswith('--code='):
            code = o.split('=', 1)[1]
    d = bytearray(open(src, 'rb').read())
    print('dump size', len(d))
    if len(d) % COPY or len(d) < (NCOPIES + 1) * COPY:
        print('unexpected size'); return 1
    copies = [bytes(d[i * COPY:(i + 1) * COPY]) for i in range(NCOPIES + 1)]
    print('copy0 all zero:', all(b == 0 for b in copies[0]))
    same = all(c == copies[1] for c in copies[2:])
    print('copies 1..%d identical: %s' % (NCOPIES, same))
    # the copies legitimately differ in runtime-updated items (HICOUL/BATCALI) and in the
    # u32 sequence number stored in the last 4 bytes of every copy; the newest copy has
    # the highest sequence number.  What must be identical are the lock-related records.
    seqs = [struct.unpack_from('<I', c, COPY - 4)[0] for c in copies]
    print('sequence numbers:', ['%#x' % s for s in seqs], 'newest copy:', seqs.index(max(seqs)))

    def lockrecs(c):
        out = {}
        for off, rid, name, valid, ln, rsv in iter_records(c, 0):
            if name in ('FBLOCK', 'WVLOCK', 'USRKEY', 'DEVLOCK', 'USRLOCK', 'USERLOCK'):
                out[name] = (rid, valid, ln, bytes(c[off + 24:off + 24 + ln]))
        return out

    lr = [lockrecs(c) for c in copies[1:]]
    for name in ('FBLOCK', 'WVLOCK', 'USRKEY'):
        vals = {repr(r.get(name)) for r in lr}
        print('%-7s identical in all copies: %-5s %s' % (name, len(vals) == 1, sorted(vals)[0] if vals else None))
        if len(vals) != 1:
            print('lock records differ between copies, refusing'); return 1
    if '--check' in opts:
        for off, rid, name, valid, ln, rsv in iter_records(copies[1], 0):
            data = copies[1][off + 24:off + 24 + ln]
            print('  %#06x id=%#-5x %-8s valid=%d len=%-3d data=%s' % (off, rid, name, valid, ln, data[:40].hex()))
        return 0

    if code is None:
        code = ''.join(random.Random().choices(CODE_ALPHABET, k=16))
    if not (len(code) == 16 and all(c in CODE_ALPHABET for c in code)):
        print('bad code', code); return 1
    key = hashlib.sha256(code.encode('ascii')).digest()
    print('unlock code:', code)
    print('USRKEY     :', key.hex())

    for c in range(1, NCOPIES + 1):
        base = c * COPY
        for off, rid, name, valid, ln, rsv in iter_records(copies[c], 0):
            if name == 'WVLOCK':
                # same result as the bootloader's own `nve` write of a 16-byte value
                new = code.encode('ascii')
                struct.pack_into('<I', d, base + off + 16, len(new))
                d[base + off + 24: base + off + 24 + ln] = new + b'\0' * (ln - len(new))
            elif name == 'USRKEY':
                assert ln == 32
                d[base + off + 24: base + off + 24 + ln] = key
    orig = open(src, 'rb').read()
    open(dst, 'wb').write(d)
    # verify
    e = open(dst, 'rb').read()
    changed = [i for i in range(len(d)) if d[i] != orig[i]]
    print('changed bytes:', len(changed), 'first', hex(changed[0]), 'last', hex(changed[-1]))
    for c in range(1, NCOPIES + 1):
        r = lockrecs(e[c * COPY:(c + 1) * COPY])
        print('copy %d: WVLOCK=%r USRKEY==SHA256(code): %s FBLOCK=%r seq=%#x' % (
            c, r['WVLOCK'][3], r['USRKEY'][3] == key, r['FBLOCK'][3], struct.unpack_from('<I', e, (c + 1) * COPY - 4)[0]))
    print('written', dst)
    return 0


if __name__ == '__main__':
    sys.exit(main())
