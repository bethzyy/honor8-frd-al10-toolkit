00406a00  97fffd63  bl       #0x405f8c  ; => 405f8c
00406a04  320003e0  mov      w0, #1
00406a08  17ffffc0  b        #0x406908  ; => 406908
00406a0c  a9bc5ff8  stp      x24, x23, [sp, #-0x40]!
00406a10  a90157f6  stp      x22, x21, [sp, #0x10]
00406a14  a9024ff4  stp      x20, x19, [sp, #0x20]
00406a18  a9037bfd  stp      x29, x30, [sp, #0x30]
00406a1c  9100c3fd  add      x29, sp, #0x30
00406a20  aa0203f6  mov      x22, x2
00406a24  2a0103f7  mov      w23, w1
00406a28  2a0003f8  mov      w24, w0
00406a2c  340003f7  cbz      w23, #0x406aa8
00406a30  f0000940  adrp     x0, #0x531000
00406a34  913f5800  add      x0, x0, #0xfd6  ; -> 531fd6 "/dev/block/mmcblk0"
00406a38  320f83e1  mov      w1, #0x20002
00406a3c  2a1803f5  mov      w21, w24
00406a40  2a1703f4  mov      w20, w23
00406a44  94038b7a  bl       #0x4e982c  ; => 4e982c
00406a48  2a0003f3  mov      w19, w0
00406a4c  37f80333  tbnz     w19, #0x1f, #0x406ab0
00406a50  90000960  adrp     x0, #0x532000
00406a54  90000961  adrp     x1, #0x532000
00406a58  9100dc00  add      x0, x0, #0x37  ; -> 532037 "%s,line=%d: huawei_write_partition_sd_update_packet() open emmc_fd=%d
"
00406a5c  91003c21  add      x1, x1, #0xf  ; -> 53200f "huawei_write_partition_sd_update_packet"
00406a60  528098e2  mov      w2, #0x4c7
00406a64  2a1303e3  mov      w3, w19
00406a68  97fffd49  bl       #0x405f8c  ; => 405f8c
00406a6c  b94002c8  ldr      w8, [x22]
00406a70  52bda4c9  mov      w9, #-0x12da0000
00406a74  729fe749  movk     w9, #0xff3a
00406a78  6b09011f  cmp      w8, w9
00406a7c  540002e1  b.ne     #0x406ad8  ; => 406ad8
00406a80  53097f01  lsr      w1, w24, #9
00406a84  92800002  mov      x2, #-1
00406a88  320003e3  mov      w3, #1
00406a8c  aa1603e0  mov      x0, x22
00406a90  2a1303e4  mov      w4, w19
00406a94  97ffff11  bl       #0x4066d8  ; => 4066d8
00406a98  7100041f  cmp      w0, #1
00406a9c  54000681  b.ne     #0x406b6c  ; => 406b6c
00406aa0  2a1f03f4  mov      w20, wzr
00406aa4  14000049  b        #0x406bc8  ; => 406bc8
00406aa8  320003f4  mov      w20, #1
00406aac  14000049  b        #0x406bd0  ; => 406bd0
00406ab0  f0000940  adrp     x0, #0x531000
00406ab4  90000961  adrp     x1, #0x532000
00406ab8  f0000943  adrp     x3, #0x531000
00406abc  913fa400  add      x0, x0, #0xfe9  ; -> 531fe9 "%s,line=%d: Huawei Unable to open %s
"
00406ac0  91003c21  add      x1, x1, #0xf  ; -> 53200f "huawei_write_partition_sd_update_packet"
00406ac4  913f5863  add      x3, x3, #0xfd6  ; -> 531fd6 "/dev/block/mmcblk0"
00406ac8  52809862  mov      w2, #0x4c3
00406acc  97fffd30  bl       #0x405f8c  ; => 405f8c
00406ad0  2a1f03f4  mov      w20, wzr
00406ad4  1400003f  b        #0x406bd0  ; => 406bd0
00406ad8  90000960  adrp     x0, #0x532000
00406adc  90000961  adrp     x1, #0x532000
00406ae0  9101f800  add      x0, x0, #0x7e  ; -> 53207e "%s,line=%d: huawei_write_partition_sd_update_packet() write begin,offset=%lld,img_file_siz"
00406ae4  91003c21  add      x1, x1, #0xf  ; -> 53200f "huawei_write_partition_sd_update_packet"
00406ae8  52809ae2  mov      w2, #0x4d7
00406aec  aa1503e3  mov      x3, x21
00406af0  aa1403e4  mov      x4, x20
00406af4  97fffd26  bl       #0x405f8c  ; => 405f8c
00406af8  2a1f03e2  mov      w2, wzr
00406afc  2a1303e0  mov      w0, w19
00406b00  aa1503e1  mov      x1, x21
00406b04  9403c59b  bl       #0x4f8170  ; => 4f8170
00406b08  aa0003e8  mov      x8, x0
00406b0c  b7f804c8  tbnz     x8, #0x3f, #0x406ba4
00406b10  eb15011f  cmp      x8, x21
00406b14  54000481  b.ne     #0x406ba4  ; => 406ba4
00406b18  90000960  adrp     x0, #0x532000
00406b1c  90000961  adrp     x1, #0x532000
00406b20  9104a400  add      x0, x0, #0x129  ; -> 532129 "%s,line=%d: huawei_write_partition_sd_update_packet() write begin 1,offset=%lld,img_file_s"
00406b24  91003c21  add      x1, x1, #0xf  ; -> 53200f "huawei_write_partition_sd_update_packet"
00406b28  52809be2  mov      w2, #0x4df
00406b2c  aa1503e3  mov      x3, x21
00406b30  aa1403e4  mov      x4, x20
00406b34  97fffd16  bl       #0x405f8c  ; => 405f8c
00406b38  2a1303e0  mov      w0, w19
00406b3c  aa1603e1  mov      x1, x22
00406b40  2a1703e2  mov      w2, w23
00406b44  940007b9  bl       #0x408a28  ; => 408a28
00406b48  34000140  cbz      w0, #0x406b70
00406b4c  90000960  adrp     x0, #0x532000
00406b50  90000961  adrp     x1, #0x532000
00406b54  91063400  add      x0, x0, #0x18d  ; -> 53218d "%s,line=%d: Huawei ErrorA reading 0x%llx bytes < 0x%llx
"
00406b58  91003c21  add      x1, x1, #0xf  ; -> 53200f "huawei_write_partition_sd_update_packet"
00406b5c  52809cc2  mov      w2, #0x4e6
00406b60  aa1503e3  mov      x3, x21
00406b64  aa1403e4  mov      x4, x20
00406b68  14000016  b        #0x406bc0  ; => 406bc0
00406b6c  93407c15  sxtw     x21, w0
00406b70  90000960  adrp     x0, #0x532000
00406b74  90000961  adrp     x1, #0x532000
00406b78  91071800  add      x0, x0, #0x1c6  ; -> 5321c6 "%s,line=%d: success write image to emmc,ret=%lld,img_file_size=%lld
"
00406b7c  91003c21  add      x1, x1, #0xf  ; -> 53200f "huawei_write_partition_sd_update_packet"
00406b80  52809d82  mov      w2, #0x4ec
00406b84  aa1503e3  mov      x3, x21
00406b88  aa1403e4  mov      x4, x20
00406b8c  97fffd00  bl       #0x405f8c  ; => 405f8c
00406b90  9403c5c6  bl       #0x4f82a8  ; => 4f82a8
00406b94  2a1303e0  mov      w0, w19
00406b98  9403c540  bl       #0x4f8098  ; => 4f8098
00406b9c  320003f4  mov      w20, #1
00406ba0  1400000a  b        #0x406bc8  ; => 406bc8
00406ba4  90000960  adrp     x0, #0x532000
00406ba8  90000961  adrp     x1, #0x532000
00406bac  91038000  add      x0, x0, #0xe0  ; -> 5320e0 "%s,line=%d: Huawei ErrorA seeking 0x%llx bytes in partition. ret=0x%llx
"
00406bb0  91003c21  add      x1, x1, #0xf  ; -> 53200f "huawei_write_partition_sd_update_packet"
00406bb4  52809b82  mov      w2, #0x4dc
00406bb8  aa1503e3  mov      x3, x21
00406bbc  aa0803e4  mov      x4, x8
00406bc0  97fffcf3  bl       #0x405f8c  ; => 405f8c
00406bc4  2a1f03f4  mov      w20, wzr
00406bc8  2a1303e0  mov      w0, w19
00406bcc  94038337  bl       #0x4e78a8  ; => 4e78a8
00406bd0  2a1403e0  mov      w0, w20
00406bd4  a9437bfd  ldp      x29, x30, [sp, #0x30]
00406bd8  a9424ff4  ldp      x20, x19, [sp, #0x20]
00406bdc  a94157f6  ldp      x22, x21, [sp, #0x10]
00406be0  a8c45ff8  ldp      x24, x23, [sp], #0x40
00406be4  d65f03c0  ret      
00406be8  a9bc5ff8  stp      x24, x23, [sp, #-0x40]!
00406bec  a90157f6  stp      x22, x21, [sp, #0x10]
00406bf0  a9024ff4  stp      x20, x19, [sp, #0x20]
00406bf4  a9037bfd  stp      x29, x30, [sp, #0x30]
00406bf8  9100c3fd  add      x29, sp, #0x30
00406bfc  d100c3ff  sub      sp, sp, #0x30
00406c00  d0000ef5  adrp     x21, #0x5e4000
00406c04  f9444ab5  ldr      x21, [x21, #0x890]
00406c08  910093e0  add      x0, sp, #0x24
00406c0c  f94002b5  ldr      x21, [x21]
00406c10  f90017f5  str      x21, [sp, #0x28]
00406c14  29047fff  stp      wzr, wzr, [sp, #0x20]
00406c18  a9017fff  stp      xzr, xzr, [sp, #0x10]
00406c1c  94001238  bl       #0x40b4fc  ; => 40b4fc
00406c20  aa0003f3  mov      x19, x0
00406c24  f90007ff  str      xzr, [sp, #8]
00406c28  b4000273  cbz      x19, #0x406c74
00406c2c  90000960  adrp     x0, #0x532000
00406c30  90000961  adrp     x1, #0x532000
00406c34  91092400  add      x0, x0, #0x249  ; -> 532249 "%s,line=%d: begin
"
00406c38  9108d821  add      x1, x1, #0x236  ; -> 532236 "get_partition_info"
00406c3c  5280a8a2  mov      w2, #0x545
00406c40  97fffcd3  bl       #0x405f8c  ; => 405f8c
00406c44  94005c53  bl       #0x41dd90  ; => 41dd90
00406c48  12001c08  and      w8, w0, #0xff
00406c4c  34000228  cbz      w8, #0x406c90
00406c50  94006030  bl       #0x41ed10  ; => 41ed10
00406c54  12001c08  and      w8, w0, #0xff
00406c58  350002e8  cbnz     w8, #0x406cb4
00406c5c  90000960  adrp     x0, #0x532000
00406c60  90000961  adrp     x1, #0x532000
00406c64  910a1c00  add      x0, x0, #0x287  ; -> 532287 "%s,line=%d: ufs ptable_init_to_ram error
"
00406c68  9108d821  add      x1, x1, #0x236  ; -> 532236 "get_partition_info"
00406c6c  5280aa42  mov      w2, #0x552
00406c70  14000010  b        #0x406cb0  ; => 406cb0
00406c74  90000960  adrp     x0, #0x532000
00406c78  90000961  adrp     x1, #0x532000
00406c7c  91082c00  add      x0, x0, #0x20b  ; -> 53220b "%s,line=%d: NULL == partition_process_ptr
"
00406c80  9108d821  add      x1, x1, #0x236  ; -> 532236 "get_partition_info"
00406c84  5280a842  mov      w2, #0x542
00406c88  97fffcc1  bl       #0x405f8c  ; => 405f8c
00406c8c  14000072  b        #0x406e54  ; => 406e54
00406c90  9400176a  bl       #0x40ca38  ; => 40ca38
00406c94  12001c08  and      w8, w0, #0xff
00406c98  350000e8  cbnz     w8, #0x406cb4
00406c9c  90000960  adrp     x0, #0x532000
00406ca0  90000961  adrp     x1, #0x532000
00406ca4  91097000  add      x0, x0, #0x25c  ; -> 53225c "%s,line=%d: emmc ptable_init_to_ram error
"
00406ca8  9108d821  add      x1, x1, #0x236  ; -> 532236 "get_partition_info"
00406cac  5280a962  mov      w2, #0x54b
00406cb0  97fffcb7  bl       #0x405f8c  ; => 405f8c
00406cb4  90000974  adrp     x20, #0x532000
00406cb8  90000960  adrp     x0, #0x532000
00406cbc  9108da94  add      x20, x20, #0x236  ; -> 532236 "get_partition_info"
00406cc0  910ac400  add      x0, x0, #0x2b1  ; -> 5322b1 "%s,line=%d: end
"
00406cc4  5280aae2  mov      w2, #0x557
00406cc8  aa1403e1  mov      x1, x20
00406ccc  97fffcb0  bl       #0x405f8c  ; => 405f8c
00406cd0  94001b62  bl       #0x40da58  ; => 40da58
00406cd4  90000960  adrp     x0, #0x532000
00406cd8  910b0800  add      x0, x0, #0x2c2  ; -> 5322c2 "%s,line=%d: in common partition,Contains in source code:
"
00406cdc  5280ab62  mov      w2, #0x55b
00406ce0  aa1403e1  mov      x1, x20
00406ce4  97fffcaa  bl       #0x405f8c  ; => 405f8c
00406ce8  b94027e8  ldr      w8, [sp, #0x24]
00406cec  7100051f  cmp      w8, #1
00406cf0  540003ab  b.lt     #0x406d64  ; => 406d64
00406cf4  9101e277  add      x23, x19, #0x78
00406cf8  90000973  adrp     x19, #0x532000
00406cfc  90000974  adrp     x20, #0x532000
00406d00  aa1f03f6  mov      x22, xzr
00406d04  320003f8  mov      w24, #1
00406d08  910bf273  add      x19, x19, #0x2fc  ; -> 5322fc "%s,line=%d: startaddress=0x%.8llX,size=0x%.8llX : %s
"
00406d0c  9108da94  add      x20, x20, #0x236  ; -> 532236 "get_partition_info"
00406d10  f85902e0  ldur     x0, [x23, #-0x70]
00406d14  910063e1  add      x1, sp, #0x18
00406d18  910043e2  add      x2, sp, #0x10
00406d1c  94001928  bl       #0x40d1bc  ; => 40d1bc
00406d20  f9400fe3  ldr      x3, [sp, #0x18]
00406d24  b100047f  cmn      x3, #1
00406d28  54000140  b.eq     #0x406d50  ; => 406d50
00406d2c  f81d82e3  stur     x3, [x23, #-0x28]
00406d30  f9400be4  ldr      x4, [sp, #0x10]
00406d34  f85902e5  ldur     x5, [x23, #-0x70]
00406d38  5280ae82  mov      w2, #0x574
00406d3c  aa1303e0  mov      x0, x19
00406d40  aa1403e1  mov      x1, x20
00406d44  f90002e4  str      x4, [x23]
00406d48  381f82f8  sturb    w24, [x23, #-8]
00406d4c  97fffc90  bl       #0x405f8c  ; => 405f8c
00406d50  b98027e8  ldrsw    x8, [sp, #0x24]
00406d54  910006d6  add      x22, x22, #1
00406d58  910222f7  add      x23, x23, #0x88
00406d5c  eb0802df  cmp      x22, x8
00406d60  54fffd8b  b.lt     #0x406d10  ; => 406d10
00406d64  910023e0  add      x0, sp, #8
00406d68  910083e1  add      x1, sp, #0x20
00406d6c  940012b4  bl       #0x40b83c  ; => 40b83c
00406d70  12001c08  and      w8, w0, #0xff
00406d74  34000648  cbz      w8, #0x406e3c
00406d78  90000960  adrp     x0, #0x532000
00406d7c  90000961  adrp     x1, #0x532000
00406d80  910dc400  add      x0, x0, #0x371  ; -> 532371 "%s,line=%d: in special partition,Contains in source code:
"
00406d84  9108d821  add      x1, x1, #0x236  ; -> 532236 "get_partition_info"
00406d88  5280b022  mov      w2, #0x581
00406d8c  97fffc80  bl       #0x405f8c  ; => 405f8c
00406d90  b94023e8  ldr      w8, [sp, #0x20]
00406d94  7100051f  cmp      w8, #1
00406d98  540005eb  b.lt     #0x406e54  ; => 406e54
00406d9c  90000973  adrp     x19, #0x532000
00406da0  90000974  adrp     x20, #0x532000
00406da4  aa1f03f6  mov      x22, xzr
00406da8  aa1f03f7  mov      x23, xzr
00406dac  320003f8  mov      w24, #1
00406db0  910bf273  add      x19, x19, #0x2fc  ; -> 5322fc "%s,line=%d: startaddress=0x%.8llX,size=0x%.8llX : %s
"
00406db4  9108da94  add      x20, x20, #0x236  ; -> 532236 "get_partition_info"
00406db8  f94007e8  ldr      x8, [sp, #8]
00406dbc  910063e1  add      x1, sp, #0x18
00406dc0  910043e2  add      x2, sp, #0x10
00406dc4  8b160108  add      x8, x8, x22
00406dc8  f9400500  ldr      x0, [x8, #8]
00406dcc  940018fc  bl       #0x40d1bc  ; => 40d1bc
00406dd0  f9400fe8  ldr      x8, [sp, #0x18]
00406dd4  b100051f  cmn      x8, #1
00406dd8  54000260  b.eq     #0x406e24  ; => 406e24
00406ddc  f94007e9  ldr      x9, [sp, #8]
00406de0  5280b342  mov      w2, #0x59a
00406de4  aa1303e0  mov      x0, x19
00406de8  aa1403e1  mov      x1, x20
00406dec  8b160129  add      x9, x9, x22
00406df0  f9002928  str      x8, [x9, #0x50]
00406df4  a940a7e8  ldp      x8, x9, [sp, #8]
00406df8  8b160108  add      x8, x8, x22
00406dfc  f9003d09  str      x9, [x8, #0x78]
00406e00  f94007e8  ldr      x8, [sp, #8]
00406e04  8b160108  add      x8, x8, x22
00406e08  3901c118  strb     w24, [x8, #0x70]
00406e0c  f94007e8  ldr      x8, [sp, #8]
00406e10  8b160108  add      x8, x8, x22
00406e14  f9402903  ldr      x3, [x8, #0x50]
00406e18  f9403d04  ldr      x4, [x8, #0x78]
00406e1c  f9400505  ldr      x5, [x8, #8]
00406e20  97fffc5b  bl       #0x405f8c  ; => 405f8c
00406e24  b98023e8  ldrsw    x8, [sp, #0x20]
00406e28  910006f7  add      x23, x23, #1
00406e2c  910222d6  add      x22, x22, #0x88
00406e30  eb0802ff  cmp      x23, x8
00406e34  54fffc2b  b.lt     #0x406db8  ; => 406db8
00406e38  14000007  b        #0x406e54  ; => 406e54
00406e3c  90000960  adrp     x0, #0x532000
00406e40  90000961  adrp     x1, #0x532000
00406e44  910cc800  add      x0, x0, #0x332  ; -> 532332 "%s,line=%d: get_platform_special_partition_process_table FAIL
"
00406e48  9108d821  add      x1, x1, #0x236  ; -> 532236 "get_partition_info"
00406e4c  5280af82  mov      w2, #0x57c
00406e50  97fffc4f  bl       #0x405f8c  ; => 405f8c
00406e54  f94017e8  ldr      x8, [sp, #0x28]
00406e58  cb0802a8  sub      x8, x21, x8
00406e5c  b50000e8  cbnz     x8, #0x406e78
00406e60  d100c3bf  sub      sp, x29, #0x30
00406e64  a9437bfd  ldp      x29, x30, [sp, #0x30]
00406e68  a9424ff4  ldp      x20, x19, [sp, #0x20]
00406e6c  a94157f6  ldp      x22, x21, [sp, #0x10]
00406e70  a8c45ff8  ldp      x24, x23, [sp], #0x40
00406e74  d65f03c0  ret      
00406e78  9403c3ed  bl       #0x4f7e2c  ; => 4f7e2c
00406e7c  a9bb67fa  stp      x26, x25, [sp, #-0x50]!
00406e80  a9015ff8  stp      x24, x23, [sp, #0x10]
00406e84  a90257f6  stp      x22, x21, [sp, #0x20]
00406e88  a9034ff4  stp      x20, x19, [sp, #0x30]
00406e8c  a9047bfd  stp      x29, x30, [sp, #0x40]
00406e90  910103fd  add      x29, sp, #0x40
00406e94  d100c3ff  sub      sp, sp, #0x30
00406e98  d0000ef6  adrp     x22, #0x5e4000
00406e9c  f9444ad6  ldr      x22, [x22, #0x890]
00406ea0  aa0003f5  mov      x21, x0
00406ea4  910093e0  add      x0, sp, #0x24
00406ea8  2a0103f3  mov      w19, w1
00406eac  f94002d6  ldr      x22, [x22]
00406eb0  f90017f6  str      x22, [sp, #0x28]
00406eb4  b90027ff  str      wzr, [sp, #0x24]
00406eb8  a9017fff  stp      xzr, xzr, [sp, #0x10]
00406ebc  94001190  bl       #0x40b4fc  ; => 40b4fc
00406ec0  aa0003f4  mov      x20, x0
00406ec4  f90007ff  str      xzr, [sp, #8]
00406ec8  b90007ff  str      wzr, [sp, #4]
00406ecc  b4000bd4  cbz      x20, #0x407044
00406ed0  aa1503e0  mov      x0, x21
00406ed4  2a1303e1  mov      w1, w19
00406ed8  940017d8  bl       #0x40ce38  ; => 40ce38
00406edc  12001c08  and      w8, w0, #0xff
00406ee0  34000be8  cbz      w8, #0x40705c
00406ee4  b94027e8  ldr      w8, [sp, #0x24]
00406ee8  7100051f  cmp      w8, #1
00406eec  540004ab  b.lt     #0x406f80  ; => 406f80
00406ef0  9101e298  add      x24, x20, #0x78
00406ef4  90000973  adrp     x19, #0x532000
00406ef8  90000974  adrp     x20, #0x532000
00406efc  90000975  adrp     x21, #0x532000
00406f00  aa1f03f7  mov      x23, xzr
00406f04  9110aa73  add      x19, x19, #0x42a  ; -> 53242a "%s,line=%d: ptable_get_start_address() failed
"
00406f08  910eb294  add      x20, x20, #0x3ac  ; -> 5323ac "load_partitioninfo_to_table_from_ram"
00406f0c  320003f9  mov      w25, #1
00406f10  910bf2b5  add      x21, x21, #0x2fc  ; -> 5322fc "%s,line=%d: startaddress=0x%.8llX,size=0x%.8llX : %s
"
00406f14  f8590300  ldur     x0, [x24, #-0x70]
00406f18  910063e1  add      x1, sp, #0x18
00406f1c  910043e2  add      x2, sp, #0x10
00406f20  940018a7  bl       #0x40d1bc  ; => 40d1bc
00406f24  12001c08  and      w8, w0, #0xff
00406f28  350000a8  cbnz     w8, #0x406f3c
00406f2c  5280b9e2  mov      w2, #0x5cf
00406f30  aa1303e0  mov      x0, x19
00406f34  aa1403e1  mov      x1, x20
00406f38  97fffc15  bl       #0x405f8c  ; => 405f8c
00406f3c  f9400fe3  ldr      x3, [sp, #0x18]
00406f40  b100047f  cmn      x3, #1
00406f44  54000140  b.eq     #0x406f6c  ; => 406f6c
00406f48  f81d8303  stur     x3, [x24, #-0x28]
00406f4c  f9400be4  ldr      x4, [sp, #0x10]
00406f50  f8590305  ldur     x5, [x24, #-0x70]
00406f54  5280bba2  mov      w2, #0x5dd
00406f58  aa1503e0  mov      x0, x21
00406f5c  aa1403e1  mov      x1, x20
00406f60  f9000304  str      x4, [x24]
00406f64  381f8319  sturb    w25, [x24, #-8]
00406f68  97fffc09  bl       #0x405f8c  ; => 405f8c
00406f6c  b98027e8  ldrsw    x8, [sp, #0x24]
00406f70  910006f7  add      x23, x23, #1
00406f74  91022318  add      x24, x24, #0x88
00406f78  eb0802ff  cmp      x23, x8
00406f7c  54fffccb  b.lt     #0x406f14  ; => 406f14
00406f80  910023e0  add      x0, sp, #8
00406f84  910013e1  add      x1, sp, #4
00406f88  9400122d  bl       #0x40b83c  ; => 40b83c
00406f8c  12001c08  and      w8, w0, #0xff
00406f90  34000728  cbz      w8, #0x407074
00406f94  b94007e8  ldr      w8, [sp, #4]
00406f98  320003f3  mov      w19, #1
00406f9c  7100011f  cmp      w8, #0
00406fa0  5400078d  b.le     #0x407090  ; => 407090
00406fa4  90000974  adrp     x20, #0x532000
00406fa8  90000975  adrp     x21, #0x532000
00406fac  aa1f03f7  mov      x23, xzr
00406fb0  aa1f03f8  mov      x24, xzr
00406fb4  910bf294  add      x20, x20, #0x2fc  ; -> 5322fc "%s,line=%d: startaddress=0x%.8llX,size=0x%.8llX : %s
"
00406fb8  910eb2b5  add      x21, x21, #0x3ac  ; -> 5323ac "load_partitioninfo_to_table_from_ram"
00406fbc  f94007e8  ldr      x8, [sp, #8]
00406fc0  910063e1  add      x1, sp, #0x18
00406fc4  910043e2  add      x2, sp, #0x10
00406fc8  8b170108  add      x8, x8, x23
00406fcc  f9400500  ldr      x0, [x8, #8]
00406fd0  9400187b  bl       #0x40d1bc  ; => 40d1bc
00406fd4  f9400fe8  ldr      x8, [sp, #0x18]
00406fd8  b100051f  cmn      x8, #1
00406fdc  54000260  b.eq     #0x407028  ; => 407028
00406fe0  f94007e9  ldr      x9, [sp, #8]
00406fe4  5280bf82  mov      w2, #0x5fc
00406fe8  aa1403e0  mov      x0, x20
00406fec  aa1503e1  mov      x1, x21
00406ff0  8b170129  add      x9, x9, x23
00406ff4  f9002928  str      x8, [x9, #0x50]
00406ff8  a940a7e8  ldp      x8, x9, [sp, #8]
00406ffc  8b170108  add      x8, x8, x23
00407000  f9003d09  str      x9, [x8, #0x78]
00407004  f94007e8  ldr      x8, [sp, #8]
00407008  8b170108  add      x8, x8, x23
0040700c  3901c113  strb     w19, [x8, #0x70]
00407010  f94007e8  ldr      x8, [sp, #8]
00407014  8b170108  add      x8, x8, x23
00407018  f9402903  ldr      x3, [x8, #0x50]
0040701c  f9403d04  ldr      x4, [x8, #0x78]
00407020  f9400505  ldr      x5, [x8, #8]
00407024  97fffbda  bl       #0x405f8c  ; => 405f8c
00407028  b98007e8  ldrsw    x8, [sp, #4]
0040702c  91000718  add      x24, x24, #1
00407030  910222f7  add      x23, x23, #0x88
00407034  eb08031f  cmp      x24, x8
00407038  54fffc2b  b.lt     #0x406fbc  ; => 406fbc
0040703c  320003f3  mov      w19, #1
00407040  14000014  b        #0x407090  ; => 407090
00407044  f0000940  adrp     x0, #0x532000
00407048  f0000941  adrp     x1, #0x532000
0040704c  91082c00  add      x0, x0, #0x20b  ; -> 53220b "%s,line=%d: NULL == partition_process_ptr
"
00407050  910eb021  add      x1, x1, #0x3ac  ; -> 5323ac "load_partitioninfo_to_table_from_ram"
00407054  5280b7e2  mov      w2, #0x5bf
00407058  1400000c  b        #0x407088  ; => 407088
0040705c  f0000940  adrp     x0, #0x532000
00407060  f0000941  adrp     x1, #0x532000
00407064  910f4400  add      x0, x0, #0x3d1  ; -> 5323d1 "%s,line=%d: FALSE == get_partitioninfo_from_ram( partition_data , partition_data_size )
"
00407068  910eb021  add      x1, x1, #0x3ac  ; -> 5323ac "load_partitioninfo_to_table_from_ram"
0040706c  5280b882  mov      w2, #0x5c4
00407070  14000006  b        #0x407088  ; => 407088
00407074  f0000940  adrp     x0, #0x532000
00407078  f0000941  adrp     x1, #0x532000
0040707c  910cc800  add      x0, x0, #0x332  ; -> 532332 "%s,line=%d: get_platform_special_partition_process_table FAIL
"
00407080  910eb021  add      x1, x1, #0x3ac  ; -> 5323ac "load_partitioninfo_to_table_from_ram"
00407084  5280bc62  mov      w2, #0x5e3
00407088  97fffbc1  bl       #0x405f8c  ; => 405f8c
0040708c  2a1f03f3  mov      w19, wzr
00407090  f94017e8  ldr      x8, [sp, #0x28]
00407094  cb0802c8  sub      x8, x22, x8
00407098  b5000128  cbnz     x8, #0x4070bc
0040709c  2a1303e0  mov      w0, w19
004070a0  d10103bf  sub      sp, x29, #0x40
004070a4  a9447bfd  ldp      x29, x30, [sp, #0x40]
004070a8  a9434ff4  ldp      x20, x19, [sp, #0x30]
004070ac  a94257f6  ldp      x22, x21, [sp, #0x20]
004070b0  a9415ff8  ldp      x24, x23, [sp, #0x10]
004070b4  a8c567fa  ldp      x26, x25, [sp], #0x50
004070b8  d65f03c0  ret      
004070bc  9403c35c  bl       #0x4f7e2c  ; => 4f7e2c
004070c0  a9bc5ff8  stp      x24, x23, [sp, #-0x40]!
004070c4  a90157f6  stp      x22, x21, [sp, #0x10]
004070c8  a9024ff4  stp      x20, x19, [sp, #0x20]
004070cc  a9037bfd  stp      x29, x30, [sp, #0x30]
004070d0  9100c3fd  add      x29, sp, #0x30
004070d4  d11103ff  sub      sp, sp, #0x440
004070d8  b0000ef6  adrp     x22, #0x5e4000
004070dc  f9444ad6  ldr      x22, [x22, #0x890]
004070e0  2a0203f3  mov      w19, w2
004070e4  aa0103f4  mov      x20, x1
004070e8  aa0003f5  mov      x21, x0
004070ec  f94002d6  ldr      x22, [x22]
004070f0  2a1f03e0  mov      w0, wzr
004070f4  910003f7  mov      x23, sp
004070f8  f90002f6  str      x22, [x23]
004070fc  79001fff  strh     wzr, [sp, #0xe]
00407100  b4000955  cbz      x21, #0x407228
00407104  b4000934  cbz      x20, #0x407228
00407108  34000913  cbz      w19, #0x407228
0040710c  9100c3e0  add      x0, sp, #0x30
00407110  321803e2  mov      w2, #0x100
00407114  2a1f03e1  mov      w1, wzr
00407118  94037daa  bl       #0x4e67c0  ; => 4e67c0
0040711c  b0000ee1  adrp     x1, #0x5e4000
00407120  f9447021  ldr      x1, [x1, #0x8e0]
00407124  9104c3e0  add      x0, sp, #0x130
00407128  52806102  mov      w2, #0x308
0040712c  94037c67  bl       #0x4e62c8  ; => 4e62c8
00407130  321803e1  mov      w1, #0x100
00407134  9100c3e2  add      x2, sp, #0x30
00407138  91003be3  add      x3, sp, #0xe
0040713c  9104c3e4  add      x4, sp, #0x130
00407140  aa1503e0  mov      x0, x21
00407144  94006c21  bl       #0x4221c8  ; => 4221c8
00407148  12003c08  and      w8, w0, #0xffff
0040714c  340000e8  cbz      w8, #0x407168
00407150  f0000940  adrp     x0, #0x532000
00407154  f0000941  adrp     x1, #0x532000
00407158  9111a000  add      x0, x0, #0x468  ; -> 532468 "%s,line=%d: rsa_public_decrypt() error!
"
0040715c  91116421  add      x1, x1, #0x459  ; -> 532459 "sec_md5_verify"
00407160  5280cb42  mov      w2, #0x65a
00407164  1400002f  b        #0x407220  ; => 407220
00407168  910043e2  add      x2, sp, #0x10
0040716c  aa1403e0  mov      x0, x20
00407170  2a1303e1  mov      w1, w19
00407174  a9027fff  stp      xzr, xzr, [sp, #0x20]
00407178  a9017fff  stp      xzr, xzr, [sp, #0x10]
0040717c  910043f5  add      x21, sp, #0x10
00407180  94002fb9  bl       #0x413064  ; => 413064
00407184  f0000940  adrp     x0, #0x532000
00407188  f0000941  adrp     x1, #0x532000
0040718c  91124400  add      x0, x0, #0x491  ; -> 532491 "%s,line=%d: in_ver_sha256(%d):
"
00407190  91116421  add      x1, x1, #0x459  ; -> 532459 "sec_md5_verify"
00407194  5280cce2  mov      w2, #0x667
00407198  321b03e3  mov      w3, #0x20
0040719c  97fffb7c  bl       #0x405f8c  ; => 405f8c
004071a0  f0000940  adrp     x0, #0x532000
004071a4  f0000941  adrp     x1, #0x532000
004071a8  91170800  add      x0, x0, #0x5c2  ; -> 5325c2 "%s,line=%d: length:%d
"
004071ac  91176421  add      x1, x1, #0x5d9  ; -> 5325d9 "print_hex"
004071b0  5280df22  mov      w2, #0x6f9
004071b4  321b03e3  mov      w3, #0x20
004071b8  97fffb75  bl       #0x405f8c  ; => 405f8c
004071bc  f0000953  adrp     x19, #0x532000
004071c0  aa1f03f4  mov      x20, xzr
004071c4  91178e73  add      x19, x19, #0x5e3  ; -> 5325e3 "%.2X "
004071c8  92400e88  and      x8, x20, #0xf
004071cc  b5000068  cbnz     x8, #0x4071d8
004071d0  52800140  mov      w0, #0xa
004071d4  9403a2b6  bl       #0x4efcac  ; => 4efcac
004071d8  38746aa1  ldrb     w1, [x21, x20]
004071dc  aa1303e0  mov      x0, x19
004071e0  9403a242  bl       #0x4efae8  ; => 4efae8
004071e4  91000694  add      x20, x20, #1
004071e8  f100829f  cmp      x20, #0x20
004071ec  54fffee1  b.ne     #0x4071c8  ; => 4071c8
004071f0  52800140  mov      w0, #0xa
004071f4  9403a2ae  bl       #0x4efcac  ; => 4efcac
004071f8  9100c3e0  add      x0, sp, #0x30
004071fc  910043e1  add      x1, sp, #0x10
00407200  321b03e2  mov      w2, #0x20
00407204  94037bef  bl       #0x4e61c0  ; => 4e61c0
00407208  34000220  cbz      w0, #0x40724c
0040720c  f0000940  adrp     x0, #0x532000
00407210  f0000941  adrp     x1, #0x532000
00407214  9112c400  add      x0, x0, #0x4b1  ; -> 5324b1 "%s,line=%d: sha256 error!
"
00407218  91116421  add      x1, x1, #0x459  ; -> 532459 "sec_md5_verify"
0040721c  5280ce02  mov      w2, #0x670
00407220  97fffb5b  bl       #0x405f8c  ; => 405f8c
00407224  2a1f03e0  mov      w0, wzr
00407228  f94002e8  ldr      x8, [x23]
0040722c  cb0802c8  sub      x8, x22, x8
00407230  b5000128  cbnz     x8, #0x407254
00407234  d100c3bf  sub      sp, x29, #0x30
00407238  a9437bfd  ldp      x29, x30, [sp, #0x30]
0040723c  a9424ff4  ldp      x20, x19, [sp, #0x20]
00407240  a94157f6  ldp      x22, x21, [sp, #0x10]
00407244  a8c45ff8  ldp      x24, x23, [sp], #0x40
00407248  d65f03c0  ret      
0040724c  320003e0  mov      w0, #1
00407250  17fffff6  b        #0x407228  ; => 407228
00407254  9403c2f6  bl       #0x4f7e2c  ; => 4f7e2c
00407258  a9bd57f6  stp      x22, x21, [sp, #-0x30]!
0040725c  a9014ff4  stp      x20, x19, [sp, #0x10]
00407260  a9027bfd  stp      x29, x30, [sp, #0x20]
00407264  910083fd  add      x29, sp, #0x20
00407268  d100c3ff  sub      sp, sp, #0x30
0040726c  b0000ef6  adrp     x22, #0x5e4000
00407270  f9444ad6  ldr      x22, [x22, #0x890]
00407274  aa0103f5  mov      x21, x1
00407278  2a0003f3  mov      w19, w0
0040727c  f0000940  adrp     x0, #0x532000
00407280  f94002d6  ldr      x22, [x22]
00407284  f0000941  adrp     x1, #0x532000
00407288  2a0203f4  mov      w20, w2
0040728c  9118f400  add      x0, x0, #0x63d  ; -> 53263d "%s,line=%d: SDLOG: we are going to write main_ver.txt into oeminfo =%s
"
00407290  911a1421  add      x1, x1, #0x685  ; -> 532685 "sec_dld_update_main_ver"
00407294  52810802  mov      w2, #0x840
00407298  aa1503e3  mov      x3, x21
0040729c  f90017f6  str      x22, [sp, #0x28]
004072a0  a901ffff  stp      xzr, xzr, [sp, #0x18]
004072a4  a900ffff  stp      xzr, xzr, [sp, #8]
004072a8  97fffb39  bl       #0x405f8c  ; => 405f8c
004072ac  7101029f  cmp      w20, #0x40
004072b0  54000069  b.ls     #0x4072bc  ; => 4072bc
004072b4  321a03f4  mov      w20, #0x40
004072b8  14000002  b        #0x4072c0  ; => 4072c0
004072bc  34000314  cbz      w20, #0x40731c
004072c0  910023e2  add      x2, sp, #8
004072c4  aa1503e0  mov      x0, x21
004072c8  2a1403e1  mov      w1, w20
004072cc  94002f66  bl       #0x413064  ; => 413064
004072d0  321b03e1  mov      w1, #0x20
004072d4  910023e2  add      x2, sp, #8
004072d8  2a1303e0  mov      w0, w19
004072dc  9400b8d4  bl       #0x43562c  ; => 43562c
004072e0  340000e0  cbz      w0, #0x4072fc
004072e4  f0000940  adrp     x0, #0x532000
004072e8  f0000941  adrp     x1, #0x532000
004072ec  911b8400  add      x0, x0, #0x6e1  ; -> 5326e1 "%s,line=%d: SDLOG: we are going to write main_ver.txt into oeminfo program fail.
"
004072f0  911a1421  add      x1, x1, #0x685  ; -> 532685 "sec_dld_update_main_ver"
004072f4  52810a82  mov      w2, #0x854
004072f8  1400000e  b        #0x407330  ; => 407330
004072fc  f0000940  adrp     x0, #0x532000
00407300  f0000941  adrp     x1, #0x532000
00407304  911ccc00  add      x0, x0, #0x733  ; -> 532733 "%s,line=%d: SDLOG: we are going to write main_ver.txt into oeminfo finalize success.
"
00407308  911a1421  add      x1, x1, #0x685  ; -> 532685 "sec_dld_update_main_ver"
0040730c  52810ae2  mov      w2, #0x857
00407310  97fffb1f  bl       #0x405f8c  ; => 405f8c
00407314  320003e0  mov      w0, #1
00407318  14000008  b        #0x407338  ; => 407338
0040731c  f0000940  adrp     x0, #0x532000
00407320  f0000941  adrp     x1, #0x532000
00407324  911a7400  add      x0, x0, #0x69d  ; -> 53269d "%s,line=%d: SDLOG: we are going to write main_ver.txt len =0 fail.
"
00407328  911a1421  add      x1, x1, #0x685  ; -> 532685 "sec_dld_update_main_ver"
0040732c  52810902  mov      w2, #0x848
