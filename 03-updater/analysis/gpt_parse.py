import struct, sys, io, uuid
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(sys.argv[1], 'rb').read()
print('size', len(d), 'sectors', len(d) // 512)
mbr = d[:512]
print('MBR sig', mbr[510:512].hex(), 'type', mbr[450])
h = d[512:1024]
sig, rev, hsz, hcrc, _, cur, bak, first, last = struct.unpack_from('<8sIIIIQQQQ', h, 0)
pe_lba, npe, pesz, pecrc = struct.unpack_from('<QIII', h, 72)
print('GPT sig', sig, 'rev %x hsz %d cur %d bak %d first %d last %d pe_lba %d npe %d pesz %d' % (rev, hsz, cur, bak, first, last, pe_lba, npe, pesz))
print('disk end lba (from backup)', bak, '-> total sectors', bak + 1, 'bytes', (bak + 1) * 512)
for i in range(npe):
    e = d[1024 + i * 128: 1024 + (i + 1) * 128]
    tg, st, fl, pad = struct.unpack_from('<16sQQQ6x', e, 0)
    if tg == b'\0' * 16:
        continue
    first_l, last_l = struct.unpack_from('<QQ', e, 32)
    name = e[56:128].decode('utf-16le').rstrip('\0')
    print('%2d %-22s first=%9d last=%9d sectors=%9d (%8.1f KB) attr=0x%x type=%s' % (i + 1, name, first_l, last_l, last_l - first_l + 1, (last_l - first_l + 1) / 2.0, fl, uuid.UUID(bytes_le=tg)))
