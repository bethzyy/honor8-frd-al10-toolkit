import re, os, glob, collections, sys
outd = r'<WORKDIR>\adblog\rootfs_dump'
svcs = {}
trig = collections.defaultdict(list)
for p in sorted(glob.glob(outd + r'\*')):
    if not os.path.isfile(p) or p.endswith(('rc_all.txt', 'bylink.txt')):
        continue
    cur = None
    cur_svc = None
    for line in open(p, encoding='utf-8', errors='replace'):
        s = line.rstrip('\n')
        m = re.match(r'^service\s+(\S+)\s+(.*)$', s)
        if m:
            cur_svc = m.group(1)
            svcs[cur_svc] = {'bin': m.group(2), 'opts': [], 'file': os.path.basename(p)}
            continue
        if re.match(r'^on\s+', s):
            cur = s.strip()[3:]
            cur_svc = None
            continue
        if s.startswith(('\t', '    ')):
            if cur_svc:
                svcs[cur_svc]['opts'].append(s.strip())
            m2 = re.match(r'^\s+(start|restart|class_start|class_reset)\s+(\S+)', s)
            if m2 and cur:
                trig[(m2.group(1), m2.group(2))].append(cur)
print('=== name | binary | class | D | seclabel | user | triggers')
for name, v in svcs.items():
    opts = v['opts']
    cls = [o for o in opts if o.startswith('class')]
    dis = any(o == 'disabled' for o in opts)
    secl = [o for o in opts if o.startswith('seclabel')]
    user = [o for o in opts if o.startswith('user')]
    t = trig.get(('start', name), []) + trig.get(('restart', name), [])
    print(f"{name:22s} {v['bin'][:42]:42s} {(cls[0] if cls else '-')[:14]:14s} {'D' if dis else ' '} "
          f"{(secl[0].split()[-1] if secl else '-'):18s} {(user[0] if user else '-')[:12]:12s} {t}")
print()
print('=== class_start triggers:')
for (k, v), c in trig.items():
    if k == 'class_start':
        print(v, c)
