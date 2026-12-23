import sys, io, zipfile
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
import urllib.request

def rng(url, a, b):
    req = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0", "Range": f"bytes={a}-{b}"})
    return urllib.request.urlopen(req, timeout=60).read()

def head_size(url):
    req = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0", "Range": "bytes=0-0"})
    r = urllib.request.urlopen(req, timeout=60)
    cr = r.headers.get("Content-Range", "")
    return int(cr.split("/")[-1]) if "/" in cr else int(r.headers.get("Content-Length", 0))

def list_zip(url):
    sz = head_size(url)
    tail = rng(url, max(0, sz - 65536), sz - 1)
    # find EOCD
    i = tail.rfind(b"PK\x05\x06")
    cd_size = int.from_bytes(tail[i+12:i+16], "little"); cd_off = int.from_bytes(tail[i+16:i+20], "little")
    cd = rng(url, cd_off, cd_off + cd_size - 1)
    # parse central directory
    out = []; p = 0
    while p < len(cd) and cd[p:p+4] == b"PK\x01\x02":
        csz = int.from_bytes(cd[p+20:p+24], "little"); usz = int.from_bytes(cd[p+24:p+28], "little")
        nlen = int.from_bytes(cd[p+28:p+30], "little"); elen = int.from_bytes(cd[p+30:p+32], "little"); clen = int.from_bytes(cd[p+32:p+34], "little")
        name = cd[p+46:p+46+nlen].decode("utf-8", "replace")
        out.append((name, usz, csz))
        p += 46 + nlen + elen + clen
    return sz, out

BASE = {
  "B391": "https://update.dbankcdn.com/download/data/pub_13/HWHOTA_hotaMigrate_900_9/c1/v3/ef295f25397742bf9c5af30072773860/",
  "B387": "https://update.dbankcdn.com/download/data/pub_13/HWHOTA_hotaMigrate_900_9/fe/v3/5fd022293c6b452683d5af0b2805a4a9/",
}
for b, base in BASE.items():
    for pkg in ["update.zip", "full/update.zip", "FRD-AL10_all_cn/update_full_FRD-AL10_all_cn.zip", "full/FRD-AL10_all_cn/update_full_FRD-AL10_all_cn.zip", "public/update_data_full_public.zip", "full/public/update_data_full_public.zip"]:
        url = base + pkg
        try:
            sz, files = list_zip(url)
            print(f"{b} {pkg}  TOTAL={sz/1024/1024:.0f}MB")
            for n, usz, csz in files[:12]:
                print(f"     {usz/1024/1024:8.1f}MB  {n}")
        except Exception as e:
            pass
