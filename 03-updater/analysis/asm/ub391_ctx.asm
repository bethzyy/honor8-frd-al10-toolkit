00408c00  2a1f03e0  mov      w0, wzr
00408c04  17fffffb  b        #0x408bf0  ; => 408bf0
00408c08  a9be4ff4  stp      x20, x19, [sp, #-0x20]!
00408c0c  a9017bfd  stp      x29, x30, [sp, #0x10]
00408c10  910043fd  add      x29, sp, #0x10
00408c14  d00028b4  adrp     x20, #0x91e000
00408c18  f9466e80  ldr      x0, [x20, #0xcd8]
00408c1c  b5000e40  cbnz     x0, #0x408de4
00408c20  52a12200  mov      w0, #0x9100000
00408c24  72819800  movk     w0, #0xcc0
00408c28  9403d3f9  bl       #0x4fdc0c  ; => 4fdc0c
00408c2c  f9066e80  str      x0, [x20, #0xcd8]
00408c30  b40006e0  cbz      x0, #0x408d0c
00408c34  94002d21  bl       #0x4140b8  ; => 4140b8
00408c38  f9466e93  ldr      x19, [x20, #0xcd8]
00408c3c  52a12202  mov      w2, #0x9100000
00408c40  2a1f03e1  mov      w1, wzr
00408c44  72819802  movk     w2, #0xcc0
00408c48  aa1303e0  mov      x0, x19
00408c4c  940376dd  bl       #0x4e67c0  ; => 4e67c0
00408c50  52a1220e  mov      w14, #0x9100000
00408c54  52a12208  mov      w8, #0x9100000
00408c58  52a1220a  mov      w10, #0x9100000
00408c5c  52a1220c  mov      w12, #0x9100000
00408c60  52a1220d  mov      w13, #0x9100000
00408c64  72810d0e  movk     w14, #0x868
00408c68  72810b88  movk     w8, #0x85c
00408c6c  32091be9  mov      w9, #0x3f800000
00408c70  72810c0a  movk     w10, #0x860
00408c74  320003eb  mov      w11, #1
00408c78  72810c8c  movk     w12, #0x864
00408c7c  7281968d  movk     w13, #0xcb4
00408c80  8b0e0262  add      x2, x19, x14
00408c84  52800120  mov      w0, #9
00408c88  321b03e1  mov      w1, #0x20
00408c8c  b8286a69  str      w9, [x19, x8]
00408c90  b82a6a6b  str      w11, [x19, x10]
00408c94  b82c6a7f  str      wzr, [x19, x12]
00408c98  382d6a7f  strb     wzr, [x19, x13]
00408c9c  9400b2af  bl       #0x435758  ; => 435758
00408ca0  34000440  cbz      w0, #0x408d28
00408ca4  f0000940  adrp     x0, #0x533000
00408ca8  f0000941  adrp     x1, #0x533000
00408cac  9114b000  add      x0, x0, #0x52c  ; -> 53352c "%s,line=%d: oeminfo get OEMINFO_OEMSBL_VER_TYPE error
"
00408cb0  91144421  add      x1, x1, #0x511  ; -> 533511 "get_receiving_property_buf"
00408cb4  52801b02  mov      w2, #0xd8
00408cb8  97fff4b5  bl       #0x405f8c  ; => 405f8c
00408cbc  f9466e88  ldr      x8, [x20, #0xcd8]
00408cc0  52a12209  mov      w9, #0x9100000
00408cc4  72811009  movk     w9, #0x880
00408cc8  9280000a  mov      x10, #-1
00408ccc  52a1220b  mov      w11, #0x9100000
00408cd0  52a1220c  mov      w12, #0x9100000
00408cd4  52a1220d  mov      w13, #0x9100000
00408cd8  72810f0b  movk     w11, #0x878
00408cdc  72810e0c  movk     w12, #0x870
00408ce0  72810d0d  movk     w13, #0x868
00408ce4  f829690a  str      x10, [x8, x9]
00408ce8  52a12209  mov      w9, #0x9100000
00408cec  f82b690a  str      x10, [x8, x11]
00408cf0  f82c690a  str      x10, [x8, x12]
00408cf4  f82d690a  str      x10, [x8, x13]
00408cf8  72810c89  movk     w9, #0x864
00408cfc  b869690a  ldr      w10, [x8, x9]
00408d00  321f014a  orr      w10, w10, #2
00408d04  b829690a  str      w10, [x8, x9]
00408d08  14000009  b        #0x408d2c  ; => 408d2c
00408d0c  f0000940  adrp     x0, #0x533000
00408d10  f0000941  adrp     x1, #0x533000
00408d14  91139c00  add      x0, x0, #0x4e7  ; -> 5334e7 "%s,malloc current_rcving_buf_perty error
"
00408d18  91144421  add      x1, x1, #0x511  ; -> 533511 "get_receiving_property_buf"
00408d1c  94039b73  bl       #0x4efae8  ; => 4efae8
00408d20  aa1f03e0  mov      x0, xzr
00408d24  14000030  b        #0x408de4  ; => 408de4
00408d28  f9466e88  ldr      x8, [x20, #0xcd8]
00408d2c  52a12209  mov      w9, #0x9100000
00408d30  72811109  movk     w9, #0x888
00408d34  8b090102  add      x2, x8, x9
00408d38  321d03e0  mov      w0, #8
00408d3c  321b03e1  mov      w1, #0x20
00408d40  9400b286  bl       #0x435758  ; => 435758
00408d44  340003a0  cbz      w0, #0x408db8
00408d48  f0000940  adrp     x0, #0x533000
00408d4c  f0000941  adrp     x1, #0x533000
00408d50  91158c00  add      x0, x0, #0x563  ; -> 533563 "%s,line=%d: oeminfo get OEMINFO_AMSS_VER_TYPE error
"
00408d54  91144421  add      x1, x1, #0x511  ; -> 533511 "get_receiving_property_buf"
00408d58  52801be2  mov      w2, #0xdf
00408d5c  97fff48c  bl       #0x405f8c  ; => 405f8c
00408d60  f9466e80  ldr      x0, [x20, #0xcd8]
00408d64  320003e8  mov      w8, #1
00408d68  52a12209  mov      w9, #0x9100000
00408d6c  72811409  movk     w9, #0x8a0
00408d70  3900bc08  strb     w8, [x0, #0x2f]
00408d74  92800008  mov      x8, #-1
00408d78  f8296808  str      x8, [x0, x9]
00408d7c  52a12209  mov      w9, #0x9100000
00408d80  72811309  movk     w9, #0x898
00408d84  f8296808  str      x8, [x0, x9]
00408d88  52a12209  mov      w9, #0x9100000
00408d8c  72811209  movk     w9, #0x890
00408d90  f8296808  str      x8, [x0, x9]
00408d94  52a12209  mov      w9, #0x9100000
00408d98  72811109  movk     w9, #0x888
00408d9c  f8296808  str      x8, [x0, x9]
00408da0  52a12208  mov      w8, #0x9100000
00408da4  72810c88  movk     w8, #0x864
00408da8  b8686809  ldr      w9, [x0, x8]
00408dac  321e0129  orr      w9, w9, #4
00408db0  b8286809  str      w9, [x0, x8]
00408db4  14000002  b        #0x408dbc  ; => 408dbc
00408db8  f9466e80  ldr      x0, [x20, #0xcd8]
00408dbc  52a12208  mov      w8, #0x9100000
00408dc0  52a12209  mov      w9, #0x9100000
00408dc4  52a1220b  mov      w11, #0x9100000
00408dc8  72810a08  movk     w8, #0x850
00408dcc  72819589  movk     w9, #0xcac
00408dd0  320003ea  mov      w10, #1
00408dd4  7281950b  movk     w11, #0xca8
00408dd8  f828681f  str      xzr, [x0, x8]
00408ddc  3829680a  strb     w10, [x0, x9]
00408de0  b82b681f  str      wzr, [x0, x11]
00408de4  a9417bfd  ldp      x29, x30, [sp, #0x10]
00408de8  a8c24ff4  ldp      x20, x19, [sp], #0x20
00408dec  d65f03c0  ret      
00408df0  a9be4ff4  stp      x20, x19, [sp, #-0x20]!
00408df4  a9017bfd  stp      x29, x30, [sp, #0x10]
00408df8  910043fd  add      x29, sp, #0x10
00408dfc  2a0003f3  mov      w19, w0
00408e00  97ffff82  bl       #0x408c08  ; => 408c08
00408e04  aa0003f4  mov      x20, x0
00408e08  b40001d4  cbz      x20, #0x408e40
00408e0c  f0000940  adrp     x0, #0x533000
00408e10  f0000941  adrp     x1, #0x533000
00408e14  9116a800  add      x0, x0, #0x5aa  ; -> 5335aa "%s,line=%d: curr_type:%d
"
00408e18  91166021  add      x1, x1, #0x598  ; -> 533598 "set_platform_type"
00408e1c  52802082  mov      w2, #0x104
