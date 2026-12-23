#!/usr/bin/env python3
"""
pkgtype.py -- 读懂华为 UPDATE.APP 包头：PACKAGE_TYPE / CURVER / VERLIST

为什么要看这个：
  华为的全量包分两种，决定了能不能用"三键强刷 / SD 卡强刷"：
    ONLINE_UPDATE  = 在线 OTA 包（华为 CDN 上 full/update.zip 里的那种）
                     升级程序要求"在线授权"(update.auth.prop.pass == true)，
                     手动放进 dload 目录强刷时授权属性永远是 false -> 必败
                     （错误栈 02,02,02,02,10，屏幕"升级失败"，无进度条）
    OFFLINE_UPDATE = 离线 SD 卡强刷包（dload 包）
                     升级程序日志 "package type offine,ignore" -> 不查授权
    VERLIST        = 允许从哪些版本升过来（例如 FRD-AL10C00EMUI50）
    CURVER         = 包自身的版本（例如 FRD-AL10C00EMUI80）

用法：
  python pkgtype.py UPDATE.APP [--md5]
只读文件前 4 MB，不会修改任何东西；--md5 会顺带算整个文件的 md5（3 GB 约半分钟）。
"""
import hashlib
import re
import sys

# Windows 控制台默认 GBK，这里统一切到 UTF-8，避免中文/符号打印报错
for _s in (sys.stdout, sys.stderr):
    try:
        _s.reconfigure(encoding="utf-8", errors="replace")
    except (AttributeError, ValueError):
        pass

HEADER_LEN = 4 << 20
KW_FIELD = 0x28  # 包头里"关键字 -> 值"的固定字段间距（实测 B391 / 558 / 562 三个包一致）


def read_head(path):
    with open(path, "rb") as f:
        return f.read(HEADER_LEN)


def find_kw(head, kw):
    m = re.search(rb"(?<![A-Z_])" + kw.encode() + rb"(?![A-Z_])", head)
    return m.end() if m else -1


def value_after(head, pos, pattern, span=0x400):
    m = re.compile(pattern).search(head, pos, pos + span)
    return (m.group().decode(), m.end()) if m else (None, pos)


def main():
    if len(sys.argv) < 2:
        print(__doc__)
        sys.exit(1)
    path = sys.argv[1]
    head = read_head(path)
    size = None
    try:
        import os
        size = os.path.getsize(path)
    except OSError:
        pass

    magic_ok = head[0x5C:0x60] == b"\x55\xaa\x5a\xa5"
    m = re.search(rb"[A-Za-z0-9]{4,8}", head[0x68:0x78])
    product = m.group().decode() if m else "?"
    m = re.search(rb"\d{4}\.\d{2}\.\d{2}", head[0x60:0x100])
    date = m.group().decode() if m else "?"
    build_time = "?"
    if m:
        date_tail = m.group()[-8:]  # 日期末 8 位（如 20.09.30）本身也像时间，要跳过
        for t in re.finditer(rb"\d{2}\.\d{2}\.\d{2}", head[m.end():m.end() + 0x100]):
            if t.group().decode() != date_tail.decode():
                build_time = t.group().decode()
                break

    ver_pat = rb"[A-Z]{3,4}-[A-Z0-9]{3,}(?:EMUI\d{2})?"
    ptype = None
    p = find_kw(head, "PACKAGE_TYPE")
    if p > 0:
        ptype, _ = value_after(head, p, rb"(?:ONLINE|OFFLINE)_UPDATE", KW_FIELD * 4)
    curver = None
    p = find_kw(head, "CURVER")
    if p > 0:
        curver, _ = value_after(head, p, ver_pat)
    verlist = []
    p = find_kw(head, "VERLIST")
    if p > 0:
        end = p
        while True:
            v, e = value_after(head, end, ver_pat, KW_FIELD * 3)
            if not v or e - end > KW_FIELD * 3:
                break
            verlist.append(v)
            end = e
    # VERLIST 里的值有时和前一个字段的尾巴连在一起（如 ',"FRD-AL10C00EMUI50'），统一清洗
    curver = curver[curver.find("FRD-"):] if curver and "FRD-" in curver else curver
    verlist = [v[v.find("FRD-"):] if "FRD-" in v else v for v in verlist]

    print(f"文件        : {path}")
    print(f"大小        : {size:,} 字节" if size else "大小        : ?")
    print(f"包头魔数    : {'正常 (0x55aa5aa5 @0x5c)' if magic_ok else '异常！不是 UPDATE.APP？'}")
    print(f"产品/日期   : {product} / {date} {build_time}")
    print(f"CURVER      : {curver or '?'}   <- 包自己的版本")
    print(f"VERLIST     : {', '.join(verlist) if verlist else '?'}   <- 允许从这些版本升级")
    print(f"PACKAGE_TYPE: {ptype or '?'}")
    if ptype == "ONLINE_UPDATE":
        print("结论        : [!] 在线 OTA 包 —— 三键/SD 卡强刷会被'在线授权'拦下，只能走 HOTA 或改 update-binary 的路线")
    elif ptype == "OFFLINE_UPDATE":
        print("结论        : [OK] 离线强刷包 —— 可走 SD 卡 dload 通道（三键或 --user_sd_update），不查授权，但会查 VERLIST")
    if "--md5" in sys.argv:
        h = hashlib.md5()
        with open(path, "rb") as f:
            for chunk in iter(lambda: f.read(8 << 20), b""):
                h.update(chunk)
        print(f"md5         : {h.hexdigest()}")


if __name__ == "__main__":
    main()
