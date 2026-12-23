#!/usr/bin/env python3
"""nrload.py - load voldswitch.ko through the netd agent (port 23948 via adb forward)
and run a shell script as uid 0 in the SELinux domain vold.

usage: python nrload.py <ko> [script.sh] [--host H] [--port P] [--no-out]
Output of the script is fetched with `adb shell cat /data/local/tmp/vout.txt`.
"""
import socket, struct, sys, subprocess, os, time

ADB = r'<PLATFORM_TOOLS>\adb.exe'
ENV = dict(os.environ)
ENV['TEMP'] = ENV['TMP'] = r'<WORKDIR>\adblog'

DEFAULT_SCRIPT = r'''id
echo "ctx=$(cat /proc/self/attr/current 2>&1)"
ls -l /dev/block/platform/hi_mci.0/by-name/nvme /dev/block/mmcblk0p7
dd if=/dev/block/mmcblk0p7 of=/data/local/tmp/nvme.bin bs=4096
ls -l /data/local/tmp/nvme.bin
echo VOLD_DONE
'''

def adb(*args, binary=False):
    p = subprocess.run([ADB] + list(args), capture_output=True, env=ENV)
    out = p.stdout if binary else p.stdout.decode('utf-8', 'replace')
    err = p.stderr.decode('utf-8', 'replace')
    return p.returncode, out, err

def main():
    args = [a for a in sys.argv[1:] if not a.startswith('--')]
    opts = [a for a in sys.argv[1:] if a.startswith('--')]
    host, port = '127.0.0.1', 23948
    for o in opts:
        if o.startswith('--host='): host = o.split('=', 1)[1]
        if o.startswith('--port='): port = int(o.split('=', 1)[1])
    if len(args) < 1:
        print(__doc__); return 2
    ko = open(args[0], 'rb').read()
    script = open(args[1], 'r', encoding='utf-8').read() if len(args) > 1 else DEFAULT_SCRIPT
    if not script.endswith('\n'):
        script += '\n'
    rc, out, err = adb('forward', 'tcp:%d' % port, 'tcp:%d' % port)
    if rc != 0:
        print('adb forward failed:', err.strip()); return 1
    adb('shell', 'rm -f /data/local/tmp/vout.txt /data/local/tmp/vcmd.sh')
    s = socket.create_connection((host, port), timeout=10)
    s.sendall(struct.pack('<I', len(ko)) + ko + struct.pack('<I', len(script.encode())) + script.encode())
    s.settimeout(600)
    buf = b''
    while b'EXIT ' not in buf and b'ERR ' not in buf:
        try:
            chunk = s.recv(4096)
        except socket.timeout:
            print('timeout waiting for agent reply'); break
        if not chunk:
            break
        buf += chunk
    s.close()
    print(buf.decode('utf-8', 'replace').strip())
    if '--no-out' in opts:
        return 0
    time.sleep(0.3)
    rc, out, err = adb('shell', 'cat /data/local/tmp/vout.txt 2>&1')
    print('----- vout.txt -----')
    print(out.rstrip())
    if err.strip():
        print('stderr:', err.strip())
    if b'KMOD ok' not in buf:
        rc, out, err = adb('shell', 'dmesg | grep -iE "voldswitch|version magic|symbol" | tail -8')
        print('----- dmesg -----'); print(out.rstrip())
    return 0

if __name__ == '__main__':
    sys.exit(main())
