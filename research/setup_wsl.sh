#!/bin/bash
# Set up a no-root aarch64 cross toolchain + kernel source copy inside WSL.
set -u
SRC="/mnt/c/D/CAIE_tool/MyAIProduct2/手机刷机/elev/cve2215/ksrc_full/android_kernel_huawei_FRD-L04-master"
mkdir -p ~/crossdeb ~/crossroot
cd ~/crossdeb
PKGS="gcc-13-aarch64-linux-gnu gcc-13-aarch64-linux-gnu-base cpp-13-aarch64-linux-gnu gcc-13-cross-base libgcc-13-dev-arm64-cross libgcc-s1-arm64-cross libc6-dev-arm64-cross libc6-arm64-cross binutils-aarch64-linux-gnu"
for p in $PKGS; do
  if ! ls ${p}_*.deb >/dev/null 2>&1; then
    echo "== download $p"
    apt-get download "$p" 2>&1 | tail -2
  fi
done
for f in *.deb; do
  dpkg -x "$f" ~/crossroot
done
echo "== extracted:"
ls ~/crossroot/usr/bin | grep -E 'aarch64' | head -20
ls ~/crossroot/usr/lib/gcc-cross/aarch64-linux-gnu/13/ | head -20
echo "== copy kernel tree"
if [ ! -d ~/ksrc ]; then
  cp -r "$SRC" ~/ksrc && echo copied
fi
du -sh ~/ksrc | tail -1
echo "== host libs check"
for l in libisl.so.23 libmpc.so.3 libmpfr.so.6 libjansson.so.4 libsframe.so.1 libctf.so.0 libzstd.so.1; do
  ldconfig -p | grep -q "$l" && echo "ok $l" || echo "MISSING $l"
done
echo "== test compiler"
export PATH=~/crossroot/usr/bin:$PATH
export GCC_EXEC_PREFIX=~/crossroot/usr/lib/gcc-cross/aarch64-linux-gnu/13/
aarch64-linux-gnu-gcc-13 --version | head -1
aarch64-linux-gnu-gcc-13 -print-file-name=include
aarch64-linux-gnu-gcc-13 -print-libgcc-file-name
echo 'int f(int x){return x+1;}' > /tmp/t.c
aarch64-linux-gnu-gcc-13 -c -o /tmp/t.o /tmp/t.c && file /tmp/t.o
aarch64-linux-gnu-objdump -d /tmp/t.o | head -20
echo DONE
