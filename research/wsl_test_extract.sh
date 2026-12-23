#!/bin/bash
export PATH="$HOME/crossroot/usr/bin:$PATH"
export LD_LIBRARY_PATH="$HOME/crossroot/usr/lib/x86_64-linux-gnu"
cd /tmp
printf 'int f(int x){return x+1;}\n' > t.c
echo "== which gcc: $(which aarch64-linux-gnu-gcc)"
aarch64-linux-gnu-gcc -c -o t.o t.c; echo "gcc rc=$?"
ls -l t.o 2>&1
aarch64-linux-gnu-objdump -d t.o 2>&1 | head -14
echo "inc: $(aarch64-linux-gnu-gcc -print-file-name=include 2>&1)"
echo "libgcc: $(aarch64-linux-gnu-gcc -print-libgcc-file-name 2>&1)"
aarch64-linux-gnu-ld --version 2>&1 | head -1
aarch64-linux-gnu-gcc -dumpversion 2>&1
echo "== extract kernel tar"
if [ ! -f ~/ksrc/.done ]; then
  rm -rf ~/ksrc/* ~/ksrc/.done
  time tar -xf "/mnt/c/D/CAIE_tool/MyAIProduct2/手机刷机/elev/cve2215/ksrc_full/ksrc.tar" -C ~/ksrc && touch ~/ksrc/.done
fi
ls ~/ksrc
ls ~/ksrc/android_kernel_huawei_FRD-L04-master | head -30
du -sh ~/ksrc | tail -1
echo "== version"
sed -n '1,6p' ~/ksrc/android_kernel_huawei_FRD-L04-master/Makefile
