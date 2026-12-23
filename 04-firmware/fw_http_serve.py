import sys, io, os, http.server, socketserver, threading, time
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
DIR = r"<WORKDIR>"
PORT = 8787
os.chdir(DIR)

class H(http.server.SimpleHTTPRequestHandler):
    def log_message(self, fmt, *a):
        sys.stdout.write(time.strftime("%H:%M:%S ") + (fmt % a) + "\n"); sys.stdout.flush()
    protocol_version = "HTTP/1.1"

socketserver.ThreadingTCPServer.allow_reuse_address = True
with socketserver.ThreadingTCPServer(("0.0.0.0", PORT), H) as srv:
    print(f"serving {DIR} on 0.0.0.0:{PORT}", flush=True)
    srv.serve_forever()
