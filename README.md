# 华为荣耀8（Honor 8 / FRD-AL10）刷机工具包 —— EMUI 4.1 一路刷到 EMUI 8.0 / Android 8.0

> 适用机型：**华为荣耀 8（Honor 8，2016 年，麒麟 950）国行 FRD-AL10 / FRD-AL00 / FRD-DL00**，原系统 EMUI 4.1（Android 6.0）。其他华为/荣耀老机型可参考思路，但脚本里的分区名、镜像和包不通用。

一套从零开始、**免拆机、不花钱**的老华为手机跨大版本刷机工具、脚本和分析笔记。
本文档记录的是在一台 **荣耀 8（FRD-AL10，EMUI 4.1 / Android 6.0，B171）** 上实测走通的完整过程：
解锁 bootloader → 写入引导控制块（BCB）→ 自制 recovery 拿日志 → 绕过升级程序的"在线授权检查" → 用 B391 官方包刷到 EMUI 5.0 →
再用**离线强刷包 + 原厂 recovery 的 SD 升级流程**刷到 **EMUI 8.0 / Android 8.0**，Kimi 等要求 Android 8 的 AI 应用全部装上。

> 说明：本项目只用于学习、研究和修复自己的设备。刷机有风险（变砖、丢数据、浪费时间），请先备份、量力而行；作者不承担任何后果。

---

## 一、先看结论

| 阶段 | 结果 |
|---|---|
| bootloader 解锁 | 免拆机：Dirty COW(CVE-2016-5195) 改 page cache 提权 → netd 域代理 → 加载 `voldswitch.ko` 切到 **vold 域 root** → 改 nvme 解锁记录 → `fastboot oem unlock <解锁码>` |
| 三键 dload 跨版本 | **走不通**：官方全量包 `VERLIST` 白名单只认 EMUI50/EMUI80，B171(4.1) 不在名单里 |
| fastboot 写 misc | **走不通**：`fastboot flash misc` 被白名单拒绝，只能刷 boot/recovery/system/userdata/cache/cust 等 |
| 写 BCB / 拿日志 | 自改 **B171 recovery 镜像**（改 `init.rc` + 注入 recovery 域 shell 服务）→ `fastboot flash recovery` |
| 在线授权 | 升级程序在 `PACKAGE_TYPE=ONLINE_UPDATE` 时检查系统属性 `update.auth.prop.pass=="true"`，手动包没有 → 改 **`getAuthResult()` 8 字节** 为 `mov w0,#0; ret` 绕过 |
| 4.1 → 5.0 | 在 recovery 域直接运行 update.zip 里的升级程序：`/tmp/ub 3 1 /sdcard/update.zip`，42 秒写完 2.88 GB，`script succeeded`，oeminfo 写入 `FRD-AL10C00EMUI50` → **Android 7.0 / EmotionUI_5.0** |
| 5.0 → 8.0（第一次，失败） | 华为 CDN 上 8.0.0.558 的 OTA 包是 `ONLINE_UPDATE`：三键、`--user_sd_update`、`--update_package=` 三条路全部被"在线授权"拦下（错误栈 `02,02,02,02,10` / `01,04,06,05,02`） |
| 5.0 → 8.0（成功） | 换成 **`OFFLINE_UPDATE` 的 SD 卡强刷包**：原厂 recovery 读 `/cache/recovery/command` = `--user_sd_update` → dload 引擎 `"package type offine,ignore"` 跳过授权 → 自动迁移分区表（49→60）→ **Android 8.0.0 / EmotionUI_8.0**，前后 3 分钟 |
| 应用 | 微信 8.0.81（官网最新版）、Kimi（需 Android 8）、DeepSeek、豆包、讯飞星火、腾讯元宝在 EMUI 8.0 上全部安装并启动；系统没带输入法，另装了搜狗输入法并用 `ime set` 设为默认 |

详细经验见 **[docs/荣耀8_FRD-AL10刷机经验.md](docs/荣耀8_FRD-AL10刷机经验.md)**，面向大众的踩坑总结见 **[docs/荣耀8刷机-头条文章.md](docs/荣耀8刷机-头条文章.md)**。

---

## 二、仓库结构

```
honor8-frd-al10-toolkit/
├── README.md                     ← 你正在看的总说明
├── LICENSE                       ← MIT
├── .gitignore
├── docs/
│   ├── 荣耀8_FRD-AL10刷机经验.md  ← 完整技术日志（17 节，从 12-19 的失败到 12-23 刷成 EMUI 8）
│   └── 荣耀8刷机-头条文章.md      ← 面向大众的踩坑总结长文（含配图）
├── 01-unlock/                    ← 解锁链路：Dirty COW + netd 代理 + vold 域 switch + nvme 改写
│   ├── README.md
│   ├── src/      dirtycow.c netkmod.c netrecon.c recon.c
│   ├── py/       nrload.py nrnetd.py nrshell.py netlisten.py svc_table.py deploy_netkmod.ps1 …
│   ├── sh/       probe_blk.sh probe_part.sh probe_svc*.sh
│   ├── kmod/     voldswitch.c Makefile build_kmod.sh deploy_kmod.ps1 wsl_build.sh
│   └── nvme/     nvme_unlock.py UNLOCK_CODE.txt(模板)
├── 02-recovery/                  ← 自制 recovery 镜像（mkrec*.py 七代演进）+ BCB
│   ├── README.md
│   ├── mkrec.py … mkrec7.py      ← 最终版：mkrec7.py（等 SD → 跑升级程序 → 抄日志 → 重启）
│   ├── bootimg_extract2.py       ← 拆 boot/recovery 镜像
│   └── bcb_hota_sd_update_zip.bin
├── 03-updater/                   ← 升级程序分析 & 授权补丁
│   ├── README.md
│   ├── patch_ub.py               ← B391 update-binary：getAuthResult 8 字节补丁
│   ├── patch_ub558.py            ← 558 update-binary：同思路（偏移 0x73284）
│   └── analysis/                 ← 反汇编工具 & 分析产物（disasm64/diself/elf_*/asms…）
├── 04-firmware/                  ← 找包、远程查看、下载
│   ├── README.md
│   ├── fw_catalog.py             ← 解码社区固件目录（professorjtj firmwards.hash）
│   ├── fw_listings.py            ← 列出 B377/B387/B391/558 的 CDN filelist.xml（md5/大小）
│   ├── fw_peek.py / fw_zippeek.py / zippull.py   ← HTTP Range 远程看 zip 内部、单文件拉取
│   ├── fw_dl_zip.py / fw_dl_b391.py / fw_dl_558.py  ← 16 线程分块下载
│   └── fw_*.ps1 / fw_http_serve.py                   ← 推送/校验/本地 HTTP 辅助
├── 05-apps/                      ← 应用安装包获取
│   ├── README.md
│   ├── probe3.py                 ← 用手机 UA 从应用宝页面抠出 APK 直链
│   └── probe_apps.py / probe2.py / apk_min.py
├── 06-emui8-offline-sd/          ← EMUI 5.0 → 8.0 成功路线：离线强刷包 + 原厂 recovery SD 升级
│   ├── README.md                 ← ONLINE / OFFLINE 两种包的区别、三键真相、错误栈解读
│   ├── pkgtype.py                ← 读 UPDATE.APP 包头：PACKAGE_TYPE / CURVER / VERLIST
│   ├── mkcache_cmd.sh            ← 生成带 /cache/recovery/command 的 cache 镜像（WSL）
│   ├── run_sd_update.ps1         ← 一条命令：刷 cache → 进 recovery → 等 EMUI 8
│   ├── verify_emui8.sh           ← 刷完核对
│   └── install_apps.ps1          ← 批量装 APK（EMUI 8 灭屏安装被拒的坑）
└── research/                     ← 杂项逆向小工具（bin/flat/init/rec 分析等近 50 个脚本）
```

> 所有脚本里的路径（`<WORKDIR>`、`<PLATFORM_TOOLS>`、`%USERPROFILE%` 等）是对原作者机器的占位符，请按自己的环境改。
> 仓库中**不包含**大文件（升级包、原始镜像、APK、解包目录），只保留脚本、文档和小型二进制（BCB）。升级包按下面“来源”一节自行下载。

---

## 三、刷机路线总览（按顺序）

### 第 1 步：解锁 bootloader（01-unlock）

1. `dirtycow.c`（CVE-2016-5195）改 page cache 覆写 `/system/bin/ip` / `iptables`，等网络状态变化让 netd 执行；
2. `netkmod` 作为 netd 域（uid 0，有 CAP_SYS_MODULE）的常驻代理，经 adb 端口转发收指令；
3. `voldswitch.ko` 把进程 SELinux 域切到 `u:r:vold:s0`（vold 能读写块设备）；
4. `nvme_unlock.py` 改 nvme 里 `USRKEY`/`WVLOCK` 的 7 份冗余副本（PotatoNV 原理）；
5. `fastboot oem unlock <解锁码>` → 手机确认 → **清空数据** → unlocked。

注意：Dirty COW 改的是 page cache，**重启即失效**；每次重启后要重来一遍（但解锁记录在 nvme 里，持久生效）。

### 第 2 步：自制 recovery（02-recovery）

- 拆原厂 B171 recovery（`ANDROID!` 头 + gzip 内核 + gzip cpio ramdisk）→ 解包 ramdisk；
- 在 `init.rc` 里加一个 recovery 域 shell 服务（**关键**：`seclabel u:r:recovery:s0`，init 域没有 vfat 读权限）：
  ```conf
  service diagsh /system/bin/sh /diag.sh
      user root
      group root
      oneshot
      disabled
      seclabel u:r:recovery:s0
  ```
  并在 `on boot` 之前 `start diagsh`；
- 放入 `/diag.sh`：等内存卡挂载 → 拷 `/cache/recovery/*`、`/splash2/kmsg_log` 到 SD 卡 `diag/` → 写入 4096 字节 BCB 到 misc → `reboot`；
- 用 `mkrec7.py` 重打包为 boot image（≤64 MB），`fastboot flash recovery` 刷入。

### 第 3 步：绕过在线授权（03-updater）

`update.zip` 里的 `META-INF/com/google/android/update-binary` 是升级程序（ARM64 ELF）：

- `PACKAGE_TYPE=ONLINE_UPDATE` → 调 `getAuthResult()` 读属性 `update.auth.prop.pass`，必须为 `"true"`（华为服务器 HOTA 下发的授权）；否则 `package auth check fail!`；
- 把 `getAuthResult()` 开头改成 `mov w0, #0; ret`（机器码 `00 00 80 52 C0 03 5F D6`）即可绕过；
  - B391：函数 @ 0x44e680（文件偏移 0x4e680）；558：函数 @ 0x473284（文件偏移 0x73284）；
- **保留升级程序对 UPDATE.APP 的 SHA256RSA/CRC 校验**（包本身没改，安全性还在）；
- 直接运行升级程序（不走 recovery 的 HOTA 包装），所以不需要 update.zip 整包签名校验。

### 第 4 步：在 recovery 域运行升级程序（02-recovery/mkrec7.py）

`/diag.sh` 里：

```sh
cp /sdcard/ub /tmp/ub          # vfat 上的文件不能直接 exec，拷到 tmpfs
chmod 755 /tmp/ub
/tmp/ub 3 1 /sdcard/update.zip > /sdcard/ub_out.txt 2>&1   # argv: api=3, 输出 fd=1, 包路径
sync
```

- `3` = update api 版本，`1` = 把“管道”指到 stdout（我们重定向到 SD 卡文件，因此能拿到完整日志——这是定位“在线授权失败”的关键一步）；
- 跑完（B391 实测 **42 秒**写 2.88 GB）后，脚本 `reboot`。

### 第 5 步：启动

升级完成后会因 misc 里还留着 `boot-recovery` 又进恢复菜单——选 **“重启设备”** 清掉 BCB 即进入新系统。
首次进系统：**设置 → 关于手机 → 连点版本号 7 次 → 开发者选项 → 打开 USB 调试 → 弹窗点“始终允许”**（升级会清数据，USB 调试开关也被清）。

### 第 6 步：EMUI 5.0 → EMUI 8.0（06-emui8-offline-sd）

这一步和前面完全不同，**不需要改 recovery、不需要改升级程序**，关键只有一个：**用对包**。

1. 用 `pkgtype.py` 确认外置 SD 卡 `dload/UPDATE.APP` 的包头是 `PACKAGE_TYPE=OFFLINE_UPDATE`，且 `VERLIST` 里有 `FRD-AL10C00EMUI50`（当前系统版本）。
   华为 CDN `full/update.zip` 里的 UPDATE.APP（B391、8.0.0.558 都是）是 `ONLINE_UPDATE`，走强刷通道必败；
2. `bash mkcache_cmd.sh --user_sd_update cache_cmd_sd.img`（WSL）做一个只含 `/cache/recovery/command` 的 cache 镜像；
3. `.\run_sd_update.ps1`：`fastboot flash cache` → 回 Android → `adb reboot recovery` → 原厂 recovery 自己跑 SD 升级 → 约 3 分钟后进 EMUI 8；
4. `verify_emui8.sh` 核对，`install_apps.ps1` 装 App。

原理和踩坑详见 [06-emui8-offline-sd/README.md](06-emui8-offline-sd/README.md)。

---

## 四、升级包在哪里找到的（固件来源）

核心是两步：**社区固件目录确定 CDN 目录哈希 → 华为更新 CDN 直接下**。

1. **社区固件索引**：`professorjtj` 的固件目录 <https://professorjtj.github.io/firmwards.hash>（`fw_catalog.py` 解码它，可按机型/版本查到对应的目录哈希）；
2. **华为更新 CDN**，目录规则：
   ```
   https://update.dbankcdn.com/download/data/pub_13/HWHOTA_hotaMigrate_900_9/<哈希前2位>/v3/<哈希>/
   ```
   其下 `full/filelist.xml` 列出 `update.zip`、`UPDATE.APP`、`VERSION.mbn` 等文件的大小与 md5（`fw_listings.py` 可以一次列出各版本）；
3. 本项目实际用到的目录哈希：
   - **B391（EMUI 5.0）**：`ef295f25397742bf9c5af30072773860` → `.../c1/v3/ef295f25397742bf9c5af30072773860/full/update.zip`
     - 1,385,697,571 字节，md5 `FCCE7B9B4C1D418A20F1ABEF1BDF183F`（**最终用上**）
   - **8.0.0.558（EMUI 8.0）**：`7411a93c48a748cfae0d2af50cf36a32` → `.../46/v3/7411a93c48a748cfae0d2af50cf36a32/full/update.zip`
     - 1,492,889,104 字节，md5 `F2836BA88BBFA1DF389561C7BB2C1019`（⚠ 包头是 `ONLINE_UPDATE`：三键 / SD 强刷 / `--update_package=` 全部被在线授权拦下，最后没有用上）
   - 另外 `fw_listings.py` 里还记有 B387（`5fd022293c6b452683d5af0b2805a4a9`，`fe/v3/...`）、B377（`3cbe4a9bad0b4688ab88c74b3d6ae88a`，`7b/v3/...`）的目录。
4. 下载技巧：
   - CDN 需要 UA 伪装 `hifw/1.0`（否则 400）；`fw_dl_zip.py` 用 16 线程 Range 分块，约 4.4 MB/s；
   - 不用下整包就能看：`fw_zippeek.py` / `zippull.py`（HTTP Range 读 zip 中央目录、抠单文件）——先用它拿到 `update-binary` 和 `updater-script` 再决定下不下。

> 注意 1：华为 CDN 上 B391 这个 `update.zip` 的 `ro.build.display.id` 是 `NRD90M test-keys`（generic_a15 内部测试版），不是零售串号，但功能正常。
> 注意 2：**CDN 上的 OTA 包和"SD 卡强刷包"是两种东西**。CDN 的 `full/update.zip` 是给 HOTA 用的 `ONLINE_UPDATE`，要服务器下发的授权；
> 网上流传的"三键强刷包 / dload 包"（本项目用的那个 3,069,173,432 字节、包头 `HW7x27 2018.07.11`）是 `OFFLINE_UPDATE`，
> 升级程序对它打日志 `package type offine,ignore`。拿到任何 UPDATE.APP 先用 `06-emui8-offline-sd/pkgtype.py` 看一眼再动手。

---

## 五、应用安装包在哪里找到的

| 应用 | 来源 |
|---|---|
| 豆包 `com.larus.nova` | 用户自己已下载的 APK 文件 |
| DeepSeek `com.deepseek.chat` | 官网下载页 `https://www.deepseek.com/download/` → 直链 `https://download.deepseek.com/apk/deepseek.apk`（21.5 MB，2.10.4） |
| 讯飞星火 `com.iflytek.spark` | 腾讯应用宝：`https://sj.qq.com/search?q=讯飞星火` → 用**手机 UA** 打开 `https://a.app.qq.com/o/simple.jsp?pkgname=com.iflytek.spark`，页面里带 CDN 直链（6.0.1） |
| 腾讯元宝 `com.tencent.hunyuan.app.chat` | 同上（2.97.0） |
| Kimi `com.moonshot.kimichat` | 官方下载页 `https://www.kimi.com/zh-hans/products/download` → `https://appsupport.moonshot.cn/api/app/pkg/latest/android/download`（3.2.3）；应用宝同版本。**需要 Android 8.0（SDK 26）**，Android 7.0 装不上 —— 这就是继续刷 EMUI 8.0 的原因，刷完 3.2.3 正常安装启动 |

小技巧：应用宝详情页对电脑 UA 只给“下载客户端”，换手机 UA 才输出 APK 直链（`probe3.py` 里就是这么做的）。
EMUI 8.0 上 `adb install` 的坑：手机灭屏/锁屏时报 `INSTALL_FAILED_ABORTED: User rejected permissions`，先点亮解锁再装；`-g` 参数同样会触发这个错（`06-emui8-offline-sd/install_apps.ps1` 已处理）。

---

## 六、关键发现速查（给想深入研究的人）

- bootloader（B171）fastboot 白名单：`boot, recovery, system, userdata, cache, cust, slock, rescue_recovery, device_validation`；**misc 不在内**。
- bootloader 读 BCB（misc）分类：`--wipe_data_factory_menu`→RESETFACTORY(0x4a)；`UPDATE:SD`→SDUPDATE(0x48)；`UPDATE:USB/RESCUE`→0x49；`update_package`→HOTAUPDATE(0x4b)；`UPDATE:USERSD`→0x4c；`UPDATE:DATAIMG`→0x54。
- 解锁状态下 bootloader 的 `hisi_secboot_download_verification` 会跳过签名校验并**剥掉 0x1000 的 secboot 头**（`image_ptr += 0x1000; size -= 0x1000`）。
- B171 recovery 的 `res/keys` 公钥与 B391 update.zip 的 `META-INF/CERT.RSA` 模数一致（整包签名能过）。
- B391 升级程序：`update_huawei_pkg_from_ota_zip()` 里 `set_update_type(2)`（OTA 模式）会跳过 VERLIST/EMUI 版本检查；dload 模式（非 OTA）会做 VERLIST 白名单校验。
- 自定义 recovery 脚本要能读 SD/写块设备：必须 `seclabel u:r:recovery:s0`；recovery 已挂载 vfat 时脚本再 `mount -t vfat` 会被 `mounton` 拒绝。
- 失败日志来源：`/cache/recovery/last_hota`（HOTA_ERR_STACK）、`/cache/recovery/last_erecovery_entry`、`/splash2/kmsg_log`（内核日志，含 SELinux 拒绝）。
- 结论：对 ONLINE_UPDATE 包，**不需要**改包/改签名，只需绕过“在线授权”这一个环境检查，包自带签名校验照常生效。
- **EMUI 5→8 阶段（06）**：
  - UPDATE.APP 包头 `PACKAGE_TYPE` 分 `ONLINE_UPDATE`（CDN OTA 包）/ `OFFLINE_UPDATE`（SD 卡强刷包）；dload 引擎对前者 `package auth check fail!`，对后者 `package type offine,ignore`。
  - 原厂 recovery 的 `install_package` 一进来就无条件 `update.auth.prop.pass=false`，SD/USB 包分支打完日志 "E:No need to auth for sdupdate or usbupdate!" 就直接安装 —— 所以手动强刷 ONLINE 包永远过不了鉴权。
  - EMUI 4.1 三键进的是 xloader dload（USB `12D1:1037` 大容量存储）；EMUI 5.0 三键进的是原厂 recovery 的 `--user_sd_update`（USB `12D1:107E` manufacture 模式，无 adb），和写 `/cache/recovery/command` 是同一条路。
  - `HOTA_ERR_STACK` 每进一层压一个码、成功弹掉，留下来的就是失败层：`02,02,02,02,10` = dload 引擎检查阶段（L3 `SD_UPDATE_CHECK`）失败，屏幕无进度条。
  - 解锁后 `fastboot flash cache` 可用（cache 在白名单里），把 `/cache/recovery/command` 做成 ext4 镜像刷进去 = 不碰 recovery 分区也能给原厂 recovery 下命令。
  - 跨大版本（EMUI 5→8）由升级程序自己重排分区表（49→60 个分区，userdata 起始 LBA 改变），之前担心的“GPT 不兼容导致拒刷”并不存在。

---

## 七、环境依赖

- Windows 10/11 + PowerShell（带 `adb`/`fastboot`，改脚本里的 `<PLATFORM_TOOLS>`）
- Python 3（本仓库脚本用到 `capstone`：`pip install capstone`；部分脚本仅标准库）
- 手机端：荣耀 8 FRD-AL10（B171 → B391 → EMUI 8.0）实测；其他 EMUI 4.1/5.0 的麒麟 950 机型思路可参考但需自行核对地址/偏移
- 解锁用的内核模块编译需要 Linux/WSL + 对应内核源码（`01-unlock/kmod/README` 思路说明）；做 cache 镜像需要 WSL 里的 `e2fsprogs`（mkfs.ext4 / debugfs）
- 一张 ≥ 8 GB 的外置 microSD 卡（放 3 GB 的 `dload/UPDATE.APP`）

---

## 八、致谢

- **PotatoNV**（professorjtj）—— nvme 解锁记录原理与固件索引
- **Phil Oester / Dirty COW PoC（CVE-2016-5195）** —— 提权基础
- **Capstone** —— 反汇编
- 以及所有把老华为机型资料整理到网上的爱好者

## License

MIT（见 [LICENSE](LICENSE)）
