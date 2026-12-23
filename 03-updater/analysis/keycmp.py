import sys, io, re
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
k = open(r'<WORKDIR>\elev\bl\rec171\res\keys', encoding='utf-8').read()
a = k.index('{'); b = k.index('{', a + 1); c = k.index('}', b)
nums = [int(x) for x in k[b+1:c].split(',') if x.strip()]
print('recovery key: words=%d' % len(nums))
mod_be = b''.join(w.to_bytes(4, 'little') for w in nums)[::-1]
print('recovery modulus BE head:', mod_be[:8].hex(), 'tail:', mod_be[-8:].hex())
for path in [r'<WORKDIR>\elev\bl\b391_otacert.der', r'<WORKDIR>\elev\bl\b391_CERT.RSA']:
    d = open(path, 'rb').read()
    print('==', path.split('\\')[-1], len(d))
    print('  recovery modulus inside cert:', mod_be in d)
    i = d.find(b'\x02\x82\x01\x01\x00')
    if i >= 0:
        mod = d[i+5:i+5+256]
        print('  cert modulus head:', mod[:8].hex(), 'match:', mod == mod_be)
    else:
        j = d.find(b'\x02\x82\x01\x01')
        print('  pattern j=', j)