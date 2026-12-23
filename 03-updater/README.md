# 03-updater —— 升级程序分析与“在线授权”绕过

## 背景

B391 的 `update.zip` 升级在 recovery 的 HOTA 流程里报 `HOTA_ERR_STACK:01,04,06,05,02`。
把 `update.zip` 里的 `META-INF/com/google/android/update-binary` 拿出来，在 recovery 域直接运行并重定向输出，看到真正的失败：

```
package_type_write_func: package type online,need check
AuthErrCode getAuthResult(): update auth result failed[14]
package_type_write_func: package auth check fail!
```

`getAuthResult()` 读系统属性 `update.auth.prop.pass`，必须等于 `"true"`。这是华为服务器 HOTA 下发的一次性“更新授权”，手动下载的包没有 → 检查不过。

## 补丁

AArch64 上把 `getAuthResult()` 开头 8 字节改成：

```
59 00 00 80 52   mov w0, #0     （实际小端字节：00 00 80 52）
c0 03 5f d6      ret
```

| 包 | getAuthResult 地址 | 文件偏移 |
|---|---|---|
| B391 update-binary（1,578,704 B） | 0x44e680 | 0x4e680 |
| 558 update-binary（2,938,304 B） | 0x473284 | 0x73284 |

脚本：`patch_ub.py`（B391，已实测刷成功）、`patch_ub558.py`（558，**只做了补丁、没有实机验证** —— 后来 5.0→8.0 改走了 `06-emui8-offline-sd` 的离线包路线，不需要改升级程序）。

## 运行方式

```
/tmp/ub 3 1 /sdcard/update.zip     # argv1=api=3, argv2=输出fd(1=stdout), argv3=update.zip 路径
```

- 因为直接运行升级程序（不走 recovery 的 HOTA 包装），不需要 update.zip 的整包签名校验；
- 升级程序仍会对 `UPDATE.APP` 内的每个模块做 SHA256RSA/CRC 校验 → 包没被改，安全校验还在；
- 实测 B391：42 秒写完 2.88 GB（EFI/GPT、XLOADER、FASTBOOT、TEEOS、BOOT、RECOVERY、SYSTEM、VENDOR、PRODUCT、MODEM…），最后把 `FRD-AL10C00EMUI50` 写入 oeminfo，`script succeeded`。

## analysis/ 目录

反汇编工具（`disasm64.py`、`diself.py`、`elf_*`）与针对 bootloader / recovery / update-binary 的分析产物（`asm/*.asm`），以及 `UPDATE.APP` 包头解析（`pkghead.py`、`pkgmods.py`）、GPT 解析（`gpt_parse.py`）、签名对比（`keycmp.py`）等。
其中记录的关键结论：`set_update_type(2)`(OTA) 跳过 VERLIST/EMUI 检查；dload 模式（非 OTA）会做 VERLIST 白名单校验；`package_type_write_func` 的在线/离线分支。
