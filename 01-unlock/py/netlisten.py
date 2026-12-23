import socket, sys, time, os
port = int(sys.argv[1]) if len(sys.argv) > 1 else 23946
out = sys.argv[2] if len(sys.argv) > 2 else r"<WORKDIR>\adblog\netrecon_report.bin"
timeout = float(sys.argv[3]) if len(sys.argv) > 3 else 300
srv = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
srv.bind(("0.0.0.0", port))
srv.listen(4)
srv.settimeout(timeout)
print(f"listening on 0.0.0.0:{port} for {timeout:.0f}s", flush=True)
t0 = time.time()
total = 0
conn_id = 0
while time.time() - t0 < timeout:
    try:
        c, a = srv.accept()
    except socket.timeout:
        break
    conn_id += 1
    c.settimeout(60)
    chunks = []
    n = 0
    try:
        while True:
            d = c.recv(1 << 20)
            if not d:
                break
            chunks.append(d)
            n += len(d)
    except Exception as e:
        print("recv error:", e, flush=True)
    c.close()
    total += n
    print(f"connection {conn_id} from {a}: {n} bytes in {time.time()-t0:.1f}s", flush=True)
    if n:
        path = out if conn_id == 1 else out.replace(".bin", f"_{conn_id}.bin")
        with open(path, "wb") as f:
            f.write(b"".join(chunks))
        print("saved:", path, flush=True)
    if conn_id >= 12:
        break
srv.close()
print("done total", total, flush=True)
