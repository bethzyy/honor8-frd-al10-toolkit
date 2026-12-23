import sys, io, re
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
import urllib.request
import xml.etree.ElementTree as ET

LISTINGS = {
  "B391 (EMUI5.0)": "https://update.dbankcdn.com/download/data/pub_13/HWHOTA_hotaMigrate_900_9/c1/v3/ef295f25397742bf9c5af30072773860/",
  "B387 (EMUI5.0)": "https://update.dbankcdn.com/download/data/pub_13/HWHOTA_hotaMigrate_900_9/fe/v3/5fd022293c6b452683d5af0b2805a4a9/",
  "B377 (EMUI4.1)": "https://update.dbankcdn.com/download/data/pub_13/HWHOTA_hotaMigrate_900_9/7b/v3/3cbe4a9bad0b4688ab88c74b3d6ae88a/",
  "8.0.0.558": "https://update.dbankcdn.com/download/data/pub_13/HWHOTA_hotaMigrate_900_9/46/v3/7411a93c48a748cfae0d2af50cf36a32/",
}
for name, base in LISTINGS.items():
    print("=" * 80); print(name, base)
    try:
        xml = urllib.request.urlopen(urllib.request.Request(base + "full/filelist.xml", headers={"User-Agent": "Mozilla/5.0"}), timeout=60).read()
        root = ET.fromstring(xml)
        for v in root.iter("vendorInfo"):
            print(f"  vendor: name={v.get('name')} subpath={v.get('subpath')} package={v.get('package')}")
            for f in v.iter("file"):
                sp = f.findtext("spath"); md5 = f.findtext("md5"); sz = f.findtext("size")
                print(f"     file: {sp}  {int(sz)/1024/1024:.1f}MB  md5={md5}")
    except Exception as e:
        print("  ERROR:", e)
