# research —— 逆向小工具与一次性分析脚本

这里是从刷机过程中沉淀下来的通用小脚本，大多用于**只读分析**（解析二进制、找字符串引用、反汇编、看内核/引导日志）。按用途大致分类：

- **二进制/字符串**：`bin_strs.py`、`binref.py`、`binval.py`、`strs.py`、`strshow.py`、`strrange*.py`、`finstr.py`
- **扁平二进制（bootloader / recovery，无 ELF 头）**：`flatref*.py`、`flat_call.py`、`bl_*.py`、`fb_tbl.py`、`bihdr.py`、`scan_boot.py`
- **init 解析**：`init_kw*.py`、`init_rela*.py`
- **recovery 镜像/BCB**：`bootimg_extract2.py`、`chkrec.py`、`rec_scan.py`
- **升级包/模块**：`pkghead.py`、`pkgmods.py`、`hwupdate_parse.py`、`hw_entries.py`、`gpt_parse.py`、`ub_paths.py`、`ub391_paths.py`
- **签名对比**：`keycmp.py`、`keys_dbg.py`
- **内核配置**：`extract_kernel_config.py`
- **dex（附录）**：`dex_transact.py`（与本刷机主线关系不大）
- `setup_wsl*.sh` / `wsl_test_extract.sh` / `crossexport.sh` / `xgcc-wrapper.sh`：交叉编译环境搭建草稿

这些脚本里的路径已替换为占位符，按需修改。多数脚本用法直接看文件头部注释或 `sys.argv` 解析即可。
