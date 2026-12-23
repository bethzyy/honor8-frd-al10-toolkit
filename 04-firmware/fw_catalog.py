"""Decode professorjtj firmwards.hash catalog and list FRD-AL10 entries.
LZW-ish: custom base64 alphabet A-Za-z0-9-_  -> 6-bit -> 18-bit codes -> LZW
table init = 24 empty + 232 single bytes (code i -> bytes([i-24])).
"""
import sys, io, json, urllib.request
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')

URL = "https://professorjtj.github.io/firmwards.hash"
raw = urllib.request.urlopen(urllib.request.Request(URL, headers={"User-Agent": "Mozilla/5.0"}), timeout=60).read()
print("catalog bytes:", len(raw))

ALPHA = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_"
idx = {c: i for i, c in enumerate(ALPHA)}
s = raw.decode('ascii', errors='ignore').strip()

# 4 chars -> 24 bits -> ... the encoding: each 3 chars (18 bits) -> one 18-bit code? try: 3 chars = 18 bits = one code
bits = 0; nbits = 0
codes = []
for ch in s:
    bits = (bits << 6) | idx.get(ch, 0); nbits += 6
    if nbits >= 18:
        nbits -= 18
        codes.append((bits >> nbits) & 0x3FFFF)
        bits &= (1 << nbits) - 1
print("codes:", len(codes))

# LZW decode
def lzw(codes):
    table = [b''] * 24 + [bytes([i]) for i in range(232)]
    out = bytearray(); prev = None
    for c in codes:
        if c < len(table): entry = table[c]
        elif prev is not None: entry = prev + prev[:1]
        else: raise ValueError("bad code %d" % c)
        out += entry
        if prev is not None: table.append(prev + entry[:1])
        prev = entry
    return bytes(out)

# variant A: 18-bit codes as-is
for name, cs in [("A", codes)]:
    try:
        data = lzw(cs)
        print(name, "decoded bytes:", len(data), "head:", data[:80])
        if data[:1] == b'[':
            arr = json.loads(data.decode('utf-8', errors='replace'))
            print(name, "rows:", len(arr))
            frd = [r for r in arr if isinstance(r, list) and any('FRD-AL10' in str(x) for x in r)]
            print(name, "FRD-AL10 rows:", len(frd))
            for r in frd: print("  ", r)
            break
    except Exception as e:
        print(name, "fail:", e)
