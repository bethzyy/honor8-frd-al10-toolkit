004142a0  90000921  adrp     x1, #0x538000
004142a4  913c1800  add      x0, x0, #0xf06
004142a8  913be021  add      x1, x1, #0xef8  ; -> 538ef8 "/proc/cmdline"
004142ac  94036e0f  bl       #0x4efae8  ; => 4efae8
004142b0  14000018  b        #0x414310  ; => 414310
004142b4  d0000a40  adrp     x0, #0x55e000
004142b8  910bc000  add      x0, x0, #0x2f0  ; -> 55e2f0 "fail to malloc for cmdbuff"
004142bc  94036e80  bl       #0x4efcbc  ; => 4efcbc
004142c0  2a1303e0  mov      w0, w19
004142c4  94034d79  bl       #0x4e78a8  ; => 4e78a8
004142c8  14000012  b        #0x414310  ; => 414310
004142cc  d0000a40  adrp     x0, #0x55e000
004142d0  910b4000  add      x0, x0, #0x2d0  ; -> 55e2d0 " Error read proc/cmdline."
004142d4  94036e7a  bl       #0x4efcbc  ; => 4efcbc
004142d8  1400000a  b        #0x414300  ; => 414300
004142dc  90000920  adrp     x0, #0x538000
004142e0  90000921  adrp     x1, #0x538000
004142e4  913d6000  add      x0, x0, #0xf58  ; -> 538f58 "%s,line=%d: This phone is non-secureboot phone.
"
004142e8  913d3421  add      x1, x1, #0xf4d  ; -> 538f4d "parse_args"
004142ec  52806b42  mov      w2, #0x35a
004142f0  97ffc727  bl       #0x405f8c  ; => 405f8c
004142f4  2a1f03e8  mov      w8, wzr
004142f8  b0002a29  adrp     x9, #0x959000
004142fc  392fa528  strb     w8, [x9, #0xbe9]
00414300  2a1303e0  mov      w0, w19
00414304  94034d69  bl       #0x4e78a8  ; => 4e78a8
00414308  aa1403e0  mov      x0, x20
0041430c  9403a63a  bl       #0x4fdbf4  ; => 4fdbf4
00414310  f9400fe8  ldr      x8, [sp, #0x18]
00414314  cb0802c8  sub      x8, x22, x8
00414318  b5000128  cbnz     x8, #0x41433c
0041431c  d10143bf  sub      sp, x29, #0x50
00414320  a9457bfd  ldp      x29, x30, [sp, #0x50]
00414324  a9444ff4  ldp      x20, x19, [sp, #0x40]
00414328  a94357f6  ldp      x22, x21, [sp, #0x30]
0041432c  a9425ff8  ldp      x24, x23, [sp, #0x20]
00414330  a94167fa  ldp      x26, x25, [sp, #0x10]
00414334  a8c66ffc  ldp      x28, x27, [sp], #0x60
00414338  d65f03c0  ret      
0041433c  94038ebc  bl       #0x4f7e2c  ; => 4f7e2c
00414340  a9bd57f6  stp      x22, x21, [sp, #-0x30]!
00414344  a9014ff4  stp      x20, x19, [sp, #0x10]
00414348  a9027bfd  stp      x29, x30, [sp, #0x20]
0041434c  910083fd  add      x29, sp, #0x20
00414350  aa0103f4  mov      x20, x1
00414354  aa0003f3  mov      x19, x0
00414358  97fffd35  bl       #0x41382c  ; => 41382c
0041435c  aa0003f5  mov      x21, x0
00414360  2a1f03e0  mov      w0, wzr
00414364  b4000533  cbz      x19, #0x414408
00414368  b4000514  cbz      x20, #0x414408
0041436c  b40002f5  cbz      x21, #0x4143c8
00414370  b0002a28  adrp     x8, #0x959000
00414374  f9400673  ldr      x19, [x19, #8]
00414378  396fa508  ldrb     w8, [x8, #0xbe9]
0041437c  370000e8  tbnz     w8, #0, #0x414398
00414380  90000921  adrp     x1, #0x538000
00414384  912d1421  add      x1, x1, #0xb45  ; -> 538b45 "XLOADER"
00414388  32000be2  mov      w2, #7
0041438c  aa1303e0  mov      x0, x19
00414390  940349f3  bl       #0x4e6b5c  ; => 4e6b5c
00414394  35000260  cbnz     w0, #0x4143e0
00414398  b9408288  ldr      w8, [x20, #0x80]
0041439c  b94016a9  ldr      w9, [x21, #0x14]
004143a0  6b09011f  cmp      w8, w9
004143a4  54000221  b.ne     #0x4143e8  ; => 4143e8
004143a8  90000920  adrp     x0, #0x538000
004143ac  90000921  adrp     x1, #0x538000
004143b0  912e0c00  add      x0, x0, #0xb83  ; -> 538b83 "%s,line=%d: [K3_D2] : Module %s SecBoot Check Successed
"
004143b4  912c9821  add      x1, x1, #0xb26  ; -> 538b26 "adapt_is_secboot_image_allowed"
004143b8  528076a2  mov      w2, #0x3b5
004143bc  aa1303e3  mov      x3, x19
004143c0  97ffc6f3  bl       #0x405f8c  ; => 405f8c
004143c4  14000007  b        #0x4143e0  ; => 4143e0
004143c8  90000920  adrp     x0, #0x538000
004143cc  90000921  adrp     x1, #0x538000
004143d0  9122cc00  add      x0, x0, #0x8b3  ; -> 5388b3 "%s,line=%d: NULL == vrl_config,pls add secboot's config!
"
004143d4  912c9821  add      x1, x1, #0xb26  ; -> 538b26 "adapt_is_secboot_image_allowed"
004143d8  528074e2  mov      w2, #0x3a7
004143dc  97ffc6ec  bl       #0x405f8c  ; => 405f8c
004143e0  320003e0  mov      w0, #1
004143e4  14000009  b        #0x414408  ; => 414408
004143e8  90000920  adrp     x0, #0x538000
004143ec  90000921  adrp     x1, #0x538000
004143f0  912d3400  add      x0, x0, #0xb4d  ; -> 538b4d "%s,line=%d: [K3_D2] : Module %s SecBoot Check Failed
"
004143f4  912c9821  add      x1, x1, #0xb26  ; -> 538b26 "adapt_is_secboot_image_allowed"
004143f8  528075e2  mov      w2, #0x3af
004143fc  aa1303e3  mov      x3, x19
00414400  97ffc6e3  bl       #0x405f8c  ; => 405f8c
00414404  2a1f03e0  mov      w0, wzr
00414408  a9427bfd  ldp      x29, x30, [sp, #0x20]
0041440c  a9414ff4  ldp      x20, x19, [sp, #0x10]
00414410  a8c357f6  ldp      x22, x21, [sp], #0x30
00414414  d65f03c0  ret      
00414418  a9bd57f6  stp      x22, x21, [sp, #-0x30]!
0041441c  a9014ff4  stp      x20, x19, [sp, #0x10]
00414420  a9027bfd  stp      x29, x30, [sp, #0x20]
00414424  910083fd  add      x29, sp, #0x20
00414428  2a0203f6  mov      w22, w2
0041442c  aa0103f3  mov      x19, x1
00414430  aa0003f4  mov      x20, x0
00414434  97ffd1f5  bl       #0x408c08  ; => 408c08
00414438  aa0003f5  mov      x21, x0
0041443c  aa1403e0  mov      x0, x20
00414440  aa1303e1  mov      x1, x19
00414444  2a1603e2  mov      w2, w22
00414448  97ffd629  bl       #0x409cec  ; => 409cec
0041444c  34000120  cbz      w0, #0x414470
00414450  90000920  adrp     x0, #0x538000
00414454  90000921  adrp     x1, #0x538000
00414458  912ef000  add      x0, x0, #0xbbc  ; -> 538bbc "%s,line=%d: default_check_pkg_validate() Fail
"
0041445c  912fac21  add      x1, x1, #0xbeb  ; -> 538beb "secboot_check_pkg_validate"
00414460  528079c2  mov      w2, #0x3ce
00414464  97ffc6ca  bl       #0x405f8c  ; => 405f8c
00414468  321e03e0  mov      w0, #4
0041446c  14000017  b        #0x4144c8  ; => 4144c8
00414470  3940b2a3  ldrb     w3, [x21, #0x2c]
00414474  90000920  adrp     x0, #0x538000
00414478  90000921  adrp     x1, #0x538000
0041447c  91301800  add      x0, x0, #0xc06  ; -> 538c06 "%s,line=%d: cur_ptr_receiving_buf_property->is_first_pkg_write = %d
"
00414480  912fac21  add      x1, x1, #0xbeb  ; -> 538beb "secboot_check_pkg_validate"
00414484  52807a42  mov      w2, #0x3d2
00414488  97ffc6c1  bl       #0x405f8c  ; => 405f8c
0041448c  3940b2a8  ldrb     w8, [x21, #0x2c]
00414490  7100051f  cmp      w8, #1
00414494  540000c1  b.ne     #0x4144ac  ; => 4144ac
00414498  aa1403e0  mov      x0, x20
0041449c  aa1303e1  mov      x1, x19
004144a0  97ffffa8  bl       #0x414340  ; => 414340
004144a4  12001c08  and      w8, w0, #0xff
004144a8  34000188  cbz      w8, #0x4144d8
004144ac  90000920  adrp     x0, #0x538000
004144b0  90000921  adrp     x1, #0x538000
004144b4  9131f800  add      x0, x0, #0xc7e  ; -> 538c7e "%s,line=%d: Secboot Image Check OK
"
004144b8  912fac21  add      x1, x1, #0xbeb  ; -> 538beb "secboot_check_pkg_validate"
004144bc  52807b22  mov      w2, #0x3d9
004144c0  97ffc6b3  bl       #0x405f8c  ; => 405f8c
004144c4  2a1f03e0  mov      w0, wzr
004144c8  a9427bfd  ldp      x29, x30, [sp, #0x20]
004144cc  a9414ff4  ldp      x20, x19, [sp, #0x10]
004144d0  a8c357f6  ldp      x22, x21, [sp], #0x30
004144d4  d65f03c0  ret      
004144d8  90000920  adrp     x0, #0x538000
004144dc  90000921  adrp     x1, #0x538000
004144e0  91312c00  add      x0, x0, #0xc4b  ; -> 538c4b "%s,line=%d: adapt_is_secboot_image_allowed() Fail
"
004144e4  912fac21  add      x1, x1, #0xbeb  ; -> 538beb "secboot_check_pkg_validate"
004144e8  52807ac2  mov      w2, #0x3d6
004144ec  17ffffde  b        #0x414464  ; => 414464
004144f0  a9bd57f6  stp      x22, x21, [sp, #-0x30]!
004144f4  a9014ff4  stp      x20, x19, [sp, #0x10]
004144f8  a9027bfd  stp      x29, x30, [sp, #0x20]
004144fc  910083fd  add      x29, sp, #0x20
00414500  d100c3ff  sub      sp, sp, #0x30
00414504  90000e96  adrp     x22, #0x5e4000
00414508  f9444ad6  ldr      x22, [x22, #0x890]
0041450c  aa0003f3  mov      x19, x0
00414510  f94002d6  ldr      x22, [x22]
00414514  f90017f6  str      x22, [sp, #0x28]
00414518  f90013e1  str      x1, [sp, #0x20]
0041451c  b9001fe2  str      w2, [sp, #0x1c]
00414520  f9000be1  str      x1, [sp, #0x10]
00414524  b9000fe2  str      w2, [sp, #0xc]
00414528  97ffd1b8  bl       #0x408c08  ; => 408c08
0041452c  aa0003f5  mov      x21, x0
00414530  3940b2b4  ldrb     w20, [x21, #0x2c]
00414534  90000920  adrp     x0, #0x538000
00414538  90000921  adrp     x1, #0x538000
0041453c  91328800  add      x0, x0, #0xca2  ; -> 538ca2 "%s,line=%d: cur_ptr_receiving_buf_property->is_first_pkg = %d
"
00414540  91338421  add      x1, x1, #0xce1  ; -> 538ce1 "secboot_write_func"
00414544  52807ec2  mov      w2, #0x3f6
00414548  2a1403e3  mov      w3, w20
0041454c  97ffc690  bl       #0x405f8c  ; => 405f8c
00414550  3940b2a8  ldrb     w8, [x21, #0x2c]
00414554  7100051f  cmp      w8, #1
00414558  540000e1  b.ne     #0x414574  ; => 414574
0041455c  910083e1  add      x1, sp, #0x20
