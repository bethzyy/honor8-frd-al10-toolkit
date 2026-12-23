import re, sys, io, urllib.request, json
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
UA = {'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0 Safari/537.36'}

def fetch(u):
    try:
        req = urllib.request.Request(u, headers=UA)
        with urllib.request.urlopen(req, timeout=30) as r:
            return r.read().decode('utf-8', 'replace')
    except Exception as e:
        return None

for pkg in sys.argv[1:]:
    u = 'https://sj.qq.com/myapp/detail.htm?apkName=' + pkg
    c = fetch(u)
    print('=====', pkg, 'len', len(c) if c else None)
    if not c:
        continue
    for kw in ['iflytek', 'hunyuan', 'moonshot', 'apkurl', 'apkUrl', 'downloadUrl', 'appDownUrl', 'apk_url']:
        for m in list(re.finditer(re.escape(kw), c, re.I))[:2]:
            s = max(0, m.start() - 120)
            print('  [%s] %s' % (kw, c[s:s + 400].replace('\n', ' ')[:380]))
