#!/bin/bash
# build_kmod.sh <variant> : configure the Huawei hi3650 tree for the FRD-AL10 B171 kernel
# (3.10.90-g01f8576), generate Module.symvers for the symbols we use, and build voldswitch.ko.
set -u
V="${1:-v0}"
export PATH="$HOME/crossroot/usr/bin:$PATH"
export LD_LIBRARY_PATH="$HOME/crossroot/usr/lib/x86_64-linux-gnu"
export ARCH=arm64
export CROSS_COMPILE=aarch64-linux-gnu-
HCFLAGS='HOSTCFLAGS=-Wall -Wmissing-prototypes -Wstrict-prototypes -O2 -fomit-frame-pointer -fcommon'
K="$HOME/ksrc/android_kernel_huawei_FRD-L04-master"
M="$HOME/kmod/voldswitch"
OUT="$HOME/kmod/out"
mkdir -p "$OUT"
cd "$K" || exit 1

sed -i 's/^SUBLEVEL = .*/SUBLEVEL = 90/; s/^EXTRAVERSION = .*/EXTRAVERSION =/' Makefile
cp arch/arm64/configs/merge_hi3650_defconfig .config
sed -i 's/^CONFIG_LOCALVERSION=.*/CONFIG_LOCALVERSION="-g01f8576"/; s/^CONFIG_LOCALVERSION_AUTO=y/# CONFIG_LOCALVERSION_AUTO is not set/; s/^CONFIG_DEBUG_INFO=y/# CONFIG_DEBUG_INFO is not set/; s/^# CONFIG_MODVERSIONS is not set/CONFIG_MODVERSIONS=y/' .config

# variant knobs (each affects struct module / struct cred layout and therefore the CRCs)
case "$V" in
  v0) ;;
  v1) sed -i 's/^CONFIG_KEYS=y/# CONFIG_KEYS is not set/' .config ;;
  v2) sed -i 's/^CONFIG_MODULE_UNLOAD=y/# CONFIG_MODULE_UNLOAD is not set/' .config ;;
  v3) sed -i 's/^CONFIG_KEYS=y/# CONFIG_KEYS is not set/; s/^CONFIG_MODULE_UNLOAD=y/# CONFIG_MODULE_UNLOAD is not set/' .config ;;
  v4) sed -i 's/^CONFIG_TRACEPOINTS=y/# CONFIG_TRACEPOINTS is not set/; s/^CONFIG_EVENT_TRACING=y/# CONFIG_EVENT_TRACING is not set/; s/^CONFIG_TRACING=y/# CONFIG_TRACING is not set/; s/^CONFIG_FTRACE=y/# CONFIG_FTRACE is not set/' .config ;;
  v5) sed -i 's/^CONFIG_TRACEPOINTS=y/# CONFIG_TRACEPOINTS is not set/' .config ;;
  v6) sed -i 's/^CONFIG_EVENT_TRACING=y/# CONFIG_EVENT_TRACING is not set/; s/^CONFIG_TRACING=y/# CONFIG_TRACING is not set/' .config ;;
  v7) sed -i 's/^CONFIG_FTRACE=y/# CONFIG_FTRACE is not set/' .config ;;
  v8) sed -i 's/^CONFIG_KEYS=y/# CONFIG_KEYS is not set/; s/^CONFIG_SECURITY=y/# CONFIG_SECURITY is not set/' .config ;;
  v9) sed -i 's/^CONFIG_TRACEPOINTS=y/# CONFIG_TRACEPOINTS is not set/; s/^CONFIG_EVENT_TRACING=y/# CONFIG_EVENT_TRACING is not set/; s/^CONFIG_TRACING=y/# CONFIG_TRACING is not set/; s/^CONFIG_FTRACE=y/# CONFIG_FTRACE is not set/; s/^CONFIG_KEYS=y/# CONFIG_KEYS is not set/' .config ;;
  # dmesg of the real kernel: vermagic lacks "modversions" -> MODVERSIONS is off.  v10..v14 keep it off.
  v10) sed -i 's/^CONFIG_MODVERSIONS=y/# CONFIG_MODVERSIONS is not set/' .config ;;
  v11) sed -i 's/^CONFIG_MODVERSIONS=y/# CONFIG_MODVERSIONS is not set/; s/^CONFIG_KEYS=y/# CONFIG_KEYS is not set/' .config ;;
  v12) sed -i 's/^CONFIG_MODVERSIONS=y/# CONFIG_MODVERSIONS is not set/; s/^CONFIG_MODULE_UNLOAD=y/# CONFIG_MODULE_UNLOAD is not set/' .config ;;
  v13) sed -i 's/^CONFIG_MODVERSIONS=y/# CONFIG_MODVERSIONS is not set/; s/^CONFIG_TRACEPOINTS=y/# CONFIG_TRACEPOINTS is not set/; s/^CONFIG_EVENT_TRACING=y/# CONFIG_EVENT_TRACING is not set/; s/^CONFIG_TRACING=y/# CONFIG_TRACING is not set/; s/^CONFIG_FTRACE=y/# CONFIG_FTRACE is not set/' .config ;;
  v14) sed -i 's/^CONFIG_MODVERSIONS=y/# CONFIG_MODVERSIONS is not set/; s/^CONFIG_TRACEPOINTS=y/# CONFIG_TRACEPOINTS is not set/; s/^CONFIG_EVENT_TRACING=y/# CONFIG_EVENT_TRACING is not set/; s/^CONFIG_TRACING=y/# CONFIG_TRACING is not set/; s/^CONFIG_FTRACE=y/# CONFIG_FTRACE is not set/; s/^CONFIG_KEYS=y/# CONFIG_KEYS is not set/' .config ;;
  v15) sed -i 's/^CONFIG_MODVERSIONS=y/# CONFIG_MODVERSIONS is not set/; s/^CONFIG_KEYS=y/# CONFIG_KEYS is not set/; s/^CONFIG_SECURITY=y/# CONFIG_SECURITY is not set/' .config ;;
  *) echo "unknown variant $V"; exit 2 ;;
esac

make oldnoconfig >/dev/null 2>&1
echo "== config ($V):"
grep -E '^CONFIG_(MODVERSIONS|MODULE_UNLOAD|MODULES|KEYS|DEBUG_CREDENTIALS|SECURITY|UIDGID_STRICT_TYPE|TRACEPOINTS|TRACING|EVENT_TRACING|FTRACE|FUNCTION_TRACER|DYNAMIC_FTRACE|FTRACE_MCOUNT_RECORD|UNUSED_SYMBOLS|CONSTRUCTORS|LOCALVERSION)[= ]' .config | tr '\n' ' '; echo
echo "== uts: $(cat include/generated/utsrelease.h 2>/dev/null)"

echo "== prepare"
# -fcommon: GCC >= 10 defaults to -fno-common and the shipped dtc lexer defines yylloc twice
make "$HCFLAGS" scripts prepare > "$OUT/prepare.$V.log" 2>&1 || { echo "prepare FAILED"; tail -30 "$OUT/prepare.$V.log"; exit 3; }
echo "== uts: $(cat include/generated/utsrelease.h 2>/dev/null)"
echo "== objects"
make "$HCFLAGS" kernel/cred.o security/security.o kernel/module.o > "$OUT/objs.$V.log" 2>&1 || { echo "objects FAILED"; tail -40 "$OUT/objs.$V.log"; exit 4; }
echo "== modpost"
scripts/mod/modpost -m -s -w -o Module.symvers kernel/cred.o security/security.o kernel/module.o > "$OUT/modpost.$V.log" 2>&1 || { echo "modpost FAILED"; tail -20 "$OUT/modpost.$V.log"; exit 5; }
echo "symvers lines: $(wc -l < Module.symvers)"
grep -E '\b(module_layout|prepare_creds|commit_creds|security_secctx_to_secid|security_secid_to_secctx|security_release_secctx)\b' Module.symvers
echo "== module"
make "$HCFLAGS" M="$M" modules > "$OUT/module.$V.log" 2>&1 || { echo "module build FAILED"; tail -40 "$OUT/module.$V.log"; exit 6; }
cp "$M/voldswitch.ko" "$OUT/voldswitch.$V.ko" && rm -f "$M/voldswitch.ko"
aarch64-linux-gnu-readelf -p .modinfo "$OUT/voldswitch.$V.ko" | grep -E 'vermagic|name|depends'
aarch64-linux-gnu-readelf -s "$OUT/voldswitch.$V.ko" | grep -E 'UND' 
aarch64-linux-gnu-objdump -s -j __versions "$OUT/voldswitch.$V.ko" 2>/dev/null | grep -E '^\s+[0-9a-f]+ ' | head -20
echo "== size: $(stat -c %s "$OUT/voldswitch.$V.ko")"
exit 0
