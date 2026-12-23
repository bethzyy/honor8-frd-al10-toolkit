#!/bin/bash
# wsl_build.sh <variant> : sync sources from Windows into WSL and run build_kmod.sh
V="${1:-v0}"
E=/mnt/c/D/CAIE_tool/MyAIProduct2/手机刷机/elev
K="$HOME/ksrc/android_kernel_huawei_FRD-L04-master"
cp "$E/cve2215/ksrc_full/android_kernel_huawei_FRD-L04-master/include/linux/compiler-gcc13.h" "$K/include/linux/"
mkdir -p "$HOME/kmod/voldswitch"
cp "$E/kmod/voldswitch/voldswitch.c" "$E/kmod/voldswitch/Makefile" "$HOME/kmod/voldswitch/"
cp "$E/kmod/build_kmod.sh" "$HOME/kmod/build_kmod.sh"
bash "$HOME/kmod/build_kmod.sh" "$V"
rc=$?
if [ -f "$HOME/kmod/out/voldswitch.$V.ko" ]; then
  mkdir -p "$E/kmod/out" && cp "$HOME/kmod/out/voldswitch.$V.ko" "$E/kmod/out/" && echo "copied to $E/kmod/out/voldswitch.$V.ko ($(stat -c %s "$E/kmod/out/voldswitch.$V.ko") bytes)"
fi
exit $rc
