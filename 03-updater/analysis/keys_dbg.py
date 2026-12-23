import re
k = open(r'<WORKDIR>\elev\bl\rec171\res\keys', encoding='utf-8').read()
print(repr(k[-260:]))
print('v2 count:', k.count('v2 '))
for m in re.finditer(r'v2\s*\{', k):
    print('v2 at', m.start(), repr(k[m.start():m.start()+60]))
i = k.find('}}')
print('first }} at', i, repr(k[i-60:i+10]))