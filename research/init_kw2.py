import sys, io, re
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
d = open(sys.argv[1], 'rb').read()
i = d.find(b'bootchart_init\x00chmod\x00')
print(d[i:i+1200].decode('ascii', 'replace').replace('\x00', ' | '))