#!/bin/bash
# wrapper for the no-root aarch64 cross gcc; kbuild calls it as $(CROSS_COMPILE)gcc
DIR="$HOME/crossroot"
export LD_LIBRARY_PATH="$DIR/usr/lib/x86_64-linux-gnu${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
export GCC_EXEC_PREFIX="$DIR/usr/lib/gcc-cross/"
V="${0##*-}"; V="${V:-13}"
exec "$DIR/usr/bin/aarch64-linux-gnu-gcc-13" \
  -B"$DIR/usr/libexec/gcc-cross/aarch64-linux-gnu/13/" \
  -B"$DIR/usr/lib/gcc-cross/aarch64-linux-gnu/13/" \
  -B"$DIR/usr/aarch64-linux-gnu/bin/" \
  "$@"
