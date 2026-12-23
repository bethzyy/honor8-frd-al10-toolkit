#!/usr/bin/env python3
"""nrnetd.py - run a shell command as uid 0 in the SELinux domain netd through the
netkmod agent (klen = 0, output streamed over the socket).

usage: python nrnetd.py "<command>" [--host H] [--port P]
"""
import socket, struct, sys, subprocess, os

ADB = r'<PLATFORM_TOOLS>\adb.exe'
ENV = dict(os.environ)
ENV['TEMP'] = ENV['TMP'] = r'<WORKDIR>\adblog'

def main():
    args = [a for a in sys.argv[1:] if not a.startswith('--')]
    opts = [a for a in sys.argv[1:] if a.startswith('--')]
    host, port = '127.0.0.1', 23948
    for o in opts:
        if o.startswith('--host='): host = o.split('=', 1)[1]
        if o.startswith('--port='): port = int(o.split('=', 1)[1])
    if not args:
        print(__doc__); return 2
    script = args[0]
    subprocess.run([ADB, 'forward', 'tcp:%d' % port, 'tcp:%d' % port], capture_output=True, env=ENV)
    s = socket.create_connection((host, port), timeout=10)
    b = script.encode('utf-8')
    s.sendall(struct.pack('<I', 0) + struct.pack('<I', len(b)) + b)
    s.settimeout(float(opts[0].split('=')[1]) if any(o.startswith('--timeout=') for o in opts) else 120)
    buf = b''
    while b'EXIT ' not in buf and b'ERR ' not in buf:
        try:
            chunk = s.recv(65536)
        except socket.timeout:
            buf += b'\n(timeout)\n'
            break
        if not chunk:
            break
        buf += chunk
    s.close()
    sys.stdout.write(buf.decode('utf-8', 'replace'))
    return 0

if __name__ == '__main__':
    sys.exit(main())
