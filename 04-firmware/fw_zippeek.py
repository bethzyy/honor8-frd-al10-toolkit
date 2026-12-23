"""Peek into a remote zip via HTTP Range requests (zipfile over a seekable HTTP file object).
usage: fw_zippeek.py URL [max_entries_to_dump] [entry_name_substring_to_dump ...]
"""
import sys, io, urllib.request, zipfile, struct
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
URL = sys.argv[1]
dump_n = int(sys.argv[2]) if len(sys.argv) > 2 else 40
subs = sys.argv[3:]

class HttpFile:
    def __init__(self, url):
        self.url = url
        self.pos = 0
        self.size = self._probe()
        self.nreq = 0
        self.nbytes = 0
        self.closed = False
    def seekable(self):
        return True
    def _probe(self):
        req = urllib.request.Request(self.url, headers={'Range': 'bytes=0-0', 'User-Agent': 'hifw/1.0'})
        with urllib.request.urlopen(req, timeout=60) as r:
            cr = r.headers.get('Content-Range')
            return int(cr.split('/')[-1])
    def seek(self, off, whence=0):
        if whence == 0: self.pos = off
        elif whence == 1: self.pos += off
        else: self.pos = self.size + off
        return self.pos
    def tell(self):
        return self.pos
    def read(self, n=-1):
        if n is None or n < 0: n = self.size - self.pos
        if n == 0 or self.pos >= self.size: return b''
        end = min(self.pos + n, self.size) - 1
        req = urllib.request.Request(self.url, headers={'Range': f'bytes={self.pos}-{end}', 'User-Agent': 'hifw/1.0'})
        with urllib.request.urlopen(req, timeout=300) as r:
            data = r.read()
        self.nreq += 1; self.nbytes += len(data)
        self.pos += len(data)
        return data

f = HttpFile(URL)
print(f"size={f.size}")
z = zipfile.ZipFile(f)
infos = z.infolist()
print(f"entries={len(infos)}  requests so far={f.nreq}")
for i in infos[:dump_n]:
    extra = ''
    print(f"  {i.filename}  size={i.file_size} comp={i.compress_size} method={i.compress_type} crc={i.CRC:08x}{extra}")
for i in infos:
    if subs and any(s.lower() in i.filename.lower() for s in subs) and i.file_size < 2_000_000:
        data = z.read(i)
        print(f"===== {i.filename} ({len(data)} bytes) =====")
        try:
            txt = data.decode('utf-8')
            print(txt[:6000])
        except UnicodeDecodeError:
            print(repr(data[:2000]))
print(f"total requests={f.nreq} bytes={f.nbytes}")
