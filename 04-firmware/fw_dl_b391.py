import sys, io, os, time, zipfile, hashlib, shutil, threading, queue
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
import urllib.request

URL = "https://update.dbankcdn.com/download/data/pub_13/HWHOTA_hotaMigrate_900_9/c1/v3/ef295f25397742bf9c5af30072773860/full/update.zip"
OUT = r"<WORKDIR>\B391_update.zip"
APP = r"<WORKDIR>\UPDATE_B391.app"
THREADS = 16
PART = 2 * 1024 * 1024

def head():
    r = urllib.request.urlopen(urllib.request.Request(URL, headers={"User-Agent": "Mozilla/5.0", "Range": "bytes=0-0"}), timeout=60)
    return int(r.headers["Content-Range"].split("/")[-1])

def fetch(a, b, tries=8):
    last = None
    for t in range(tries):
        try:
            req = urllib.request.Request(URL, headers={"User-Agent": "Mozilla/5.0", "Range": f"bytes={a}-{b}"})
            with urllib.request.urlopen(req, timeout=120) as r:
                data = r.read()
            if len(data) == b - a + 1:
                return data
            last = f"short {len(data)}"
        except Exception as e:
            last = repr(e)
        time.sleep(1.5 * (t + 1))
    raise RuntimeError(f"chunk {a}-{b}: {last}")

size = head()
chunks = [(i, min(i + PART - 1, size - 1)) for i in range(0, size, PART)]
print(f"size={size/1024/1024:.0f}MB chunks={len(chunks)} threads={THREADS}", flush=True)

q = queue.Queue()
for i, c in enumerate(chunks): q.put(i)
results = {}
lock = threading.Lock(); done_bytes = [0]; t0 = time.time(); errors = []

def worker():
    while True:
        try: i = q.get_nowait()
        except queue.Empty: return
        a, b = chunks[i]
        try:
            d = fetch(a, b)
            with lock:
                results[i] = d; done_bytes[0] += len(d)
                if len(results) % 40 == 0 or len(results) == len(chunks):
                    el = time.time() - t0; sp = done_bytes[0] / 1024 / 1024 / el
                    print(f"  {done_bytes[0]/1024/1024:6.0f}/{size/1024/1024:.0f}MB  {sp:5.2f}MB/s  eta={(size-done_bytes[0])/1024/1024/sp if sp else 0:4.0f}s  errs={len(errors)}", flush=True)
        except Exception as e:
            with lock: errors.append(str(e))
        q.task_done()

ths = [threading.Thread(target=worker, daemon=True) for _ in range(THREADS)]
for t in ths: t.start()
for t in ths: t.join()
if errors:
    print("ERRORS:", errors[:5]); sys.exit(1)

print(f"downloaded in {time.time()-t0:.0f}s, writing...", flush=True)
with open(OUT, "wb") as f:
    for i in range(len(chunks)):
        f.write(results[i])
        results[i] = None
print("zip OK:", zipfile.is_zipfile(OUT))
with zipfile.ZipFile(OUT) as z:
    info = z.getinfo("UPDATE.APP")
    print(f"UPDATE.APP uncompressed={info.file_size/1024/1024:.0f}MB", flush=True)
    with z.open("UPDATE.APP") as src, open(APP, "wb") as dst:
        shutil.copyfileobj(src, dst, 1024 * 1024 * 8)
print(f"extracted: {os.path.getsize(APP)/1024/1024:.0f}MB")
h = hashlib.md5()
with open(APP, "rb") as f:
    for blk in iter(lambda: f.read(1024 * 1024 * 16), b""): h.update(blk)
print("md5:", h.hexdigest())
os.remove(OUT)
print("removed zip")
