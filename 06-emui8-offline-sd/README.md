# 06 · EMUI 5.0 → EMUI 8.0：离线强刷包 + 原厂 recovery 的 SD 卡升级流程

> 本机实测（2026-12-23）：B391 / EMUI 5.0 / Android 7.0 → **EMUI 8.0 / Android 8.0（SDK 26）**，
> 19:54 下指令，19:57 进新系统，全程没有碰 recovery / bootloader 分区。
> 刷完后 Kimi（要求 Android 8）成功安装启动。

## 一、结果

| 项目 | 刷前 | 刷后 |
|---|---|---|
| 系统 | Android 7.0 / EmotionUI_5.0 | **Android 8.0.0 / EmotionUI_8.0** |
| display.id | `NRD90M test-keys` | `System 8.0.0.046(0EET)`（2018-07-11 构建，`user/test-keys`） |
| 分区表 | 49 个分区 | 60 个分区（新增 dto dts odm vbmeta recovery_vbmeta trustfirmware teeos sensorhub …，升级程序自动迁移） |
| /data | f2fs | 重新格式化（dm-0 加密），49 GB 可用 |
| 应用 | Kimi 装不上（minSdk 26） | 微信 8.0.81 / Kimi / DeepSeek / 元宝 / 讯飞星火 / 豆包 全部可装可启动；系统不带输入法，需另装（见第五节第 6 步） |

## 二、为什么前面全失败、这次成了：包分两种

华为 `UPDATE.APP` 包头里有一个字段 `PACKAGE_TYPE`，用 `pkgtype.py` 一眼就能看出来：

```
python pkgtype.py UPDATE.APP
PACKAGE_TYPE: OFFLINE_UPDATE   ← 离线强刷包（SD 卡 dload 包）
PACKAGE_TYPE: ONLINE_UPDATE    ← 在线 OTA 包（华为 CDN full/update.zip 里那种）
```

升级程序（recovery ramdisk 自带的 dload 引擎，`ubdload391`）对这两种包的处理完全不同，字符串和反汇编都对得上：

| | ONLINE_UPDATE（558 / B391 的 OTA 包） | OFFLINE_UPDATE（562 的 SD 卡包） |
|---|---|---|
| 引擎日志 | `package type online,need check` → `auth result is 14!` → **`package auth check fail!`** | **`package type offine,ignore`**（原文拼写如此） |
| 要不要"在线授权" | 要：读系统属性 `update.auth.prop.pass`，必须是 `true` | 不要 |
| 原厂 recovery 走 SD 强刷时这个属性 | **无条件先设成 false**（`install_package` 一进来就 `set_auth(0xe)`，SD/USB 包分支不会再改回来） | 无关 |
| 结果 | 必败：屏幕"升级失败"、无进度条，`/cache/recovery/last_hota` = `HOTA_ERR_STACK:02,02,02,02,10,` | 通过，继续往下走版本检查 → 迁移分区表 → 写入 |

一句话：**手动放进 dload 目录的 ONLINE 包，在原厂 recovery 里永远过不了鉴权；只有 OFFLINE 包才能走三键 / SD 强刷。** 这跟按什么键、USB 插没插、卡放哪个目录都没关系。

> 不要想着把 ONLINE 改成 OFFLINE：包的第一个模块 `MR5RSA` 是整包 SHA256/RSA 签名，第二个模块 `CRCMBN` 是逐模块 CRC，改一个字节全盘皆输。

## 三、第二个发现：EMUI 5 上的"三键"进的是 recovery，不是 xloader

- EMUI 4.1（B171）三键（音量+ / 音量- / 电源）进的是 **xloader 的 dload 模式**：电脑上出现 `VID_12D1&PID_1037` 的 "FRD" 大容量存储， pink 色进度条。
- EMUI 5.0（B391）三键进的是 **原厂 recovery 的 SD 升级流程**（`--user_sd_update`）：电脑上是 `VID_12D1&PID_107E`（recovery 的 `manufacture` USB 模式，带一个打不开的大容量存储，设备管理器显示代码 10），没有 adb、没有 fastboot。
- 所以在 EMUI 5 上，三键和 `--user_sd_update` 命令是**同一条路**，鉴权规则一样；三键不再"绕过"任何东西。

三键操作本身的坑：手机接着 USB 时是充电模式，只按电源键会直接开机进系统，根本进不了升级模式。可靠做法是让手机自己关机再按键：

```
adb shell "nohup sh -c 'sleep 25; reboot -p' >/dev/null 2>&1 &"   # 25 秒后自动关机
→ 25 秒内拔掉 USB → 手机关机 → 等 5 秒 → 同时按住 音量+ / 音量- /电源 直到出现粉色画面
```

## 四、错误栈怎么读（`/cache/recovery/last_hota` 里的 `HOTA_ERR_STACK`）

本机两种失败现场（原厂 recovery 日志，失败后文件写在 `/cache/recovery/last_hota`）：

| 栈 | 走的路 | 含义 |
|---|---|---|
| `01,04,06,05,02` | `--update_package=/sdcard/…/update.zip`（HOTA 卡刷） | 卡在 `is_need_updateauth()`：recovery 读 nvme `FBLOCK` 失败或非 0，没有把授权属性设成 true，随后 L2 鉴权失败 |
| `02,02,02,02,10` | `--user_sd_update` / 三键（dload 引擎） | 71 `UPDATE_BEGIN_L0` → 73 `UPDATE_PROCESS_L1` → 77 `SD_UPDATE_PROCESS_L2` → 84 `SD_UPDATE_CHECK_L3`（**检查阶段**，进度条还没动）→ 106 `SD_WRITE_FAIL_L4` = 某个检查函数返回非 0；对 ONLINE 包就是上面的 `package auth check fail!` |

规则：每进一层压一个码，成功就弹掉；栈里**留下来的**就是失败的那一层。看到 `…,02,10` 结尾、屏幕没进度条，先查包是不是 ONLINE。

## 五、做法（从 EMUI 5.0 刷到 EMUI 8.0）

### 第 1 步：确认包是 OFFLINE、版本列表允许升级

```
python pkgtype.py UPDATE.APP
CURVER      : FRD-AL10C00EMUI80      ← 包自己是 EMUI 8
VERLIST     : FRD-AL10C00EMUI50, FRD-AL10C00EMUI80   ← 允许从 EMUI 5.0 升过来 ✔
PACKAGE_TYPE: OFFLINE_UPDATE         ← 必须是这个
```

手机当前是 EMUI 5.0（oeminfo 里 `FRD-AL10C00EMUI50`）在 VERLIST 里，才会放行；EMUI 4.1 不在列表里，这就是 12-16 在 B171 上三键失败的原因。

### 第 2 步：把包放到外置 SD 卡的 dload 目录

- 路径：外置 SD 卡根目录 `dload/UPDATE.APP`（recovery 里挂载为 `/sdcard`，Android 里是 `/storage/sdcard1`），目录里只留这一个文件。
- 先在电脑上算 md5，推到卡上后在手机上 `md5sum` 再对一遍。

```
adb push UPDATE.APP /data/local/tmp/UPDATE.APP            # 先推到 ext4，稳定 6 MB/s
adb shell "cp /data/local/tmp/UPDATE.APP /storage/sdcard1/dload/UPDATE.APP && md5sum /storage/sdcard1/dload/UPDATE.APP"
```

### 第 3 步：做 cache 镜像（WSL，root）

```
bash mkcache_cmd.sh --user_sd_update /mnt/c/h8img/cache_cmd_sd.img
```

得到一个 128 MB ext4 镜像，里面只有 `/cache/recovery/command`（一行 `--user_sd_update`），属主 1000:1000，权限 0771/0660，并带 `u:object_r:cache_file:s0` 的 SELinux 标签（recovery 是 enforcing，没标签读不到）。

### 第 4 步：一条命令跑完

```
.\run_sd_update.ps1 -Adb <adb.exe> -Fastboot <fastboot.exe> -Img cache_cmd_sd.img
```

脚本做的事：`adb reboot bootloader` → `fastboot flash cache` → 回 Android → `adb reboot recovery` → 原厂 recovery 读到命令开始刷 → 等它自己重启回 Android → 打印新版本。本机日志：

```
19:53:36 flash cache:  OKAY (5.5s)
19:54:13 adb reboot recovery sent
19:57:26 boot_completed=1
AFTER: System 8.0.0.046(0EET) / 8.0.0 / EmotionUI_8.0.0 / ORANGE
```

也可以不用脚本：关机三键（见第三节），效果一样。

### 第 5 步：核对 + 装应用

```
adb push verify_emui8.sh /data/local/tmp/ && adb shell sh /data/local/tmp/verify_emui8.sh
.\install_apps.ps1 -Adb <adb.exe> -ApkDir <放 APK 的目录>
```

装完的微信 8.0.81（官网 `weixin.qq.com` 最新版，minSdk 24）、Kimi 等都能正常启动。

### 第 6 步：补装输入法（这个包没带）

这个工程包**没有任何输入法**（`ime list -s` 只有华为的安全键盘 `com.huawei.secime`），点输入框不出键盘。装一个第三方输入法并设为默认即可：

```
adb install -r sogou_ime_xxx.apk          # 任意国产输入法 APK；EMUI 会弹两次"继续安装"
adb shell ime list -a -s                  # 找到输入法 id，例如 com.sohu.inputmethod.sogou/.SogouIME
adb shell ime enable com.sohu.inputmethod.sogou/.SogouIME
adb shell ime set com.sohu.inputmethod.sogou/.SogouIME
adb shell settings get secure default_input_method   # 核对
```

注意：搜狗输入法装好后要先打开它一次，走完"同意协议 → 选键盘 → 开启"三步向导，键盘才会真正弹出来；之后在 `设置 → 高级设置 → 语言和输入法` 里可以换。

## 六、风险与注意

1. **跨大版本会重排分区表**（49 → 60 个分区），由升级程序自己完成，这就是官方 SD 升级的方式；但**中途断电/拔线是真正的砖机风险**。电量 100%、USB 一直插着、别碰手机。
2. 检查阶段失败（包不对、版本不在列表、ONLINE 包）是安全的：什么都没写，长按电源回原系统。
3. 数据全部清空（含内部存储），外置 SD 卡不动。
4. 刷上的这个包是工程版标识（`EET`、`test-keys`），桌面很干净：没有应用市场、没有系统更新，但华为桌面/相机/电话/设置完整，adb 刷机后直接可用，不影响装第三方 App。
5. 刷完后 adb 能直接连（不用重新授权），但**灭屏时 `adb install` 会报 `User rejected permissions`**——先点亮解锁再装，`install_apps.ps1` 已处理。

## 七、没有走通、不要再试的（ONLINE 包）

| 试过的 | 结果 |
|---|---|
| 558 OTA zip + `--update_package=`（原厂 recovery） | `01,04,06,05,02`，鉴权失败 |
| 558 UPDATE.APP 放 dload + 三键 / `--user_sd_update` | `02,02,02,02,10`，鉴权失败（没有进度条） |
| 在 zip 里放 `skipauth_pkg.tag` 目录 / 用 `/./` 之类的路径 | 原理上就无关：`is_public_pkg()` 看的是 zip **内部**有没有这个条目，而 dload 路径根本不走这一步 |
| 把 B391 那套"自制 recovery + 改 update-binary"照搬到 558 | 没有继续：给 B391 做的几版自制 recovery（v16–v22）只用来抓日志，没有用它直接跑 558 的升级程序；找到离线包路线后就不需要了 |

## 八、文件

| 文件 | 用途 |
|---|---|
| `pkgtype.py` | 读 UPDATE.APP 包头：PACKAGE_TYPE / CURVER / VERLIST，判断能不能强刷 |
| `mkcache_cmd.sh` | 生成带 `/cache/recovery/command` 的 ext4 cache 镜像（WSL） |
| `run_sd_update.ps1` | 一条命令：刷 cache → 重启进 recovery → 等 EMUI 8 起来 |
| `verify_emui8.sh` | 刷完后核对版本 / 分区 / 存储 |
| `install_apps.ps1` | 批量 adb 装 APK（处理 EMUI 8 灭屏安装被拒的坑） |
