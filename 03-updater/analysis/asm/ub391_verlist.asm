0040dd5c  a9bb6ffc  stp      x28, x27, [sp, #-0x50]!
0040dd60  a9015ff8  stp      x24, x23, [sp, #0x10]
0040dd64  a90257f6  stp      x22, x21, [sp, #0x20]
0040dd68  a9034ff4  stp      x20, x19, [sp, #0x30]
0040dd6c  a9047bfd  stp      x29, x30, [sp, #0x40]
0040dd70  910103fd  add      x29, sp, #0x40
0040dd74  d104c3ff  sub      sp, sp, #0x130
0040dd78  f0000eb6  adrp     x22, #0x5e4000
0040dd7c  f9444ad6  ldr      x22, [x22, #0x890]
0040dd80  aa0203f3  mov      x19, x2
0040dd84  2a0103f4  mov      w20, w1
0040dd88  aa0003f5  mov      x21, x0
0040dd8c  f94002d6  ldr      x22, [x22]
0040dd90  910023e0  add      x0, sp, #8
0040dd94  321803e2  mov      w2, #0x100
0040dd98  2a1f03e1  mov      w1, wzr
0040dd9c  f81b83b6  stur     x22, [x29, #-0x48]
0040dda0  94036288  bl       #0x4e67c0  ; => 4e67c0
0040dda4  2a1f03e0  mov      w0, wzr
0040dda8  b40008b5  cbz      x21, #0x40debc
0040ddac  b4000893  cbz      x19, #0x40debc
0040ddb0  910023e0  add      x0, sp, #8
0040ddb4  32001fe1  mov      w1, #0xff
0040ddb8  321803e2  mov      w2, #0x100
0040ddbc  94036281  bl       #0x4e67c0  ; => 4e67c0
0040ddc0  910023e1  add      x1, sp, #8
0040ddc4  321b03e2  mov      w2, #0x20
0040ddc8  aa1303e0  mov      x0, x19
0040ddcc  940360fd  bl       #0x4e61c0  ; => 4e61c0
0040ddd0  34000700  cbz      w0, #0x40deb0
0040ddd4  910023e0  add      x0, sp, #8
0040ddd8  321803e2  mov      w2, #0x100
0040dddc  2a1f03e1  mov      w1, wzr
0040dde0  910023f7  add      x23, sp, #8
0040dde4  94036277  bl       #0x4e67c0  ; => 4e67c0
0040dde8  7100069f  cmp      w20, #1
0040ddec  540005eb  b.lt     #0x40dea8  ; => 40dea8
0040ddf0  2a1f03e1  mov      w1, wzr
0040ddf4  2a1f03e8  mov      w8, wzr
0040ddf8  93407d18  sxtw     x24, w8
0040ddfc  38786aa8  ldrb     w8, [x21, x24]
0040de00  7100351f  cmp      w8, #0xd
0040de04  540000a1  b.ne     #0x40de18  ; => 40de18
0040de08  91000718  add      x24, x24, #1
0040de0c  6b14031f  cmp      w24, w20
0040de10  54ffff6b  b.lt     #0x40ddfc  ; => 40ddfc
0040de14  14000017  b        #0x40de70  ; => 40de70
0040de18  7100291f  cmp      w8, #0xa
0040de1c  540001c1  b.ne     #0x40de54  ; => 40de54
0040de20  910023e0  add      x0, sp, #8
0040de24  d101a3a2  sub      x2, x29, #0x68
0040de28  3821caff  strb     wzr, [x23, w1, sxtw]
0040de2c  a93affbf  stp      xzr, xzr, [x29, #-0x58]
0040de30  a939ffbf  stp      xzr, xzr, [x29, #-0x68]
0040de34  9400148c  bl       #0x413064  ; => 413064
0040de38  d101a3a1  sub      x1, x29, #0x68
0040de3c  321b03e2  mov      w2, #0x20
0040de40  aa1303e0  mov      x0, x19
0040de44  940360df  bl       #0x4e61c0  ; => 4e61c0
0040de48  2a1f03e1  mov      w1, wzr
0040de4c  350000c0  cbnz     w0, #0x40de64
0040de50  14000025  b        #0x40dee4  ; => 40dee4
0040de54  3821cae8  strb     w8, [x23, w1, sxtw]
0040de58  7103f83f  cmp      w1, #0xfe
0040de5c  5400026c  b.gt     #0x40dea8  ; => 40dea8
0040de60  11000421  add      w1, w1, #1
0040de64  11000708  add      w8, w24, #1
0040de68  6b14011f  cmp      w8, w20
0040de6c  54fffc6b  b.lt     #0x40ddf8  ; => 40ddf8
0040de70  340001c1  cbz      w1, #0x40dea8
0040de74  910023e8  add      x8, sp, #8
0040de78  910023e0  add      x0, sp, #8
0040de7c  d101a3a2  sub      x2, x29, #0x68
0040de80  a93affbf  stp      xzr, xzr, [x29, #-0x58]
0040de84  f81a03bf  stur     xzr, [x29, #-0x60]
0040de88  3821c91f  strb     wzr, [x8, w1, sxtw]
0040de8c  f81983bf  stur     xzr, [x29, #-0x68]
0040de90  94001475  bl       #0x413064  ; => 413064
0040de94  d101a3a1  sub      x1, x29, #0x68
0040de98  321b03e2  mov      w2, #0x20
0040de9c  aa1303e0  mov      x0, x19
0040dea0  940360c8  bl       #0x4e61c0  ; => 4e61c0
0040dea4  340000a0  cbz      w0, #0x40deb8
0040dea8  2a1f03e0  mov      w0, wzr
0040deac  14000004  b        #0x40debc  ; => 40debc
0040deb0  320003e0  mov      w0, #1
0040deb4  14000002  b        #0x40debc  ; => 40debc
0040deb8  320003e0  mov      w0, #1
0040debc  f85b83a8  ldur     x8, [x29, #-0x48]
0040dec0  cb0802c8  sub      x8, x22, x8
0040dec4  b5000148  cbnz     x8, #0x40deec
0040dec8  d10103bf  sub      sp, x29, #0x40
0040decc  a9447bfd  ldp      x29, x30, [sp, #0x40]
0040ded0  a9434ff4  ldp      x20, x19, [sp, #0x30]
0040ded4  a94257f6  ldp      x22, x21, [sp, #0x20]
0040ded8  a9415ff8  ldp      x24, x23, [sp, #0x10]
0040dedc  a8c56ffc  ldp      x28, x27, [sp], #0x50
0040dee0  d65f03c0  ret      
0040dee4  320003e0  mov      w0, #1
0040dee8  17fffff5  b        #0x40debc  ; => 40debc
0040deec  9403a7d0  bl       #0x4f7e2c  ; => 4f7e2c
