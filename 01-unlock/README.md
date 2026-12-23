# 01-unlock —— 免拆机解锁 bootloader

目标设备：Honor 8 FRD-AL10（EMUI 4.1 / B171，Kirin 950，arm64，内核 3.10.90），adb 可用但 shell 无 root。

## 链路

```
dirtycow (改 /system/bin/ip 的 page cache)
   └─ 等网络切换 → netd(uid 0, netd 域, CAP_SYS_MODULE) 执行我们的 payload
        └─ netkmod 常驻代理（127.0.0.1:23948/23949，adb forward）
             ├─ nrshell/nrnetd：以 netd 域 root 执行命令
             └─ nrload：加载 voldswitch.ko 并切到 u:r:vold:s0
                  └─ vold 域 root：读写 /dev/block/.../nvme
                       └─ nvme_unlock.py 生成改写后的 nvme（WVLOCK=解锁码，USRKEY=SHA256）
                            └─ dd 回 nvme → fastboot oem unlock <解锁码> → 屏幕确认
```

## 文件说明

| 文件 | 用途 |
|---|---|
| `src/dirtycow.c` | CVE-2016-5195 多页 page-cache 覆写器（基于公开 PoC 扩展） |
| `src/netkmod.c` | 无 libc 的 ARM64 payload：netd 常驻代理（收 .ko + 脚本） |
| `src/netrecon.c` / `src/recon.c` | 侦察 payload（只读信息收集，用于摸清 SELinux/服务） |
| `py/nrload.py` | 经代理加载 `voldswitch.ko` 并以 vold 域跑脚本 |
| `py/nrnetd.py` | 以 netd 域执行命令 |
| `py/nrshell.py` / `py/netlisten.py` / `py/svc_table.py` | 代理通信小工具 |
| `py/deploy_netkmod.ps1` / `deploy_kmod.ps1` / `wait_diag.ps1` / `poll-netrecon.ps1` | Windows 侧部署辅助 |
| `sh/probe_*.sh` | 探测块设备/分区/服务 |
| `kmod/voldswitch.c` + `Makefile` | LKM：`prepare_creds`/`commit_creds` 切换 SELinux SID 到 vold |
| `kmod/build_kmod.sh` / `wsl_build.sh` | 在 WSL 里用对应内核源码编译 ko |
| `nvme/nvme_unlock.py` | 按 PotatoNV 原理改 nvme 里 WVLOCK/USRKEY 的 7 份副本 |
| `nvme/UNLOCK_CODE.txt` | 模板（已脱敏） |

## 使用顺序（概要）

1. 编译 `dirtycow`（arm64，静态/NDK），推到 `/data/local/tmp/dc`；
2. `dc /system/bin/ip 0 netkmod`（需要先触发一次网络变化，例如开关飞行模式）；
3. `adb forward tcp:23948 tcp:23948`，用 `nrload.py` 加载 `voldswitch.ko`；
4. 先备份 nvme：`dd if=/dev/block/platform/hi_mci.0/by-name/nvme of=/data/local/tmp/nvme_orig.bin`；
5. `python nvme_unlock.py nvme_orig.bin nvme_new.bin --code <16位解锁码>`；
6. 把 6 MB 的 nvme 镜像 dd 回分区，重启进 fastboot，`fastboot oem unlock <解锁码>`，在手机上用音量键选确认、电源键确认；
7. 解锁会清空数据。之后用 `fastboot oem get-bootinfo` 确认 unlocked。

> 注意：Dirty COW 只改 page cache，重启即失效；nvme 改写和解锁状态是持久的。
> 不同机型/固件的内核符号偏移、nvme 记录布局可能不同，请先对照 `research/` 里的分析脚本核对。
