#!/bin/bash
# Refresh apt indexes in a user-owned state dir (no root) and download the cross toolchain.
set -u
mkdir -p ~/apt/lists/partial ~/apt/cache/archives/partial ~/crossdeb ~/crossroot
APT="apt-get -o Dir::State::lists=$HOME/apt/lists -o Dir::Cache=$HOME/apt/cache -o Dir::State::status=/var/lib/dpkg/status -o APT::Sandbox::User=$(id -un) -o Debug::NoLocking=1"
$APT update 2>&1 | tail -4
cd ~/crossdeb
PKGS="gcc-13-aarch64-linux-gnu gcc-13-aarch64-linux-gnu-base cpp-13-aarch64-linux-gnu gcc-13-cross-base libgcc-13-dev-arm64-cross libgcc-s1-arm64-cross libc6-dev-arm64-cross libc6-arm64-cross binutils-aarch64-linux-gnu"
for p in $PKGS; do
  f=$(ls ${p}_*.deb 2>/dev/null | head -1)
  if [ -z "$f" ]; then
    echo "== download $p"
    $APT download "$p" 2>&1 | tail -1
  fi
done
ls -la *.deb
for f in *.deb; do dpkg -x "$f" ~/crossroot; done
echo "== extracted:"
ls ~/crossroot/usr/bin | grep -E 'aarch64' | head -30
ls ~/crossroot/usr/lib/gcc-cross/aarch64-linux-gnu/13/ 2>&1 | head -20
echo "== host libs check"
for l in libisl.so.23 libmpc.so.3 libmpfr.so.6 libjansson.so.4 libsframe.so.1 libctf.so.0 libzstd.so.1; do
  ldconfig -p | grep -q "$l" && echo "ok $l" || echo "MISSING $l"
done
echo "== test compiler"
export PATH=~/crossroot/usr/bin:$PATH
export GCC_EXEC_PREFIX=$HOME/crossroot/usr/lib/gcc-cross/aarch64-linux-gnu/13/
aarch64-linux-gnu-gcc-13 --version | head -1
echo "include dir: $(aarch64-linux-gnu-gcc-13 -print-file-name=include)"
echo "libgcc: $(aarch64-linux-gnu-gcc-13 -print-libgcc-file-name)"
echo 'int f(int x){return x+1;}' > /tmp/t.c
aarch64-linux-gnu-gcc-13 -c -o /tmp/t.o /tmp/t.c && file /tmp/t.o
aarch64-linux-gnu-objdump -d /tmp/t.o | head -12
which perl
echo DONE
