import re, sys, io, urllib.request, json
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
UA = {'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0 Safari/537.36'}
def fetch(u):
    try:
        with urllib.request.urlopen(urllib.request.Request(u, headers=UA), timeout=30) as r:
            return r.read().decode('utf-8', 'replace')
    except Exception as e:
        return None
c = fetch('https://sj.qq.com/appdetail/com.iflytek.spark')
print('len', len(c) if c else None)
for m in list(re.finditer(r'com\.iflytek\.spark', c))[:40]:
    s = max(0, m.start() - 60)
    seg = c[s:m.start() + 200]
    if 'apk' in seg.lower() or 'url' in seg.lower() or 'download' in seg.lower() or 'version' in seg.lower():
        print('@%d: %s' % (m.start(), seg.replace('\n', ' ')[:250]))
# find apk urls with iflytek in filename
for m in list(re.finditer(r'imtt[^"\\ ]+', c))[:10]:
    print('imtt:', m.group()[:200])