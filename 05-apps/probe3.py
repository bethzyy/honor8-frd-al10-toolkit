import re, sys, io, urllib.request
sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8', errors='replace')
MUA = {'User-Agent': 'Mozilla/5.0 (Linux; Android 10; Pixel 4) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0 Mobile Safari/537.36'}
def fetch(u):
    try:
        with urllib.request.urlopen(urllib.request.Request(u, headers=MUA), timeout=30) as r:
            return r.read().decode('utf-8', 'replace')
    except Exception as e:
        return None
for pkg in ['com.iflytek.spark', 'com.tencent.hunyuan.app.chat', 'com.moonshot.kimichat']:
    for tpl in ['https://a.app.qq.com/o/simple.jsp?pkgname=%s', 'https://sj.qq.com/myapp/detail.htm?apkName=%s', 'https://android.myapp.com/myapp/detail.htm?apkName=%s']:
        c = fetch(tpl % pkg)
        if not c:
            print(pkg, tpl.split('?')[0], 'FAIL'); continue
        apks = re.findall(r'(?i)https?:[^"\'<> ]+?\.apk[^"\'<> ]*', c)
        apks = [a for a in apks if pkg.replace('.', '') not in a and 'qqdownloader' not in a][:4]
        print(pkg, tpl.split('?')[0], 'len', len(c), 'apks', apks)