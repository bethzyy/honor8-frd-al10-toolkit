import sys, io, os, time, zipfile, hashlib, shutil, threading, queue
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
import urllib.request

# EMUI 8.0.0.558 full package (Huawei CDN). Expected per full/filelist.xml: size 1492889104, md5 F2836BA88BBFA1DF389561C7BB2C1019
URL = "https://update.dbankcdn.com/download/data/pub_13/HWHOTA_hotaMigrate_900_9/46/v3/7411a93c48a748cfae0d2af50cf36a32/full/update.zip"
OUT = r"<WORKDIR>\B558_update.zip"
APP = r"<WORKDIR>\UPDATE_558.app"
EXPECT_SIZE = 1492889104
EXPECT_MD5 = "f2836ba88bbfa1df389561c7bb2c1019"
THREADS = 16
PART = 4 * 1024 * 1024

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
print(f"size={size} expected={EXPECT_SIZE}", flush=True)
if size != EXPECT_SIZE:
    sys.exit("size mismatch with filelist.xml")
chunks = [(i, min(i + PART - 1, size - 1)) for i in range(0, size, PART)]
print(f"chunks={len(chunks)} threads={THREADS}", flush=True)
# preallocate, write each chunk at its own offset (no need to keep everything in RAM)
with open(OUT, "wb") as f:
    f.truncate(size)
out = open(OUT, "r+b")
q = queue.Queue()
for i, c in enumerate(chunks): q.put(i)
lock = threading.Lock(); done = [0]; done_bytes = [0]; t0 = time.time(); errors = []

def worker():
    while True:
        try: i = q.get_nowait()
        except queue.Empty: return
        a, b = chunks[i]
        try:
            d = fetch(a, b)
            with lock:
                out.seek(a); out.write(d)
                done[0] += 1; done_bytes[0] += len(d)
                if done[0] % 40 == 0 or done[0] == len(chunks):
                    el = time.time() - t0; sp = done_bytes[0] / 1024 / 1024 / el
                    print(f"  {done_bytes[0]/1024/1024:6.0f}/{size/1024/1024:.0f}MB  {sp:5.2f}MB/s  eta={(size-done_bytes[0])/1024/1024/sp if sp else 0:4.0f}s  errs={len(errors)}", flush=True)
        except Exception as e:
            with lock: errors.append(str(e))
        q.task_done()

ths = [threading.Thread(target=worker, daemon=True) for _ in range(THREADS)]
for t in ths: t.start()
for t in ths: t.join()
out.close()
if errors:
    print("ERRORS:", errors[:5]); sys.exit(1)

print(f"downloaded in {time.time()-t0:.0f}s, verifying md5...", flush=True)
h = hashlib.md5()
with open(OUT, "rb") as f:
    for blk in iter(lambda: f.read(1024 * 1024 * 16), b""): h.update(blk)
print("zip md5:", h.hexdigest(), "OK" if h.hexdigest() == EXPECT_MD5 else "MISMATCH")
if h.hexdigest() != EXPECT_MD5:
    sys.exit(1)
print("zip OK:", zipfile.is_zipfile(OUT))
with zipfile.ZipFile(OUT) as z:
    info = z.getinfo("UPDATE.APP")
    print(f"UPDATE.APP uncompressed={info.file_size/1024/1024:.0f}MB", flush=True)
    with z.open("UPDATE.APP") as src, open(APP, "wb") as dst:
        shutil.copyfileobj(src, dst, 1024 * 1024 * 8)
print(f"extracted: {os.path.getsize(APP)} bytes")
h = hashlib.md5()
with open(APP, "rb") as f:
    for blk in iter(lambda: f.read(1024 * 1024 * 16), b""): h.update(blk)
print("UPDATE.APP md5:", h.hexdigest())
os.remove(OUT)
print("removed zip")
