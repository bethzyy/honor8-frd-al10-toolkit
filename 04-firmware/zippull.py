"""Pull one entry from a remote zip via HTTP Range requests.
usage: zippull.py URL entry_name outfile
"""
import sys, io, urllib.request, zipfile
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
URL = sys.argv[1]
ENTRY = sys.argv[2]
OUT = sys.argv[3]

class HttpFile:
    def __init__(self, url):
        self.url = url
        self.pos = 0
        req = urllib.request.Request(url, headers={'Range': 'bytes=0-0', 'User-Agent': 'hifw/1.0'})
        with urllib.request.urlopen(req, timeout=60) as r:
            self.size = int(r.headers.get('Content-Range').split('/')[-1])
        self.nreq = 0
        self.nbytes = 0
    def seekable(self):
        return True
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
        self.nreq += 1
        self.nbytes += len(data)
        self.pos += len(data)
        return data

f = HttpFile(URL)
z = zipfile.ZipFile(f)
i = z.getinfo(ENTRY)
print('entry size=%d comp=%d method=%d crc=%08x' % (i.file_size, i.compress_size, i.compress_type, i.CRC))
data = z.read(i)
print('read %d bytes, requests=%d http_bytes=%d' % (len(data), f.nreq, f.nbytes))
open(OUT, 'wb').write(data)
print('saved', OUT)
