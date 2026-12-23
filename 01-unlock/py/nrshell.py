import socket, sys, time
# usage: nrshell.py <ip> <command ...>   (sends the command to the netrecon agent's /system/bin/sh)
host = sys.argv[1]
port = int(sys.argv[2]) if len(sys.argv) > 3 and sys.argv[2].isdigit() else 23948
args = sys.argv[3:] if (len(sys.argv) > 3 and sys.argv[2].isdigit()) else sys.argv[2:]
cmd = " ".join(args) if args else "id"
if not cmd.endswith("\n"):
    cmd += "\n"
tag = "__NR_END_%d__" % int(time.time() * 1000)
s = socket.create_connection((host, port), timeout=10)
s.settimeout(float(120))
s.sendall((cmd + "echo " + tag + "\n").encode("utf-8", "replace"))
buf = b""
try:
    while tag.encode() not in buf:
        d = s.recv(65536)
        if not d:
            break
        buf += d
except socket.timeout:
    print("[nrshell] timeout waiting for sentinel", file=sys.stderr)
s.close()
# strip the trailing sentinel line
out = buf.decode("utf-8", "replace")
idx = out.rfind(tag)
if idx >= 0:
    out = out[:idx]
import os
if os.environ.get("NRSHELL_OUT"):
    open(os.environ["NRSHELL_OUT"], "wb").write(out.encode("utf-8", "replace"))
else:
    sys.stdout.buffer.write(out.encode("utf-8", "replace"))
