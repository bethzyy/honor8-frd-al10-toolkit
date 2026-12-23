# 05-apps —— 应用安装包获取

本机实测可装（Android 7.0 / SDK 24）：豆包、DeepSeek、讯飞星火、腾讯元宝。
Kimi（官方 & 应用宝版）均要求 **Android 8.0（SDK 26）**。

## 来源记录

| 应用 | 包名 | 版本 | 获取方式 |
|---|---|---|---|
| 豆包 | `com.larus.nova` | 16.1.0 | 用户已有 APK |
| DeepSeek | `com.deepseek.chat` | 2.10.4 (minSdk 24) | 官网：`https://www.deepseek.com/download/` → `https://download.deepseek.com/apk/deepseek.apk` |
| 讯飞星火 | `com.iflytek.spark` | 6.0.1 (minSdk 24) | 应用宝：`https://sj.qq.com/search?q=讯飞星火` → 手机 UA 打开 `https://a.app.qq.com/o/simple.jsp?pkgname=com.iflytek.spark` → 页面里的 `imtt.dd.qq.com/...apk?fsname=com.iflytek.spark_6.0.1.apk` |
| 腾讯元宝 | `com.tencent.hunyuan.app.chat` | 2.97.0 (minSdk 23) | 同上 |
| Kimi | `com.moonshot.kimichat` | 3.2.3 (minSdk 26) | 官方：`https://www.kimi.com/zh-hans/products/download` → `https://appsupport.moonshot.cn/api/app/pkg/latest/android/download`；应用宝同版本 |

## 脚本

| 文件 | 用途 |
|---|---|
| `probe3.py` | 用**手机 UA** 打开应用宝 `a.app.qq.com/o/simple.jsp?pkgname=...` 页面，正则提取 APK CDN 直链 |
| `probe_apps.py` / `probe2.py` | 探测应用宝详情页里的字段/包名 |
| `apk_min.py` | 解析 APK 的 AndroidManifest 获取 minSdk 等信息（简易 AXML 解析） |

## 为什么应用宝页面要手机 UA

电脑 UA 访问应用宝详情页只展示“下载应用宝客户端”，不会给出目标 APK 直链；换 Android 手机 UA 后页面会渲染移动端内容，其中包含 `imtt.dd.qq.com` 的 APK URL。
