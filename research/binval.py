import struct, sys, io, re
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(sys.argv[1], 'rb').read()
for t in [0x193951, 0x1937e1, 0x1939a1, 0x1939f9, 0x193735, 0x1936f5]:
    n = struct.pack('<Q', t)
    hits = [m.start() for m in re.finditer(re.escape(n), d)]
    n32 = struct.pack('<I', t)
    hits32 = [m.start() for m in re.finditer(re.escape(n32), d)]
    print('%x: q64=%s q32=%s' % (t, [hex(h) for h in hits], [hex(h) for h in hits32]))