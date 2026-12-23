import sys, io, re
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(sys.argv[1], 'rb').read()
# look at the region containing builtin keywords: find the "write" keyword occurrence near "exec"/"copy"
for kw in [b'copy\x00', b'exec\x00', b'reboot\x00', b'write\x00', b'setprop\x00', b'chmod\x00', b'wait\x00', b'mount\x00']:
    idxs = [m.start() for m in re.finditer(re.escape(kw), d)]
    print(kw, [hex(i) for i in idxs[:8]], 'count', len(idxs))
i = d.find(b'copy\x00')
print(repr(d[i-200:i+400]))