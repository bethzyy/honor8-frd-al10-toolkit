# source this to use the no-root aarch64 cross toolchain inside WSL
export PATH="$HOME/crossroot/usr/bin:$PATH"
export LD_LIBRARY_PATH="$HOME/crossroot/usr/lib/x86_64-linux-gnu${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
export GCC_EXEC_PREFIX="$HOME/crossroot/usr/lib/gcc-cross/"
alias xcmake='cmake -DCMAKE_C_COMPILER=aarch64-linux-gnu-gcc-13'
