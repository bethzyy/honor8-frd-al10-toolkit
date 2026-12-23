# 荣耀8 FRD-AL10 刷机经验（持续更新）

> ## ⚡ 交接说明（2026-12-19 16:35，从"悠然总管"session 移交）
> **你（"手机刷机"session）现在全权负责把这台荣耀8 从 EMUI 4.1 升到 EMUI 8.0。用户已授权"全权做主直到刷机成功"，数据不需要备份。**
> - 先读完本文件再动手，**不要重走已验证的死路**（第二节、第四节）
> - 当前卡点：**B391 过渡包已在电脑上准备好，只差送进手机**（第九节）
> - 每次新发现追加到本文件末尾（K8 刷机时的做法）
> - 需要用户按键/插拔时，用 `%USERPROFILE%\.dsh\call-user.ps1 -Session "手机刷机" -Reason "..."` 语音喊他（UTF-8 BOM 的 .ps1 包装）
> - 用户在中国，说中文，喜欢简洁直接的结果

> 设备：荣耀8 全网通高配 FRD-AL10 / C00 / CN，Kirin 950 (hi3650)，arm64
> 当前：FRD-AL10C00B171，EMUI 4.1 / Android 6.0，安全补丁 2016-10-01
> SN <SN>，IMEI <IMEI>，adb 序列号 <SN>
> 手机 WiFi IP <局域网IP>，电脑 <局域网IP>（同网段）
> bootloader **锁**（verifiedbootstate GREEN），未 root
> **adb**：`C:\D\CAIE_tool\MyAIProduct2\mmauto\pt28\platform-tools\adb.exe`（v40，2019）
>   ⚠️ 另有 `C:\D\CAIE_tool\platform-tools\adb.exe`（v41，2026-11）。**两个版本互杀 daemon**（"adb server version doesn't match; killing"）→ 推大文件时若别的 session 用新版，push 会 "Connection reset by peer"。**只运行一个 adb server，推送期间别让别的进程碰 adb。**
> Python：`%USERPROFILE%\.dsh\dsh-runtimes\dsh-primary-runtime\dependencies\python\python.exe`
> 用户已确认：手机数据不需要备份

> ⚠️ 机型辨析：FRD-AL10 是**荣耀8**，不是荣耀 V8（V8 = KNT-AL10）。两者同 Kirin 950 但固件不通用。

## 一、目标版本线（已证实存在）

| 系统 | 版本 | 备注 |
|---|---|---|
| EMUI 4.1 / A6 | B171、B173、B175 | 当前 B171 |
| EMUI 5.0 / A7 | B387（2017-06）、**B391**（2017-08，CDN 上的末版） | 过渡必需（B395/B396 只见于百度网盘，华为 CDN 上没有） |
| EMUI 8.0 / A8 | 8.0.0.520（公测）、8.0.0.556、**8.0.0.562**（正式，2018-07-25） | 最终目标 |

## 二、2026-12-19 两次失败

### 失败 1：坏包
- `/sdcard/dload/update_FRD-AL10_all_cn.app`（1.68GB，12-18 21:22 下载）→ md5 `d41d8cd9…` = **空文件**，下载残缺。已删。

### 失败 2：EMUI 8.0 包被 bootloader 拒
- `/sdcard/dload/UPDATE.APP`（3,069,173,432 B，md5 `527efc831d47c74f8fdc5937f117b00a`，头部 `HW7x27 2018.07.11`，内含 `FRD-AL10C00EMUI80`）→ 三键 dload → 屏幕只显示"升级失败"，无进度条、无错误码
- 包内字符串有 `Error verifying vbmeta image: unsupported AVB version` → EMUI 8 包带 AVB 签名，**B171 bootloader 不认**
- **结论：4.1 不能直接跳 8.0，必须先刷 EMUI 5.0 过渡**（所有成功记录都是 4.1→5.0→8.0）

## 三、三键 dload 操作（已验证可行）

1. 拔 USB → 关机
2. 同时按住 **音量+ / 音量- / 电源** 三键 → 出现粉色进度条后松手
3. 失败后长按电源正常开机，系统不受影响（B171 保持）

## 四、固件来源现状（2026-12）→ ✅ 已解决：华为 CDN 直链

**官方固件全在华为 CDN 上，免签名直接 HTTP 下载**（`update.dbankcdn.com`，Range 支持，HEAD 403 但 GET 200/206）。

### 方法（`hifw` 库 @ C:\D\CAIE_tool\MyAIProduct2\手机刷机\hifw）
- 目录：`https://professorjtj.github.io/firmwards.hash`（LZW 压缩的 JSON，hifw.catalog.decode_catalog 解；3 字符→18 位小端 code，表 = 24 空 + 232 单字节）
- `fetch_builds('FRD-AL10','C00')` → 列出所有版本 + 每个版本的 CDN 目录
- 每个目录 `full/filelist.xml` 列出包；**dload 要的是 `full/update.zip`**（内含 2.7 GB 的 UPDATE.APP = base+bootloader）
- `update_full_FRD-AL10_all_cn.zip` 是**定制包**（149 MB UPDATE.APP + 预装资源），单独刷不行 → 昨晚那个 1.68 GB 的就是它
- 不需要的：HiSuite / Hisuite-Proxy / Firmware Finder 网页 / 华为账号

### FRD-AL10 C00 全部可用版本（2026-12-19 实测）
| 版本 | CDN 目录 | update.zip |
|---|---|---|
| 8.0.0.558 (EMUI 8) | .../900_9/46/v3/7411a93c48a748cfae0d2af50cf36a32/ | — |
| 8.0.0.556 | .../900_9/21/v3/38e477cd930d412da8dff8b60c8d7b06/ | — |
| **B391 (EMUI 5.0)** | .../900_9/c1/v3/ef295f25397742bf9c5af30072773860/ | 1322 MB → UPDATE.APP 2748 MB |
| B387 (EMUI 5.0) | .../900_9/fe/v3/5fd022293c6b452683d5af0b2805a4a9/ | 1311 MB → UPDATE.APP 2748 MB |
| B377 (EMUI 4.1) | .../900_9/7b/v3/3cbe4a9bad0b4688ab88c74b3d6ae88a/ | — |
| B368 (EMUI 4.1) | .../900_9/e5/v3/aef872db9ffd42139ab605809dd9ff2d/ | — |
（前缀统一 `https://update.dbankcdn.com/download/data/pub_13/HWHOTA_hotaMigrate_900_9`）

- 其他死路：professorjtj.web.app、download.huawei.com、huaweifirmware.com、consumer.huawei.com/cn/support、7to.cn（第三方精简包）、CSDN 引流付费
- 用户 Downloads 里 `FRD-AL00C00B396.txt` = 百度网盘 `pan.baidu.com/s/1qZdJ6aw` 提取码 `d1be`（AL00 包，不需要了）

## 五、解锁 bootloader（后续阶段，未开始）

- 华为官方解锁码 2018-05 永久关闭；DC-Unlocker 实质停更（2023），不列 FRD
- **PotatoNV**（github.com/kitsuned/PotatoNV）：支持 Kirin 950，需拆机短接测试点，2026-12 仍活跃
- **CVE-2019-2215 临时 root 写 nvme**（github.com/3801sadas/Huawei-Mediapad-M5-Lite-10-Bootloader-Unlock---Temp-root）：免拆机，要求补丁 < 2019-10，B171 满足；**FRD 上未实测**
- werasik2aa/Huawei-Unlock-Tool 要求 EMUI 8/9，不适用 4.1

## 六、ROM 资源

- TWRP：twrp.me/huawei/huaweihonor8.html（frd，Dees_Troy 维护）
- LineageOS 从未官方支持 frd
- hisi-oss/android_device_huawei_hi3650-8-common（EMUI 8 公共树，lineage-20 分支活跃）
- WQHlah/android_device_huawei_frd：FRD-AL10 专属 LOS20 设备树（2026-12-06，未构建），作者实机 **LOS 16 GSI + EMUI 8.0 vendor 可用**（Wi-Fi/BT/NFC/指纹正常）→ **升到 EMUI 8 后可刷 GSI**
- Clementinex9/lineageos-20-eva-al10：P9 EVA 的 LOS20 一键包（同 hi3650），可参考

## 七、方法论（来自 K8 刷机经验）

- 每次新发现写进本文件
- 物理操作（按键/插拔）卡住时标 blocked 等用户，不空转
- 先验证包完整性（md5 / 能读最后一字节）再让用户按键

## 八、华为 CDN 下载实测（2026-12-19）

- 单连接 **0.5 MB/s**，多线程有效但总吞吐上限约 **3–5 MB/s**（本机到 update.dbankcdn.com）
- 1.32 GB 的 B391 update.zip 用时约 7 分钟（16 线程 × 2 MB 块）
- 脚本：`browser_ctl\fw_dl_b391.py`（线程池 + Range，带重试和进度）；下载后自动解出 UPDATE.APP 并算 md5
- 推送脚本：`browser_ctl\fw_push_b391.ps1`（清空 /sdcard/dload → push → 两端 md5 对比）
- 坑：第一次用 `ThreadPoolExecutor.map` 卡在 16 MB 不动（map 是惰性 + 某些 chunk 在 sleep 重试时不输出）→ 改成 queue + daemon 线程 + 每 40 块打印一次
- 坑：`adb exec-out screencap -p > file` 在 PowerShell 里会损坏二进制 → 用 `adb shell screencap -p /sdcard/x.png` + `adb pull`

## 九、B171 → B391 实施（2026-12-19，卡在"包送不进手机"）

**B391 包已就绪**：`C:\D\CAIE_tool\MyAIProduct2\手机刷机\UPDATE_B391.app`，2748 MB，md5 `aabdb67f5e5298ff4caf2f7c64d05c57`
- 头：`55 AA 5A A5` + `HW7x27` + `2017.08.17` + `SHA256RSA`，内含 `FRD-AL10C00EMUI50` ✓（已验证）
- 来源：`.../900_9/c1/v3/ef295f25397742bf9c5af30072773860/full/update.zip`（1322 MB，下载 416 s，零错误）
- 手机 `/sdcard/dload/` 当前已清空（旧包和半截文件都删了）

### 卡点：adb push 2.75 GB 到 /sdcard 会卡死
- 第一次：5 s 就 "Connection reset by peer" → 原因是两个 adb 版本互杀 daemon
- 第二次：daemon 干净后开始传，**5.6 MB/s 跑了 300 MB 后降到 0.07 MB/s，10 分钟只多 40 MB** → Android 6 的 sdcard FUSE 写大文件会卡
- 已试：手机 toybox **没有 wget**，/system/bin 没有 curl/nc → 走不了"手机从电脑 HTTP 下"
- **未试（建议顺序）**：
  1. `adb push` 到 **`/data/local/tmp/UPDATE.APP`**（ext4，不走 FUSE，42 GB 空间），推完 `adb shell cp /data/local/tmp/UPDATE.APP /sdcard/dload/`。刚才测到 20 秒时还没出数就被打断了，没拿到速度
  2. 若 1 也慢：**分段推**——电脑上 `split -b 200M` 切成 14 段，逐段 push（每段短，卡住重推那一段即可），手机上 `cat part_* > /data/local/tmp/UPDATE.APP`，md5 对上再 cp 到 dload
  3. 若都慢：手机上装一个终端 App 带 curl/wget（如 Termux 老版本 0.79 支持 Android 6），用 `http://<局域网IP>:8787/UPDATE_B391.app` 从电脑下（电脑端 HTTP 服务脚本：`default-workspace\browser_ctl\fw_http_serve.py`，端口 8787，目录就是这个文件夹）
  4. 或者** microSD 卡**：如果有读卡器，直接把 UPDATE.APP 复制到 SD 卡根目录的 `dload/` 文件夹，插手机三键升级（最快最稳）
- 推完后**必须**手机端 `md5sum /sdcard/dload/UPDATE.APP` = `aabdb67f5e5298ff4caf2f7c64d05c57`

### 然后三键
1. 拔 USB → 关机
2. 同时按住 **音量+ / 音量- / 电源** → 粉色进度条松手（上次验证过能进 dload 模式）
3. 等 10–15 分钟自动重启 → EMUI 5.0 向导
4. 成功后 adb 看 `getprop ro.build.display.id` 应为 `FRD-AL10C00B391`

### B391 成功后 → EMUI 8
- 从 CDN 下 `.../900_9/46/v3/7411a93c48a748cfae0d2af50cf36a32/full/update.zip`（8.0.0.558），同样流程解出 UPDATE.APP 推手机三键
- 8.0.0.558 的 UPDATE.APP 已知能被 dload 读（昨天那次是 B171 bootloader 拒，不是包的问题），B391 的 bootloader 应该认

### dload 失败排查备忘
- "升级失败"无进度条 = 包校验阶段被拒（机型/版本/签名不匹配）
- 日志在 `/cache/recovery`（无 root 读不到），sdcard 不留痕
- 失败不影响系统，长按电源正常开机即可

### 本节用过的脚本（default-workspace\browser_ctl\）
- `fw_dl_b391.py` — 16 线程 Range 下载 + 解压 + md5（改 URL 即可下 8.0.0.558）
- `fw_push_b391.ps1` — 清 dload → push → 两端 md5（**UTF-8 BOM**，PS 5.1 读无 BOM 中文路径会乱码）
- `fw_http_serve.py` — 本地 HTTP 服务，给手机下载用
- `fw_catalog.py` / `fw_listings.py` / `fw_peek.py` — 列目录、读 filelist、Range 看 zip 内容
- `hifw\` — GitHub majaahh/hifw，`fetch_builds('FRD-AL10','C00')` 列全部版本

## 十、接手结果（DeepSeek 会话"手机刷机"，2026-12-19 16:53–17:05）

### 推包问题已解决（不再卡）
- 推 `/data/local/tmp/UPDATE.APP`（ext4）：488 s，约 6 MB/s，稳定不掉速
- 手机内 `cp /data/local/tmp/UPDATE.APP /sdcard/dload/UPDATE.APP`：45 s（约 60 MB/s），之前"adb push 直推 /sdcard 掉到 0.07 MB/s"是 adb+FUSE 路径的问题，手机内 cp 没有这个问题
- 两端 md5 均 `aabdb67f5e5298ff4caf2f7c64d05c57` ✓；dload 目录只有 UPDATE.APP；电量 100%

### 三键 dload B391 → **升级失败**（用户 16:58 实测，屏幕"升级失败"无进度条）
- 包本身没问题（签名格式 2017-08 SHA256RSA，非 AVB；型号 FRD-AL10C00 ✓；md5 ✓）
- 失败原因锁定为 **VERLIST 白名单**：三键 dload 会校验来源版本
  - B387 / B391（EMUI 5.0）：VERLIST = `FRD-AL10C00EMUI50`（只有 5.0，没有 4.1）
  - 8.0.0.556 / 8.0.0.558（EMUI 8.0）：VERLIST = EMUI50 + EMUI80
  - B171 自己是 EMUI 4.1 → 不在任何 CDN 包的白名单里 → 三个包（B396 / 8.0.0.528 / B391）全部被拒，现象一致
- CDN 目录只有 v3，v1/v2/v4 均 404；每个版本目录只有 full/（无 delta/、dload/）
- 结论：**现有公开资源里没有任何一个包允许从 EMUI 4.1 升级**。4.1→5.0 当年靠在线差分包（已下线），且差分包也不能用三键 dload 刷。刷机路线到此封闭（除非解锁 bootloader，见第五节，均有风险/未实测）。

### 已备好但用不上的东西
- `UPDATE_558.app`（EMUI 8.0.0.558，3,066,137,876 B，md5 `2885bafb8c434a607c9168af437c8ba6`，zip md5 与 CDN filelist 一致）— 只有先到 5.0 才能刷
- 下载脚本 `browser_ctl\fw_dl_558.py`（边下边写盘，校验 filelist md5）
- CDN 包头读取脚本 `elev\fwhead.py`（Range 取 12 MB → 解压 UPDATE.APP 头 → 打印 CURVER/VERLIST/PACKAGE_TYPE）
- 手机 `/sdcard/dload/UPDATE.APP` 仍是 B391（无害，可删）；`/data/local/tmp` 已清理

### 其他已核实
- HiSuite 11 的手机端客户端 minSdk=24（Android 7+），Android 6 装不上（"解析包时出现问题"），HiSuite 路线对 B171 不可用
- 两个 adb 版本（1.0.40 / 1.0.41）会互杀 daemon，同一时间只能有一个会话用 adb

## 十一、第二轮排查（DeepSeek 会话"手机刷机"，2026-12-19 18:00–18:35）——结论：唯一剩下的路是解锁 bootloader

### 已验证（全部只读，没动手机）
- 华为升级服务器**还活着**：`http://query.hicloud.com/sp_ard_common/v2/Check.action` 对任意请求回 `{"status":"-1"}`；手机自带 HwOUC 15.4.32 真实查询（adb 启动 系统更新 → logcat `HwOUC`）→ `packageType=increment, send real version` → 服务器回 **空的 newversioninfo.xml**（HTTP 200）→ 官方已不向 B171 推任何包
- HwOUC.apk 里**没有"本地升级"的实现**（MainEntranceActivity 只有"下载最新完整包"），recovery 命令模板只有 `--update_package=/HWUserData|/sdcard`（HOTA 下载包用），没有 root 写不了 `/cache/recovery/command` → recovery 路走不通
- CDN 包的 zip 结构（Range 直接读 central directory，`browser_ctl\fw_zippeek.py`）：`META-INF/com/google/android/updater-script` 最后一句是 `assert(update_huawei_pkg_from_ota_zip("UPDATE.APP"))`，`VERSION.mbn` = `FRD-AL10C00B391 / FRD-AL10C01B391` → recovery 安装也要解析同一个 UPDATE.APP 头（CURVER/VERLIST），和三键用的是同一套版本门
- B368 / B377 包头 VERLIST 同样只有 `FRD-AL10C00EMUI50`（之前表里写它们是 4.1 是错的，它们是 5.0 包）。到此 **B368/B377/B387/B391/556/558/B396 七个包全部只认 EMUI50/80**，没有任何公开包接受 EMUI41
- CDN 小坑：Range 请求带 `Mozilla/5.0` UA 回 400 "File id is invalid"，带 `hifw/1.0` UA 正常 200/206
- 手机内核 3.10.90（hi3650），`ro.debuggable=0 ro.secure=1`，`adb root` 无效；42 个分区，by-name 节点 shell 读不到

### 唯一可行路线：PotatoNV 解锁 → 官方包三键
- PotatoNV（github.com/mashed-potatoes/PotatoNV）README 的 Tested devices 表里明确有 **Honor 8 | FRD | Kirin 950**；免费；原理是测试点进 VCOM 下载模式 → 内存里跑"USB bootloader"（本身已解锁）→ 往 NVME 的 USRKEY 写新解锁码的 SHA256 → 再 `fastboot oem unlock 码`
- 已下载：`default-workspace\elev\potatonv\app\PotatoNV-next-v2.2.1-2022.03-x86\PotatoNV-next.exe`（含 `bootloaders\hisi950\{fastboot.img,xloader.img}`，选 "Kirin 950"）
- README 要求的 dc-unlocker 测试点驱动分享链接已 404 → 备选：Zadig 给 `HUAWEI USB COM 1.0`/`USB SER` 设备绑 WinUSB（PotatoNV 用 libusb-1.0，认 WinUSB）
- 解锁会**清空 data**（含 `/sdcard/dload/UPDATE.APP`）→ 解锁后要重新推 B391（9 分钟）再三键；B391 成功后再推 558 三键
- "解锁后三键能跨版本"是社区经验（未在本机验证）；若三键仍拒，备选是 TWRP/fastboot 分区线刷（有砖险，需用户单独同意）

### 用户决定：不拆机（18:30）。之后又做的只读核查（为"免拆机软件解锁"评估）
- `/sepolicy`、`/file_contexts`、`/property_contexts` 任何人可读 → 已 pull 到 `default-workspace\elev\sepolicy\`（MD5 C8C67647…/28E4D4C1…/E9CBB069…）；`init*.rc` 不可读（0750 root）；`/proc/kallsyms` 为 0，无 `/proc/config.gz`；`/dev/block` shell 读不了
- SELinux Enforcing；shell 域 `CapBnd=0xc0`（只有 SETUID/SETGID）；`/system/bin/run-as` **没有 setuid 位**（`-rwxr-x--- root shell`）→ 经典"Dirty COW 覆盖 run-as 提权"在此机不成立
- `/system/bin/install-recovery.sh` 不存在（虽然 `init.svc.flash_recovery` 服务条目还在）；`sys.*` 属性是 `system_prop`，shell 改不了 → 不能用属性触发重跑 main 类服务
- 能按需触发的 root 执行点只剩 `dumpstate`（`adb bugreport`，域 `dumpstate`，受 SELinux 限制，写不了块设备）→ 纯用户态 root 路线被 SELinux 卡死
- M5 Lite 仓库（3801sadas）确认通用思路：CVE-2019-2215 临时 root → 写 nvme 三条记录（FBLOCK=0 / USRKEY=SHA256(码)+SoC 名 / WVLOCK=明文码，7 份副本）→ `fastboot oem unlock 码`；但它只给了 Kirin 659 / 内核 4.4.23 的二进制（而且没上传），荣耀8 是 3.10.90，要自己移植
- hcu-client.com 从本机网络连不上，无法核实 HCU 是否支持 FRD 的"软件测试点"
- 结论：不拆机 → 只剩"内核漏洞移植"这一条免费实验路（可能反复重启，写 nvme 前不会变砖），或花钱（HCU，约 €19，支持与否未核实）

## 十二、Dirty COW → netd 代理 → vold 域 root → nvme 备份（2026-12-20，DeepSeek 会话"手机刷机"）

### 已拿到的能力（无需重启、不拆机、不花钱）
- Dirty COW（CVE-2016-5195）真机可用：只改 page cache，重启即还原。payload 覆盖 /system/bin/ip（offset 0），netd 域按需执行它 → 得到一个 **netd 域的 root 代理**（TCP 127.0.0.1:23950，db forward tcp:23950 tcp:23950）
- 代理协议：u32 klen + ko + u32 clen + cmd。klen>0 → init_module；模块 oldswitch.v10.ko（132120 B，MODVERSIONS=n）在 init 里把调用者进程的 SELinux 域从 netd 切到 **vold**（sid 175），返回 -ENODEV(-19) 自动卸载；随后代理 fork 的子进程以 vold 身份执行 /data/local/tmp/vcmd.sh，输出到 /data/local/tmp/vout.txt
- 实测：uid=0(root) context=u:r:vold:s0，vold 对 lock_device 全权限 → **可读可写 nvme 等所有分区**
- 工具：elev\dirtycow\（
etkmod.c、
rload.py <ko> [script] --port=23950、
rshell.py/
rnetd.py、deploy_netkmod.ps1 -OldPort N）、elev\kmod\voldswitch\voldswitch.c、elev\kmod\out\voldswitch.v10.ko、脚本 	4.sh(默认 id+dd nvme) / 	7.sh(写 nvme)
- 坑：ENODEV=19（不是 25）；wait4 跨域被 SELinux 拒（EXIT 码恒 0，不可信，看 vout.txt）；/dev 根目录 vold 不能 mkdir（标记点要用 /data/local/tmp）；vold 建的文件是 0600，脚本里要 chmod 644
- 手机端现状：agent pid 3378（/system/bin/ip，端口 23950）、旧 agent 30000（/system/bin/iptables，23948）；**重启后全部失效**，需重新 deploy_netkmod.ps1（dirtycow 再打一次）

### nvme 分区结构（/dev/block/mmcblk0p7，6 MB = 12288 扇区）
- 备份：elev\nvme\nvme_FRD-AL10_B171_20261220.bin（6291456 B，md5 3C6519BB9FC5C982D671C3544C28277D）；09:47 再读一次 md5 相同（nvme 稳定）
- 前 0x20000 全 0；之后 **7 份副本**各 0x20000（偏移 0x20000×1..7），每份末尾 u32 序号：copy1..7 = 0x1df18,19,1a,1b,1c,16,17 → **最大序号 copy5 为当前有效副本**；1 MB 之后全 0。副本间只有 HICOUL/BATCALI（电池校准）和序号不同
- 记录格式（24 字节头 + 数据，按 0x80 对齐）：u32 id | char name[8] | u32 valid | u32 len | u32 rsv | data[len]
- 关键记录：FBLOCK(id 312, len 1) = 01（锁定）；WVLOCK(id 208, len 68) = 0x55×32+0x44×32（空/擦除态）；USRKEY(id 315, len 32) = 90bccf27c90ea92bcbd07844a5f7361912f31f3e46eb5796bedd9f49b4c259a1（华为出厂写死的哈希，原码未知）；DEVLOCK=111100004c4c4c4c
- 工具：elev\nvme\nvme_unlock.py <dump> <out> --code=XXXXXXXXXXXXXXXX（按 PotatoNV 方法：WVLOCK←16 位码、USRKEY←SHA256(码) 原始 32 字节，FBLOCK 不动，7 份副本全改；--check 列记录）
- 已生成：elev\nvme\nvme_new.bin（md5 96FBDE5F6535AC3B31BFB509EAF48D16，已 push 到手机 /data/local/tmp/nvme_new.bin），解锁码 **<解锁码>**（记录在 elev\nvme\UNLOCK_CODE.txt）

### 下一步（待用户同意写 nvme）
1. vold 域执行 	7.sh：先重读 nvme 与备份 cmp（不同则中止）→ dd 写入 nvme_new.bin → 回读 cmp → POST_OK
2. db reboot bootloader → astboot oem get-bootinfo → astboot oem unlock <解锁码>（手机屏幕若出现确认，按音量+；解锁会清空 data）
3. 失败不砖：重新进系统再打 dirtycow，把原始备份写回即可
4. 解锁成功 → 重新推 B391 UPDATE.APP 到 /sdcard/dload/UPDATE.APP（md5 aabdb67f5e5298ff4caf2f7c64d05c57）→ 三键 → 再推 558 三键 → 装 DeepSeek

## 十三、解锁成功（2026-12-20 10:40）→ 推 B391

- 10:00 用户回复「同意」→ vold 通道执行 `t7.sh`：重读 nvme 与备份 cmp 一致 → 写入 `nvme_new.bin` → 回读 md5 `96FBDE5F6535AC3B31BFB509EAF48D16` = POST_OK（回读副本 `elev\nvme\nvme_post_20261220.bin`）
- `adb reboot bootloader` → `fastboot oem get-bootinfo` = locked → `fastboot oem unlock <解锁码>` → 手机出现「Unlock bootloader?」菜单 → 用户选 Yes + **按电源键确认**（不是回车）→ USB 断开（fastboot 报 Status read failed，属正常）→ 手机自动清数据
- 之后手机黑屏、电脑识别为 USB 大容量设备（VID_12D1 PID_1037 "FRD" = 华为 dload 等待模式）→ **长按电源键 15 秒** → 出现「设备不受信任」警告（= 已解锁的标志）→ 荣耀 logo → 开机向导（语言选择）
- 用户走完向导 + 开发者选项打开 USB 调试 → 11:12 adb 授权成功；系统仍 B171，电量 100%，/data 51.6G 空闲；`/sdcard/dload` 已被清空（解锁清数据连 /sdcard 一起清了）
- 解锁后 nvme 里的 USRKEY/WVLOCK 仍是新码；原厂备份保留在 `elev\nvme\nvme_FRD-AL10_B171_20261220.bin`
- 推包脚本（快路径）：`default-workspace\browser_ctl\fw_push2.ps1 -App <app>`（push 到 /data/local/tmp → cp 到 /sdcard/dload → 手机端 md5 校验，约 10 分钟）
- 下一步：fastboot 确认 unlocked → 用户 拔USB/关机/三键 → 等 B391 刷完（约 10-15 分钟，期间会重启几次）→ 再走向导+USB 调试 → 推 558 → 三键 → 装 DeepSeek（`%USERPROFILE%\Downloads\com.larus.nova_16.1.0.apk`）

## 十四、B391 刷成 → 558 卡住（2026-12-20 11:30 – 12-21 09:00）

- B391 三键成功，系统 NRDB90M test-keys（Android 7.0，EMUI 5.0），`fastboot oem get-bootinfo` = unlocked；`/data` = **f2fs**（`/dev/block/dm-3`，FDE），`/system` `/vendor` `/product` 为 dm-0/1/2 ext4。
- fastboot 只允许 `flash recovery` / `flash cache`；`fastboot boot` → Command not allowed；回锁 → `root type is risk`。解锁码 <解锁码>（elev\nvme\UNLOCK_CODE.txt）。
- Kimi 要 Android 8（minSdk 26）→ 必须上 558（EMUI 8.0，`NRD90M`→`8.0.0.558`）。

### 558 三键失败 = GPT 不兼容（⚠️ 12-22 改判：只是推断，未证实）
- B391 的 GPT 是 49 个分区（含 0 号 EFI 本身计 49 项；当时写成 48），558 的 UPDATE.APP 里是 60 个分区；userdata 起始 LBA 变了。当时按引擎日志里的 `ptable_is_same_as_emmc:USERDATA Partition is changed!` 推断为拒刷。
- **12-22 复查**：xloader 三键的失败原因没有任何日志可证；而且外置 SD 的 `dload/UPDATE.APP` 当时是 12-16 放进去的 **8.0.0.562 包**（3,069,173,432 B，§二里被 B171 拒的那个），不一定是 558。所以"B391→558 三键不行"这个结论不可靠，见 §十六（改走 recovery 自带的 dload 流程，引擎里的 `ptable_patch_gpt` 本来就会迁分区表）。

### 卡刷包路线（B558_update.zip，1.49 GB，在外置 SD `/storage/sdcard1/skipauth_pkg.tag/update.zip`）
- recovery 的安装流程：`huawei_recovery_main` → 挂 /data → 挂 /sdcard → `do_ota_update` → 写 `/data/hota_pkg_stat` → exec `/tmp/update_binary`（ub558，1.58 MB）→ 失败走 `erro_record` → 写 `/cache/recovery/last_hota`（只有错误栈，如 `sdcard/update.zip; HOTA_ERR_STACK:01,04,06,05,02,`）。
- 鉴权（12-22 静态分析订正，详见 §十六；**⚠️ 12-22 晚再次订正：下面"无条件 false"只对 dload 路径成立，`--update_package` 路径取决于 `is_need_updateauth()` 读到的 FBLOCK，分支方向之前读反了，以 §十六 为准**）：原厂 recovery 的 `install_package` **对任何包都先验整包签名**（`/res/keys`，`verify_file`），`skipauth_pkg.tag` **不免签**。它只影响"L2 鉴权"：`is_public_pkg()` = **zip 里有一个名为 `skipauth_pkg.tag` 的条目**（不是路径含这个目录）。但卡刷路径（`--update_package=`）根本走不到这一步：recovery 对 SD/USB 包**无条件**把 `update.auth.prop.pass` 设成 `false`（"E:No need to auth for sdupdate or usbupdate!" 是误导性日志），而 558 包的 PACKAGE_TYPE = `ONLINE_UPDATE` → 引擎 `getAuthResult()` 读到 false → `package auth check fail!` → return 3。这就是 12-21 07:25 原厂包必败的根因，和 `skipauth_pkg.tag` 目录无关。
- ub 再读 `update.auth.prop.pass`。之前看到的 `check_write_data_to_partition,write data error`、`resize_data_partition_for_f2fs`、`update reboot resize error!`、`dload_format_userdata` 是写分区阶段的日志字串，不是 558 卡刷的失败点。
- CRC 校验：`default_check_pkg_validate` → `crc_mbn_check_32k`（每模块 32 KiB 块 CRC-16/MCRF4XX 取反）。B391 和 558 结果一致：能验的模块 100% 正确，不能验的模块同样"不一致" → 包完整性没有证实，但两包表现相同，不是 558 包独有的问题。

## 十五、给官方 recovery 做"手术"拿日志（elev\research\mkrec3–17.py）

- recovery 镜像 `recovery_B391_module.bin`（44.9 MB）= 0x1000 安头 + Android boot image（kernel 10.8 MB + gzip ramdisk cpio newc 110 MB，page 2048）。脚本做法：解 cpio → 改 rc 文件 → 加 `/sbin/diagbin`（4 KB rootfs 标签的 ELF 启动器，execve `/system/bin/sh /sbin/diag.sh`）→ 重打包 → `fastboot flash recovery`。
- 已证实的 recovery 域（`seclabel u:r:recovery:s0`）能做：读写 `/data/local/tmp`、读写外置 SD、`/tmp` 里执行程序、`dd` 写 misc 清 BCB（4096 B 全零）、`reboot`。**不能** `mount -t vfat`（Permission denied）。
- **SELinux 在 recovery 里是 enforcing**（ramdisk 根目录有 `sepolicy`，策略里没有 `su` 域；adbd `setcon(u:r:su:s0)` 必失败 → adb shell 落在受限的 `shell` 域，读不了 /cache、动不了分区）。所以重活要交给 recovery 域的常驻脚本，adb 只是传输通道（shell 域能读写 `/data/local/tmp`）。
- **USB 为什么没有 adb**：华为 init 二进制里有 `usb_mode_cfg()`：recovery 模式下按 `ro.debuggable` 强制把 `persist.sys.usb.config` 设成 `manufacture`（或 `manufacture,adb`）并强制 `ro.adb.secure=1`，覆盖 default.prop 里的 `ro.adb.secure=0`；`manufacture` 触发器（PID 12D1:107E，hw_acm×3 + mass_storage，lun 无介质）→ Windows 只看到"USB Mass Storage Device"且启动失败（代码 10），`adbd` 根本没启动。
- v15（ro.secure=0 + on boot setprop sys.usb.config adb）→ 失败，手机停在 recovery，只能长按电源键重启。
- v16/v17 的修法：init.usb.configfs.rc 顶部加"adb 触发器先 UDC none + 删 f1..f12 链接"、末尾加兜底触发器 `on property:sys.usb.config=* → setprop sys.usb.config adb`（init 域有权限）、adb 触发器 PID 改 18D1:D00D（Windows 已有 Google "Android Sooner Single ADB Interface" 驱动，`USB\VID_18D1&PID_D00D`）；ramdisk 加 `/adb_keys`（本机 adbkey.pub，标签 adb_keys_file）+ `on early-init → restorecon /adb_keys`；`persist.sys.usb.config=adb`。
- v17 自动抓日志（不依赖 adb）：`diag_v17.sh`（recovery 域）阶段 1 等 /cache、/data 挂好 → 把上一轮 `/cache/recovery/*`、`/tmp/recovery.log` 存到 `/data/local/tmp/hota_prev_v17`（+ SD `hota_diag/prev`）；阶段 2 盯 `/cache/recovery/last_hota` 被重写（stat 变化）或日志出现 `script aborted` → 重新 mount /data（f2fs/ext4，dm 设备或 by-name/userdata）→ 把实时日志、dmesg、mounts、by-name、GPT 头、misc 存到 `/data/local/tmp/hota_live_v17`（+ SD）→ 等 40 s（留 adb 窗口）→ 清 misc → `reboot` 回 Android。看门狗：日志 10 分钟不动就清 misc 重启，不会把手机卡死在 recovery。
- 一次跑完的脚本：`elev\research\run_v17.ps1`（等 Android → `fastboot flash cache cache_cmd4.img`（只含 `/cache/recovery/command`）→ `fastboot flash recovery recovery_B391_v17_adb.img` → 回 Android → `adb reboot recovery` → 等回 Android → pull `hota_prev_v17` / `hota_live_v17` / SD `hota_diag`）。
- 原厂 recovery 永远可以 `fastboot flash recovery recovery_B391_module.bin` 恢复；只碰过 recovery、cache、misc，没动过 bootloader/NV/GPT。

## 十六、12-22 晚：走 recovery 自带 dload 流程 + 把鉴权分支彻底读清楚

### 做法（21:09–21:35，手机最终仍完好停在 B391）
- `fastboot flash cache C:\h8img\cache_cmd_sd.img`（只含 `/cache/recovery/command` = `--user_sd_update`）→ 开机 → `adb reboot recovery`。recovery 的参数表匹配到 `user_sd_update` → `install_package("/dload/update_huawei_dload.zip")` → ramdisk 自带的 dload 引擎 `ubdload391` → 读外置 SD `/dload/UPDATE.APP`（558，md5 已核对）。
- 结果：23 秒后写 `/cache/recovery/last_hota` = `HOTA_ERR_STACK:02,02,02,02,10,`，停在失败页，长按电源键回 B391。手机 `/data`、Android 全部完好。

### 错误栈怎么读（ubdload391 反汇编，`C:\h8diag\a64d.py`）
- `push(stack,code)` @0x4544fc：code 经 `.data` 0x5ec3c8 的表（0x8d 对 int32）映射成 1~12 再压栈；`pop` @0x4544cc 只是 count-1；`main` 在引擎返回负值后用 `%.2d,` 打印。
- 这次栈 = 71→2 `UPDATE_BEGIN_L0`，73→2 `UPDATE_PROCESS_L1`，77→2 `SD_UPDATE_PROCESS_L2`，84→2 `SD_UPDATE_CHECK_L3`（每进一个模块压一次，检查循环 `sd_check_update_package` 0x402a5c），106→10 `SD_WRITE_FAIL_L4`（0x4094ec，某模块的处理函数返回非 0）。84 没被 pop 掉 = 失败发生在"检查阶段"，进度条都没开始走。

### ⚠️ 订正：recovery 的鉴权分支（`install_package`，之前读反了）
- 0x470fd4：**先无条件** `set_auth(0xe)` → `update.auth.prop.pass=false`（0x4758dc：参数 0 才写 "true"）。
- 0x470ff4：`strncmp(path,"/dload/update_huawei_dload.zip",31)==0` → `cbz` 跳 **0x471134** → 打印 "E:No need to auth for sdupdate or usbupdate!" → **直接进安装，属性保持 false**。所以 recovery 的 dload 流程永远过不了 ONLINE 包的鉴权（引擎 `package_type_write_func` → `getAuthResult()` @0x428800：属性 ≠"true" → 返回 14 → "package auth check fail!"）。这就是 21:10 失败的根因，**不是 GPT、不是 CRC**。
- 只有**非 dload 路径**（`--update_package=…/update.zip`）才会走 0x470ff8 `is_need_updateauth()`（@0x539020：经 `/dev/socket/oeminfo_nvm` 读 nvme id 0x138 `FBLOCK`，==0 → 返回 0）→ 返回 0 才到 0x471010 "E:No need to auth for data or public package!" → `set_auth(0)` = true。否则走 `is_public_pkg`（zip 里要有 `skipauth_pkg.tag` 条目）→ 没有就 L2（`get_update_auth_file_path`，要华为下发的鉴权文件）→ 必败。
- 推论：07:25 卡刷 558 失败 = 当时 `is_need_updateauth()` 返回非 0（FBLOCK≠0，或 recovery 里 `oeminfo_nvm_server` 没起来——`init.recovery.huawei.rc` 里是 `on fs → start oeminfo_nvm`）。哪一种无法事后证实（当时的 recovery 日志没留）。§十四"卡刷路径"那段的"无条件 false"说法以此为准：对 dload 路径无条件 false；对 `--update_package` 路径取决于 FBLOCK。
- UPDATE.APP 自身完整性：第一模块 MR5RSA（整包 SHA256/RSA 签名，`sec_md5_verify`）+ 第二模块 CRCMBN（每模块 32K 块 CRC）。改 PACKAGE_TYPE（ONLINE→OFFLINE）要同时伪造 RSA 签名，**不可能**，不要试。

### 结论
- 原厂 recovery 的两条路（dload zip、`--update_package` 原厂 zip）都卡在"鉴权属性"上；能不碰 recovery 的只剩 **xloader 三键强刷**（手机自带的强制升级，不读这个属性）。而 12-20/21 的"558 三键失败"当时 SD 卡里其实不是 558。21:5x 已把 md5 核对过的 558 放在外置 SD `dload/UPDATE.APP`，手机远程关机，让用户重新三键。
## 十七、12-23：刷成 EMUI 8.0（Android 8.0.0）—— 关键是换"离线强刷包"

### 决定性发现（19:45，手机端 strings 读包头）
| 包 | 来源 | PACKAGE_TYPE | CURVER | VERLIST |
|---|---|---|---|---|
| UPDATE_B391.app（2,881,682,636） | 华为 CDN full/update.zip | **ONLINE_UPDATE** | EMUI50 | EMUI50 |
| UPDATE_558.app（3,066,137,876，md5 2885bafb…） | 华为 CDN full/update.zip | **ONLINE_UPDATE** | EMUI80 | EMUI50, EMUI80 |
| dload_562_old.APP（3,069,173,432，md5 527efc83…，头 `HW7x27 2018.07.11`） | 用户 12-16 自行下载的 SD 卡强刷包 | **OFFLINE_UPDATE** | EMUI80 | EMUI50, EMUI80 |

- dload 引擎（ubdload391 字符串 1138–1146 行）：`package type online,need check` → `auth result is %d!` → `package auth check fail!`；**`package type offine,ignore`** → 不查授权。
- 所以 12-21/12-22/12-23 所有"558 失败"根因只有一个：ONLINE 包 + 原厂 recovery 无条件 `update.auth.prop.pass=false`。换 OFFLINE 包即可。
- 562 包 12-16 在 B171 上失败是因为 VERLIST 只有 EMUI50/EMUI80，B171 是 EMUI 4.1；现在手机是 B391（oeminfo `FRD-AL10C00EMUI50`）→ 在名单里。

### 三键的真相（12-23 07:35 证据）
- EMUI 5.0 上三键 = 原厂 recovery 的 `--user_sd_update`（USB `12D1:107E` manufacture 模式、设备管理器代码 10、无 adb），不是 EMUI 4.1 的 xloader dload（`12D1:1037` "FRD" 大容量存储）。和 §十六 的 BCB 路线完全同一条路。
- 三键进不去升级模式的坑：接着 USB 是充电模式，只按电源会直接开机。解法：`adb shell "nohup sh -c 'sleep 25; reboot -p' >/dev/null 2>&1 &"` → 25 秒内拔 USB → 关机 → 音量+ / 音量- /电源。

### 操作（19:53–19:57，全部是已验证安全的操作）
1. `mv dload/UPDATE.APP → dload_558_online.APP`，`mv dload_562_old.APP → dload/UPDATE.APP`（SD 卡内改名，瞬时）；两端 md5 核对（527efc83…）。
2. `run_sd.ps1`：`adb reboot bootloader` → `fastboot flash cache cache_cmd_sd.img`（`--user_sd_update`，5.5 s）→ `fastboot reboot` → 19:54:06 Android 起来 → `adb reboot recovery`（19:54:13）。
3. 19:57:26 adb 重新上线，`boot_completed=1`：
   - `ro.build.display.id = System 8.0.0.046(0EET)`，incremental `eng.jenkin.20180711.180648`，fingerprint `Huawei/generic_a15/generic_a15:8.0.0/OPR6.170623.010/jenkin07111806:user/test-keys`，`release 8.0.0`，`EmotionUI_8.0.0`，`sdk 26`，`ro.product.model` 为空，device hi3650，ORANGE，flash.locked 0。
   - 分区表 60 个（新增 dto dts odm vbmeta recovery_vbmeta recovery_vendor erecovery_* trustfirmware teeos sensorhub fw_hifi fw_lpm3 patch frp rrecord vrl …）→ GPT 迁移由升级程序自动完成，§十四 的"GPT 不兼容拒刷"担心不成立。
   - /data = dm-0 54G（已格式化），/system 1.8G（mmcblk0p52），/vendor 580M（p55）。
   - 129 个预装包（华为桌面/相机/电话/设置…），**没有**应用市场、HwOUC（无在线更新）。工程版标识（EET/test-keys），但功能正常。
   - 整个刷写（含首次开机）约 3 分钟。
4. 开机向导：走到最后一页"服务与体验改进"点"完成"（我用 `input tap` 点的）；`device_provisioned=1`、`user_setup_complete=1`。
5. adb 刷完直接可用（无需重新授权）。

### 装 App（20:00–20:40）
- 坑 1：**灭屏/锁屏时 `adb install` 报 `INSTALL_FAILED_ABORTED: User rejected permissions`**；加 `-g` 也报。解法：`settings put global stay_on_while_plugged_in 3` + `input keyevent 224` + `input keyevent 82`，再装。
- 坑 2：豆包（415 MB）安装时 EMUI 弹"来历不明的应用…继续安装"确认框，要人点（`input tap 783 1655`）。
- 结果：`com.moonshot.kimichat`（Kimi，21 s）、`com.deepseek.chat`（58 s）、`com.tencent.hunyuan.app.chat`（元宝，155 s）、`com.iflytek.spark`（星火，321 s）全部 Success；Kimi 启动到"欢迎使用 Kimi"协议页 ✅。豆包 `com.larus.nova` 16.1.0 安装中（见下）。
- 装完记得 `settings put global stay_on_while_plugged_in 0` 恢复熄屏。

### 产物
- 工具包新增 `honor8-frd-al10-toolkit\06-emui8-offline-sd\`：`pkgtype.py`（读包头）、`mkcache_cmd.sh`、`run_sd_update.ps1`、`verify_emui8.sh`、`install_apps.ps1`、README。
- 截图：`C:\h8diag\emui8_fifth.png`（EMUI 8 桌面）、`emui8_kimi.png`（Kimi 欢迎页）、`emui8_second.png`（向导末页）。
