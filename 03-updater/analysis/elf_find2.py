import struct, sys, io
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(sys.argv[1], 'rb').read()
base = 0x400000
n = 0x1d1c50 // 4
words = struct.unpack_from('<%dI' % n, d, 0)
for i, w in enumerate(words):
    if (w & 0xFFFFFC00) == 0x72811000:  # movk Wd, #0x888, lsl #0
        rd = w & 31
        # previous instruction movz wRd, #0x910, lsl #16 ?
        prev = words[i - 1]
        kind = 'movz#0x910<<16' if (prev & 0xFFFFFC00) == 0x52A12200 else 'prev=%08x' % prev
        print('movk #0x888 at %x rd=%d %s' % (base + i * 4, rd, kind))