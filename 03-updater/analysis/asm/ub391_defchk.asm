00409c60  aa0103f4  mov      x20, x1
00409c64  aa0003f5  mov      x21, x0
00409c68  b4000215  cbz      x21, #0x409ca8
00409c6c  b40001f4  cbz      x20, #0x409ca8
00409c70  aa1503e0  mov      x0, x21
00409c74  aa1403e1  mov      x1, x20
00409c78  2a1303e2  mov      w2, w19
00409c7c  94002a88  bl       #0x41469c  ; => 41469c
00409c80  12001c08  and      w8, w0, #0xff
00409c84  7100051f  cmp      w8, #1
00409c88  54000261  b.ne     #0x409cd4  ; => 409cd4
00409c8c  aa1403e1  mov      x1, x20
00409c90  2a1303e2  mov      w2, w19
00409c94  a9427bfd  ldp      x29, x30, [sp, #0x20]
00409c98  a9414ff4  ldp      x20, x19, [sp, #0x10]
00409c9c  aa1503e0  mov      x0, x21
00409ca0  a8c357f6  ldp      x22, x21, [sp], #0x30
00409ca4  140029dd  b        #0x414418  ; => 414418
00409ca8  d0000940  adrp     x0, #0x533000
00409cac  d0000941  adrp     x1, #0x533000
00409cb0  91342400  add      x0, x0, #0xd09  ; -> 533d09 "%s,line=%d: Input parameters invalid
"
00409cb4  9134bc21  add      x1, x1, #0xd2f  ; -> 533d2f "init_default_check_pkg_validate"
00409cb8  52806762  mov      w2, #0x33b
00409cbc  97fff0b4  bl       #0x405f8c  ; => 405f8c
00409cc0  a9427bfd  ldp      x29, x30, [sp, #0x20]
00409cc4  a9414ff4  ldp      x20, x19, [sp, #0x10]
00409cc8  321e03e0  mov      w0, #4
00409ccc  a8c357f6  ldp      x22, x21, [sp], #0x30
00409cd0  d65f03c0  ret      
00409cd4  aa1403e1  mov      x1, x20
00409cd8  2a1303e2  mov      w2, w19
00409cdc  a9427bfd  ldp      x29, x30, [sp, #0x20]
00409ce0  a9414ff4  ldp      x20, x19, [sp, #0x10]
00409ce4  a8c357f6  ldp      x22, x21, [sp], #0x30
00409ce8  14000001  b        #0x409cec  ; => 409cec
00409cec  a9bd57f6  stp      x22, x21, [sp, #-0x30]!
00409cf0  a9014ff4  stp      x20, x19, [sp, #0x10]
00409cf4  a9027bfd  stp      x29, x30, [sp, #0x20]
00409cf8  910083fd  add      x29, sp, #0x20
00409cfc  2a0203f4  mov      w20, w2
00409d00  aa0103f5  mov      x21, x1
00409d04  97fffbc1  bl       #0x408c08  ; => 408c08
00409d08  aa0003f3  mov      x19, x0
00409d0c  b4000495  cbz      x21, #0x409d9c
00409d10  b4000473  cbz      x19, #0x409d9c
00409d14  b9403263  ldr      w3, [x19, #0x30]
00409d18  b9400a64  ldr      w4, [x19, #8]
00409d1c  d0000940  adrp     x0, #0x533000
00409d20  d0000941  adrp     x1, #0x533000
00409d24  91171000  add      x0, x0, #0x5c4  ; -> 5335c4 "%s,line=%d: crc_mbn_offset = %d,crc0_length=%d
"
00409d28  9117d021  add      x1, x1, #0x5f4  ; -> 5335f4 "crc_mbn_check_32k"
00409d2c  528023c2  mov      w2, #0x11e
00409d30  97fff097  bl       #0x405f8c  ; => 405f8c
00409d34  b9403268  ldr      w8, [x19, #0x30]
00409d38  aa1503e0  mov      x0, x21
00409d3c  2a1403e2  mov      w2, w20
00409d40  8b080268  add      x8, x19, x8
00409d44  9110d101  add      x1, x8, #0x434
00409d48  97fff111  bl       #0x40618c  ; => 40618c
00409d4c  12001c08  and      w8, w0, #0xff
00409d50  340001a8  cbz      w8, #0x409d84
00409d54  32003be8  mov      w8, #0x7fff
00409d58  321f3be9  mov      w9, #0xfffe
00409d5c  0b080288  add      w8, w20, w8
00409d60  b940326a  ldr      w10, [x19, #0x30]
00409d64  2a1f03e0  mov      w0, wzr
00409d68  0b090289  add      w9, w20, w9
00409d6c  7100011f  cmp      w8, #0
00409d70  1a88b128  csel     w8, w9, w8, lt
00409d74  130f7d08  asr      w8, w8, #0xf
00409d78  0b080548  add      w8, w10, w8, lsl #1
00409d7c  b9003268  str      w8, [x19, #0x30]
00409d80  1400000e  b        #0x409db8  ; => 409db8
00409d84  d0000940  adrp     x0, #0x533000
00409d88  d0000941  adrp     x1, #0x533000
00409d8c  91181800  add      x0, x0, #0x606  ; -> 533606 "%s,line=%d: 32k CRC Check Fail
"
00409d90  9117d021  add      x1, x1, #0x5f4  ; -> 5335f4 "crc_mbn_check_32k"
00409d94  52802482  mov      w2, #0x124
00409d98  97fff07d  bl       #0x405f8c  ; => 405f8c
00409d9c  f0000940  adrp     x0, #0x534000
00409da0  f0000941  adrp     x1, #0x534000
00409da4  91026800  add      x0, x0, #0x9a  ; -> 53409a "%s,line=%d: crc_mbn_check_32k() Fail
"
00409da8  91030021  add      x1, x1, #0xc0  ; -> 5340c0 "default_check_pkg_validate"
00409dac  52808622  mov      w2, #0x431
00409db0  97fff077  bl       #0x405f8c  ; => 405f8c
00409db4  32000be0  mov      w0, #7
00409db8  a9427bfd  ldp      x29, x30, [sp, #0x20]
00409dbc  a9414ff4  ldp      x20, x19, [sp, #0x10]
00409dc0  a8c357f6  ldp      x22, x21, [sp], #0x30
00409dc4  d65f03c0  ret      
00409dc8  a9bd57f6  stp      x22, x21, [sp, #-0x30]!
00409dcc  a9014ff4  stp      x20, x19, [sp, #0x10]
00409dd0  a9027bfd  stp      x29, x30, [sp, #0x20]
00409dd4  910083fd  add      x29, sp, #0x20
00409dd8  2a0203f3  mov      w19, w2
00409ddc  aa0103f4  mov      x20, x1
00409de0  aa0003f5  mov      x21, x0
00409de4  b4000215  cbz      x21, #0x409e24
00409de8  b40001f4  cbz      x20, #0x409e24
00409dec  aa1503e0  mov      x0, x21
00409df0  aa1403e1  mov      x1, x20
00409df4  2a1303e2  mov      w2, w19
00409df8  94002a29  bl       #0x41469c  ; => 41469c
00409dfc  12001c08  and      w8, w0, #0xff
00409e00  aa1503e0  mov      x0, x21
00409e04  aa1403e1  mov      x1, x20
00409e08  2a1303e2  mov      w2, w19
00409e0c  7100051f  cmp      w8, #1
00409e10  54000201  b.ne     #0x409e50  ; => 409e50
00409e14  a9427bfd  ldp      x29, x30, [sp, #0x20]
00409e18  a9414ff4  ldp      x20, x19, [sp, #0x10]
00409e1c  a8c357f6  ldp      x22, x21, [sp], #0x30
00409e20  140029b4  b        #0x4144f0  ; => 4144f0
00409e24  d0000940  adrp     x0, #0x533000
00409e28  d0000941  adrp     x1, #0x533000
00409e2c  91342400  add      x0, x0, #0xd09  ; -> 533d09 "%s,line=%d: Input parameters invalid
"
00409e30  91353c21  add      x1, x1, #0xd4f  ; -> 533d4f "init_default_write_func"
00409e34  52806a22  mov      w2, #0x351
00409e38  97fff055  bl       #0x405f8c  ; => 405f8c
00409e3c  a9427bfd  ldp      x29, x30, [sp, #0x20]
00409e40  a9414ff4  ldp      x20, x19, [sp, #0x10]
00409e44  321e03e0  mov      w0, #4
00409e48  a8c357f6  ldp      x22, x21, [sp], #0x30
00409e4c  d65f03c0  ret      
00409e50  a9427bfd  ldp      x29, x30, [sp, #0x20]
00409e54  a9414ff4  ldp      x20, x19, [sp, #0x10]
00409e58  a8c357f6  ldp      x22, x21, [sp], #0x30
00409e5c  17fffed0  b        #0x40999c  ; => 40999c
00409e60  a9bf7bfd  stp      x29, x30, [sp, #-0x10]!
00409e64  910003fd  mov      x29, sp
00409e68  d0000940  adrp     x0, #0x533000
00409e6c  d0000941  adrp     x1, #0x533000
00409e70  91359c00  add      x0, x0, #0xd67  ; -> 533d67 "%s,line=%d: Attention:No Action!
"
00409e74  91362421  add      x1, x1, #0xd89  ; -> 533d89 "default_post_func_no_action"
00409e78  52806e22  mov      w2, #0x371
00409e7c  97fff044  bl       #0x405f8c  ; => 405f8c
00409e80  2a1f03e0  mov      w0, wzr
00409e84  a8c17bfd  ldp      x29, x30, [sp], #0x10
00409e88  d65f03c0  ret      
00409e8c  2a1f03e0  mov      w0, wzr
00409e90  d65f03c0  ret      
00409e94  a9be4ff4  stp      x20, x19, [sp, #-0x20]!
00409e98  a9017bfd  stp      x29, x30, [sp, #0x10]
00409e9c  910043fd  add      x29, sp, #0x10
00409ea0  aa0003f3  mov      x19, x0
00409ea4  97fffb59  bl       #0x408c08  ; => 408c08
00409ea8  b40003e0  cbz      x0, #0x409f24
00409eac  52a12208  mov      w8, #0x9100000
00409eb0  72819688  movk     w8, #0xcb4
00409eb4  3828681f  strb     wzr, [x0, x8]
00409eb8  b4000473  cbz      x19, #0x409f44
00409ebc  3941c668  ldrb     w8, [x19, #0x71]
00409ec0  34000568  cbz      w8, #0x409f6c
00409ec4  b9407663  ldr      w3, [x19, #0x74]
00409ec8  3100047f  cmn      w3, #1
00409ecc  54000620  b.eq     #0x409f90  ; => 409f90
00409ed0  d0000954  adrp     x20, #0x533000
00409ed4  d0000940  adrp     x0, #0x533000
00409ed8  91369694  add      x20, x20, #0xda5  ; -> 533da5 "default_post_write_func"
00409edc  91390800  add      x0, x0, #0xe42  ; -> 533e42 "%s,line=%d: closed write handle,cur_ptr_part_property->write_handle=%d, fsync begin
"
00409ee0  52807582  mov      w2, #0x3ac
00409ee4  aa1403e1  mov      x1, x20
00409ee8  97fff029  bl       #0x405f8c  ; => 405f8c
00409eec  b9407660  ldr      w0, [x19, #0x74]
00409ef0  9403b86a  bl       #0x4f8098  ; => 4f8098
00409ef4  b9407663  ldr      w3, [x19, #0x74]
00409ef8  d0000940  adrp     x0, #0x533000
00409efc  913a5c00  add      x0, x0, #0xe97  ; -> 533e97 "%s,line=%d: closed write handle,cur_ptr_part_property->write_handle=%d , fsync end
"
00409f00  528075c2  mov      w2, #0x3ae
00409f04  aa1403e1  mov      x1, x20
00409f08  97fff021  bl       #0x405f8c  ; => 405f8c
00409f0c  b9407660  ldr      w0, [x19, #0x74]
00409f10  94037666  bl       #0x4e78a8  ; => 4e78a8
00409f14  2a1f03e0  mov      w0, wzr
00409f18  12800008  mov      w8, #-1
00409f1c  b9007668  str      w8, [x19, #0x74]
00409f20  1400001d  b        #0x409f94  ; => 409f94
00409f24  f0000920  adrp     x0, #0x530000
00409f28  d0000941  adrp     x1, #0x533000
00409f2c  91369000  add      x0, x0, #0xda4  ; -> 530da4 "%s,line=%d: NULL == cur_ptr_receiving_buf_property"
00409f30  91369421  add      x1, x1, #0xda5  ; -> 533da5 "default_post_write_func"
00409f34  52807362  mov      w2, #0x39b
00409f38  97fff015  bl       #0x405f8c  ; => 405f8c
00409f3c  321e03e0  mov      w0, #4
00409f40  14000015  b        #0x409f94  ; => 409f94
00409f44  321d03e8  mov      w8, #8
00409f48  f9400103  ldr      x3, [x8]
00409f4c  d0000940  adrp     x0, #0x533000
00409f50  d0000941  adrp     x1, #0x533000
00409f54  9136f400  add      x0, x0, #0xdbd  ; -> 533dbd "%s,line=%d: modulename:%s,NULL == partition_property
"
00409f58  91369421  add      x1, x1, #0xda5  ; -> 533da5 "default_post_write_func"
00409f5c  52807442  mov      w2, #0x3a2
00409f60  97fff00b  bl       #0x405f8c  ; => 405f8c
00409f64  321e03e0  mov      w0, #4
00409f68  1400000b  b        #0x409f94  ; => 409f94
00409f6c  f9400663  ldr      x3, [x19, #8]
00409f70  d0000940  adrp     x0, #0x533000
00409f74  d0000941  adrp     x1, #0x533000
00409f78  9137cc00  add      x0, x0, #0xdf3  ; -> 533df3 "%s,line=%d: modulename:%s,IGNORE_THIS_MODULE == cur_ptr_part_property->ignore
"
00409f7c  91369421  add      x1, x1, #0xda5  ; -> 533da5 "default_post_write_func"
00409f80  528074e2  mov      w2, #0x3a7
00409f84  97fff002  bl       #0x405f8c  ; => 405f8c
00409f88  2a1f03e0  mov      w0, wzr
00409f8c  14000002  b        #0x409f94  ; => 409f94
00409f90  2a1f03e0  mov      w0, wzr
00409f94  a9417bfd  ldp      x29, x30, [sp, #0x10]
00409f98  a8c24ff4  ldp      x20, x19, [sp], #0x20
00409f9c  d65f03c0  ret      
00409fa0  a9be4ff4  stp      x20, x19, [sp, #-0x20]!
00409fa4  a9017bfd  stp      x29, x30, [sp, #0x10]
00409fa8  910043fd  add      x29, sp, #0x10
00409fac  aa0003f3  mov      x19, x0
00409fb0  97fffb16  bl       #0x408c08  ; => 408c08
00409fb4  aa0003f4  mov      x20, x0
00409fb8  b4000333  cbz      x19, #0x40a01c
00409fbc  b4000314  cbz      x20, #0x40a01c
00409fc0  f9400663  ldr      x3, [x19, #8]
00409fc4  d0000940  adrp     x0, #0x533000
00409fc8  d0000941  adrp     x1, #0x533000
00409fcc  913d5800  add      x0, x0, #0xf56  ; -> 533f56 "%s,line=%d: Pre Write %s ...
"
00409fd0  913cf421  add      x1, x1, #0xf3d  ; -> 533f3d "one_write_pre_write_func"
00409fd4  528079a2  mov      w2, #0x3cd
00409fd8  97ffefed  bl       #0x405f8c  ; => 405f8c
00409fdc  3941c668  ldrb     w8, [x19, #0x71]
00409fe0  340002e8  cbz      w8, #0x40a03c
00409fe4  f9400e88  ldr      x8, [x20, #0x18]
00409fe8  52a09009  mov      w9, #0x4800000
00409fec  72800029  movk     w9, #1
00409ff0  b9401908  ldr      w8, [x8, #0x18]
00409ff4  6b09011f  cmp      w8, w9
00409ff8  54000343  b.lo     #0x40a060  ; => 40a060
00409ffc  f9400663  ldr      x3, [x19, #8]
0040a000  b0000940  adrp     x0, #0x533000
0040a004  b0000941  adrp     x1, #0x533000
0040a008  913dd000  add      x0, x0, #0xf74  ; -> 533f74 "%s,line=%d: %s can not update separatly
"
0040a00c  913cf421  add      x1, x1, #0xf3d  ; -> 533f3d "one_write_pre_write_func"
0040a010  52807aa2  mov      w2, #0x3d5
0040a014  97ffefde  bl       #0x405f8c  ; => 405f8c
0040a018  14000007  b        #0x40a034  ; => 40a034
0040a01c  b0000940  adrp     x0, #0x533000
0040a020  b0000941  adrp     x1, #0x533000
0040a024  913bac00  add      x0, x0, #0xeeb  ; -> 533eeb "%s,line=%d: NULL == partition_property || NULL == cur_ptr_receiving_buf_property
"
0040a028  913cf421  add      x1, x1, #0xf3d  ; -> 533f3d "one_write_pre_write_func"
0040a02c  52807922  mov      w2, #0x3c9
0040a030  97ffefd7  bl       #0x405f8c  ; => 405f8c
0040a034  321e03e0  mov      w0, #4
0040a038  1400000b  b        #0x40a064  ; => 40a064
0040a03c  f9400663  ldr      x3, [x19, #8]
0040a040  b0000940  adrp     x0, #0x533000
0040a044  b0000941  adrp     x1, #0x533000
0040a048  91261800  add      x0, x0, #0x986  ; -> 533986 "%s,line=%d: ignore this module,partition_property->current_module_name:%s
"
0040a04c  913cf421  add      x1, x1, #0xf3d  ; -> 533f3d "one_write_pre_write_func"
0040a050  52807a02  mov      w2, #0x3d0
0040a054  97ffefce  bl       #0x405f8c  ; => 405f8c
0040a058  2a1f03e0  mov      w0, wzr
0040a05c  14000002  b        #0x40a064  ; => 40a064
0040a060  2a1f03e0  mov      w0, wzr
0040a064  a9417bfd  ldp      x29, x30, [sp, #0x10]
0040a068  a8c24ff4  ldp      x20, x19, [sp], #0x20
0040a06c  d65f03c0  ret      
0040a070  a9bd57f6  stp      x22, x21, [sp, #-0x30]!
0040a074  a9014ff4  stp      x20, x19, [sp, #0x10]
0040a078  a9027bfd  stp      x29, x30, [sp, #0x20]
0040a07c  910083fd  add      x29, sp, #0x20
0040a080  2a0203f5  mov      w21, w2
0040a084  aa0103f4  mov      x20, x1
0040a088  aa0003f3  mov      x19, x0
0040a08c  97fffadf  bl       #0x408c08  ; => 408c08
0040a090  b40001f3  cbz      x19, #0x40a0cc
0040a094  b40001c0  cbz      x0, #0x40a0cc
0040a098  9100d000  add      x0, x0, #0x34
0040a09c  2a1503e2  mov      w2, w21
0040a0a0  aa1403e1  mov      x1, x20
0040a0a4  94037089  bl       #0x4e62c8  ; => 4e62c8
0040a0a8  f9400663  ldr      x3, [x19, #8]
0040a0ac  d0000940  adrp     x0, #0x534000
0040a0b0  d0000941  adrp     x1, #0x534000
0040a0b4  9101e800  add      x0, x0, #0x7a  ; -> 53407a "%s,line=%d: Write Success : %s
"
0040a0b8  9101a021  add      x1, x1, #0x68  ; -> 534068 "md5rsa_write_func"
0040a0bc  52808362  mov      w2, #0x41b
0040a0c0  97ffefb3  bl       #0x405f8c  ; => 405f8c
0040a0c4  2a1f03e0  mov      w0, wzr
0040a0c8  14000008  b        #0x40a0e8  ; => 40a0e8
0040a0cc  d0000940  adrp     x0, #0x534000
0040a0d0  d0000941  adrp     x1, #0x534000
0040a0d4  91004400  add      x0, x0, #0x11  ; -> 534011 "%s,line=%d:  NULL == cur_ptr_receiving_buf_property || NULL == cur_ptr_part_property 
"
0040a0d8  9101a021  add      x1, x1, #0x68  ; -> 534068 "md5rsa_write_func"
0040a0dc  528082a2  mov      w2, #0x415
0040a0e0  97ffefab  bl       #0x405f8c  ; => 405f8c
0040a0e4  321d03e0  mov      w0, #8
0040a0e8  a9427bfd  ldp      x29, x30, [sp, #0x20]
0040a0ec  a9414ff4  ldp      x20, x19, [sp, #0x10]
0040a0f0  a8c357f6  ldp      x22, x21, [sp], #0x30
0040a0f4  d65f03c0  ret      
0040a0f8  a9bc5ff8  stp      x24, x23, [sp, #-0x40]!
0040a0fc  a90157f6  stp      x22, x21, [sp, #0x10]
0040a100  a9024ff4  stp      x20, x19, [sp, #0x20]
0040a104  a9037bfd  stp      x29, x30, [sp, #0x30]
0040a108  9100c3fd  add      x29, sp, #0x30
0040a10c  d10043ff  sub      sp, sp, #0x10
0040a110  d0000ed7  adrp     x23, #0x5e4000
0040a114  f9444af7  ldr      x23, [x23, #0x890]
0040a118  320c03e0  mov      w0, #0x100000
0040a11c  2a0203f4  mov      w20, w2
0040a120  aa0103f6  mov      x22, x1
0040a124  f94002f7  ldr      x23, [x23]
0040a128  f90007f7  str      x23, [sp, #8]
0040a12c  9403ceb8  bl       #0x4fdc0c  ; => 4fdc0c
0040a130  aa0003f3  mov      x19, x0
0040a134  f90003ff  str      xzr, [sp]
0040a138  97fffab4  bl       #0x408c08  ; => 408c08
0040a13c  aa0003f5  mov      x21, x0
0040a140  d0000940  adrp     x0, #0x534000
0040a144  d0000941  adrp     x1, #0x534000
0040a148  91036c00  add      x0, x0, #0xdb  ; -> 5340db "%s,line=%d: begin pre process partition
"
0040a14c  91041021  add      x1, x1, #0x104  ; -> 534104 "check_pkg_validate_partition"
0040a150  52808962  mov      w2, #0x44b
0040a154  97ffef8e  bl       #0x405f8c  ; => 405f8c
0040a158  b40007d3  cbz      x19, #0x40a250
0040a15c  b40007b5  cbz      x21, #0x40a250
0040a160  b4000976  cbz      x22, #0x40a28c
0040a164  b94032a3  ldr      w3, [x21, #0x30]
0040a168  b9400aa4  ldr      w4, [x21, #8]
0040a16c  b0000940  adrp     x0, #0x533000
0040a170  b0000941  adrp     x1, #0x533000
0040a174  91171000  add      x0, x0, #0x5c4  ; -> 5335c4 "%s,line=%d: crc_mbn_offset = %d,crc0_length=%d
"
0040a178  9117d021  add      x1, x1, #0x5f4  ; -> 5335f4 "crc_mbn_check_32k"
0040a17c  528023c2  mov      w2, #0x11e
0040a180  97ffef83  bl       #0x405f8c  ; => 405f8c
0040a184  b94032a8  ldr      w8, [x21, #0x30]
0040a188  aa1603e0  mov      x0, x22
0040a18c  2a1403e2  mov      w2, w20
0040a190  8b0802a8  add      x8, x21, x8
0040a194  9110d101  add      x1, x8, #0x434
0040a198  97ffeffd  bl       #0x40618c  ; => 40618c
0040a19c  12001c08  and      w8, w0, #0xff
0040a1a0  340006a8  cbz      w8, #0x40a274
0040a1a4  32003be8  mov      w8, #0x7fff
0040a1a8  321f3be9  mov      w9, #0xfffe
0040a1ac  b94032aa  ldr      w10, [x21, #0x30]
0040a1b0  0b080288  add      w8, w20, w8
0040a1b4  0b090289  add      w9, w20, w9
0040a1b8  7100011f  cmp      w8, #0
0040a1bc  1a88b128  csel     w8, w9, w8, lt
0040a1c0  130f7d08  asr      w8, w8, #0xf
0040a1c4  0b080548  add      w8, w10, w8, lsl #1
0040a1c8  93407e82  sxtw     x2, w20
0040a1cc  aa1303e0  mov      x0, x19
0040a1d0  aa1603e1  mov      x1, x22
0040a1d4  b90032a8  str      w8, [x21, #0x30]
0040a1d8  9403703c  bl       #0x4e62c8  ; => 4e62c8
0040a1dc  910003e2  mov      x2, sp
0040a1e0  aa1303e0  mov      x0, x19
0040a1e4  2a1403e1  mov      w1, w20
0040a1e8  940008ae  bl       #0x40c4a0  ; => 40c4a0
0040a1ec  12001c08  and      w8, w0, #0xff
0040a1f0  340005a8  cbz      w8, #0x40a2a4
0040a1f4  aa1303e0  mov      x0, x19
0040a1f8  2a1403e1  mov      w1, w20
0040a1fc  94000d4f  bl       #0x40d738  ; => 40d738
