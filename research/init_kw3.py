import sys, io, re
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(sys.argv[1], 'rb').read()
i = d.find(b'bootchart_init\x00chmod\x00')
print(d[i-400:i+1400].replace(b'\0', b' | ').decode('ascii', 'replace'))