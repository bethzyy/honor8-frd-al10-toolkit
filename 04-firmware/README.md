# 04-firmware —— 找升级包、远程查看、下载

## 升级包来源（两条腿）

1. **社区固件索引**：<https://professorjtj.github.io/firmwards.hash>（`fw_catalog.py` 解码，查 FRD-AL10 各版本的目录哈希）。
2. **华为更新 CDN**（直接下）：
   ```
   https://update.dbankcdn.com/download/data/pub_13/HWHOTA_hotaMigrate_900_9/<哈希前2位>/v3/<哈希>/full/update.zip
   ```
   同目录 `full/filelist.xml` 里列出 `update.zip`、`UPDATE.APP`、`VERSION.mbn` 等文件的大小和 md5。

### 本项目用到的目录

| 版本 | 目录哈希 | CDN 路径前缀 | 文件 | 大小 | md5 |
|---|---|---|---|---|---|
| B391 (EMUI 5.0) | `ef295f25397742bf9c5af30072773860` | `c1/v3/` | `full/update.zip` | 1,385,697,571 | `FCCE7B9B4C1D418A20F1ABEF1BDF183F` |
| 8.0.0.558 (EMUI 8.0) | `7411a93c48a748cfae0d2af50cf36a32` | `46/v3/` | `full/update.zip` | 1,492,889,104 | `F2836BA88BBFA1DF389561C7BB2C1019` |
| B387 (EMUI 5.0，备用) | `5fd022293c6b452683d5af0b2805a4a9` | `fe/v3/` | — | — | — |
| B377 (EMUI 4.1，备用) | `3cbe4a9bad0b4688ab88c74b3d6ae88a` | `7b/v3/` | — | — | — |

## 脚本

| 文件 | 用途 |
|---|---|
| `fw_catalog.py` | 解码 `firmwards.hash`（自定义 base64 + 18-bit 码 + LZW），筛出 FRD-AL10 条目 |
| `fw_listings.py` | 拉取各版本目录的 `filelist.xml`，打印文件大小与 md5 |
| `fw_peek.py` / `fw_zippeek.py` | 用 HTTP Range 读 zip 尾部 EOCD + 中央目录，**不下载整包**列出/读取内部文件 |
| `zippull.py` | 从远程 zip 拉取单个 entry（Range 取该 entry 的压缩数据再解压） |
| `fw_dl_zip.py` | 16 线程 Range 分块下载 + md5（UA 用 `hifw/1.0`；华为 CDN 不带这个 UA 会 400） |
| `fw_dl_b391.py` / `fw_dl_558.py` | 针对两个版本的下载脚本（带 md5 校验、拼块） |
| `fw_inspect_b391.py` | 下载后检查 UPDATE.APP 模块表 |
| `fw_http_serve.py` | 本地 HTTP 服务（给手机浏览器/下载用） |
| `fw_probe.ps1` / `fw_check.ps1` / `fw_verify.ps1` / `fw_log.ps1` / `fw_push*.ps1` | Windows 辅助：探测、校验、推送到 SD 卡 |

> 提示：`zippull.py` 实测拉一个 3 MB 的 update-binary 只要 ~3 秒、~67 KB HTTP 流量（Range 只取所需），比下 1.4 GB 整包省得多。
