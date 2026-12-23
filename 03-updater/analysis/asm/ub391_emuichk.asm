0040def0  a9bc5ff8  stp      x24, x23, [sp, #-0x40]!
0040def4  a90157f6  stp      x22, x21, [sp, #0x10]
0040def8  a9024ff4  stp      x20, x19, [sp, #0x20]
0040defc  a9037bfd  stp      x29, x30, [sp, #0x30]
0040df00  9100c3fd  add      x29, sp, #0x30
0040df04  d10a83ff  sub      sp, sp, #0x2a0
0040df08  f0000eb5  adrp     x21, #0x5e4000
0040df0c  f9444ab5  ldr      x21, [x21, #0x890]
0040df10  2a0103f4  mov      w20, w1
0040df14  aa0003f3  mov      x19, x0
0040df18  910663e0  add      x0, sp, #0x198
0040df1c  f94002b5  ldr      x21, [x21]
0040df20  321803e2  mov      w2, #0x100
0040df24  2a1f03e1  mov      w1, wzr
0040df28  f81c83b5  stur     x21, [x29, #-0x38]
0040df2c  94036225  bl       #0x4e67c0  ; => 4e67c0
0040df30  910263e0  add      x0, sp, #0x98
0040df34  321803e2  mov      w2, #0x100
0040df38  2a1f03e1  mov      w1, wzr
0040df3c  94036221  bl       #0x4e67c0  ; => 4e67c0
0040df40  b4000253  cbz      x19, #0x40df88
0040df44  b0000941  adrp     x1, #0x536000
0040df48  9110dc21  add      x1, x1, #0x437  ; -> 536437 "EMUIVER:"
0040df4c  aa1303e0  mov      x0, x19
0040df50  94039e65  bl       #0x4f58e4  ; => 4f58e4
0040df54  b40002a0  cbz      x0, #0x40dfa8
0040df58  910003e0  mov      x0, sp
0040df5c  52801281  mov      w1, #0x94
0040df60  52801283  mov      w3, #0x94
0040df64  2a1f03e2  mov      w2, wzr
0040df68  94011b9b  bl       #0x454dd4  ; => 454dd4
0040df6c  340002a0  cbz      w0, #0x40dfc0
0040df70  b0000940  adrp     x0, #0x536000
0040df74  b0000941  adrp     x1, #0x536000
0040df78  91123c00  add      x0, x0, #0x48f  ; -> 53648f "%s,line=%d: memset huawei_emui_version_info fail.
"
0040df7c  91109021  add      x1, x1, #0x424  ; -> 536424 "check_emui_version"
0040df80  528015c2  mov      w2, #0xae
0040df84  14000006  b        #0x40df9c  ; => 40df9c
0040df88  b0000940  adrp     x0, #0x536000
0040df8c  b0000941  adrp     x1, #0x536000
0040df90  91101000  add      x0, x0, #0x404  ; -> 536404 "%s,line=%d: sourcestr is NULL.
"
0040df94  91109021  add      x1, x1, #0x424  ; -> 536424 "check_emui_version"
0040df98  528013e2  mov      w2, #0x9f
0040df9c  97ffdffc  bl       #0x405f8c  ; => 405f8c
0040dfa0  2a1f03e0  mov      w0, wzr
0040dfa4  14000014  b        #0x40dff4  ; => 40dff4
0040dfa8  b0000940  adrp     x0, #0x536000
0040dfac  b0000941  adrp     x1, #0x536000
0040dfb0  91110000  add      x0, x0, #0x440  ; -> 536440 "%s,line=%d: This is not a downgrade package, don't need to check emui version."
0040dfb4  91109021  add      x1, x1, #0x424  ; -> 536424 "check_emui_version"
0040dfb8  528014e2  mov      w2, #0xa7
0040dfbc  1400000c  b        #0x40dfec  ; => 40dfec
0040dfc0  52800f40  mov      w0, #0x7a
0040dfc4  52801281  mov      w1, #0x94
0040dfc8  910003e2  mov      x2, sp
0040dfcc  910003f6  mov      x22, sp
0040dfd0  94009de2  bl       #0x435758  ; => 435758
0040dfd4  34000220  cbz      w0, #0x40e018
0040dfd8  b0000940  adrp     x0, #0x536000
0040dfdc  b0000941  adrp     x1, #0x536000
0040dfe0  91130800  add      x0, x0, #0x4c2  ; -> 5364c2 "%s,line=%d: get emui version fail, allow to update.
"
0040dfe4  91109021  add      x1, x1, #0x424  ; -> 536424 "check_emui_version"
0040dfe8  528016a2  mov      w2, #0xb5
0040dfec  97ffdfe8  bl       #0x405f8c  ; => 405f8c
0040dff0  320003e0  mov      w0, #1
0040dff4  f85c83a8  ldur     x8, [x29, #-0x38]
0040dff8  cb0802a8  sub      x8, x21, x8
0040dffc  b5000ba8  cbnz     x8, #0x40e170
0040e000  d100c3bf  sub      sp, x29, #0x30
0040e004  a9437bfd  ldp      x29, x30, [sp, #0x30]
0040e008  a9424ff4  ldp      x20, x19, [sp, #0x20]
0040e00c  a94157f6  ldp      x22, x21, [sp, #0x10]
0040e010  a8c45ff8  ldp      x24, x23, [sp], #0x40
0040e014  d65f03c0  ret      
0040e018  90000943  adrp     x3, #0x536000
0040e01c  90000944  adrp     x4, #0x536000
0040e020  b27e02c5  orr      x5, x22, #4
0040e024  9113dc63  add      x3, x3, #0x4f7  ; -> 5364f7 "%s%s"
0040e028  9110dc84  add      x4, x4, #0x437  ; -> 536437 "EMUIVER:"
0040e02c  910263e0  add      x0, sp, #0x98
0040e030  321803e1  mov      w1, #0x100
0040e034  321803e2  mov      w2, #0x100
0040e038  94011b42  bl       #0x454d40  ; => 454d40
0040e03c  3100041f  cmn      w0, #1
0040e040  540001a0  b.eq     #0x40e074  ; => 40e074
0040e044  910663e0  add      x0, sp, #0x198
0040e048  321803e1  mov      w1, #0x100
0040e04c  321803e3  mov      w3, #0x100
0040e050  2a1f03e2  mov      w2, wzr
0040e054  94011b60  bl       #0x454dd4  ; => 454dd4
0040e058  340001a0  cbz      w0, #0x40e08c
0040e05c  90000940  adrp     x0, #0x536000
0040e060  90000941  adrp     x1, #0x536000
0040e064  9114b800  add      x0, x0, #0x52e  ; -> 53652e "%s,line=%d: emui_version_str memset fail.
"
0040e068  91109021  add      x1, x1, #0x424  ; -> 536424 "check_emui_version"
0040e06c  52801862  mov      w2, #0xc3
0040e070  17ffffcb  b        #0x40df9c  ; => 40df9c
0040e074  90000940  adrp     x0, #0x536000
0040e078  90000941  adrp     x1, #0x536000
0040e07c  9113f000  add      x0, x0, #0x4fc  ; -> 5364fc "%s,line=%d: emuiver_oeminfo_str snprintf_s fail.
"
0040e080  91109021  add      x1, x1, #0x424  ; -> 536424 "check_emui_version"
0040e084  52801782  mov      w2, #0xbc
0040e088  17ffffc5  b        #0x40df9c  ; => 40df9c
0040e08c  34000434  cbz      w20, #0x40e110
0040e090  aa1f03f6  mov      x22, xzr
0040e094  2a1f03e8  mov      w8, wzr
0040e098  2a1403f4  mov      w20, w20
0040e09c  910663f7  add      x23, sp, #0x198
0040e0a0  38766a69  ldrb     w9, [x19, x22]
0040e0a4  7100353f  cmp      w9, #0xd
0040e0a8  540001e0  b.eq     #0x40e0e4  ; => 40e0e4
0040e0ac  7100293f  cmp      w9, #0xa
0040e0b0  54000121  b.ne     #0x40e0d4  ; => 40e0d4
0040e0b4  11000502  add      w2, w8, #1
0040e0b8  910263e0  add      x0, sp, #0x98
0040e0bc  910663e1  add      x1, sp, #0x198
0040e0c0  38284aff  strb     wzr, [x23, w8, uxtw]
0040e0c4  940362a6  bl       #0x4e6b5c  ; => 4e6b5c
0040e0c8  2a1f03e8  mov      w8, wzr
0040e0cc  350000c0  cbnz     w0, #0x40e0e4
0040e0d0  14000016  b        #0x40e128  ; => 40e128
0040e0d4  38284ae9  strb     w9, [x23, w8, uxtw]
0040e0d8  11000508  add      w8, w8, #1
0040e0dc  7104011f  cmp      w8, #0x100
0040e0e0  54000302  b.hs     #0x40e140  ; => 40e140
0040e0e4  910006d6  add      x22, x22, #1
0040e0e8  eb1402df  cmp      x22, x20
0040e0ec  54fffda3  b.lo     #0x40e0a0  ; => 40e0a0
0040e0f0  34000108  cbz      w8, #0x40e110
0040e0f4  910663e9  add      x9, sp, #0x198
0040e0f8  11000502  add      w2, w8, #1
0040e0fc  910263e0  add      x0, sp, #0x98
0040e100  910663e1  add      x1, sp, #0x198
0040e104  3828493f  strb     wzr, [x9, w8, uxtw]
0040e108  94036295  bl       #0x4e6b5c  ; => 4e6b5c
0040e10c  34000260  cbz      w0, #0x40e158
0040e110  90000940  adrp     x0, #0x536000
0040e114  90000941  adrp     x1, #0x536000
0040e118  9117d400  add      x0, x0, #0x5f5  ; -> 5365f5 "%s,line=%d: the current emui version does not exist in the list, not allow to update.
"
0040e11c  91109021  add      x1, x1, #0x424  ; -> 536424 "check_emui_version"
0040e120  52801dc2  mov      w2, #0xee
0040e124  17ffff9e  b        #0x40df9c  ; => 40df9c
0040e128  90000940  adrp     x0, #0x536000
0040e12c  90000941  adrp     x1, #0x536000
0040e130  91156400  add      x0, x0, #0x559  ; -> 536559 "%s,line=%d: found the right emui version in list, allow to update.
"
0040e134  91109021  add      x1, x1, #0x424  ; -> 536424 "check_emui_version"
0040e138  52801a42  mov      w2, #0xd2
0040e13c  17ffffac  b        #0x40dfec  ; => 40dfec
0040e140  90000940  adrp     x0, #0x536000
0040e144  90000941  adrp     x1, #0x536000
0040e148  91167400  add      x0, x0, #0x59d  ; -> 53659d "%s,line=%d: line length of list greater than emui version length, not allow to update.
"
0040e14c  91109021  add      x1, x1, #0x424  ; -> 536424 "check_emui_version"
0040e150  52801ba2  mov      w2, #0xdd
0040e154  17ffff92  b        #0x40df9c  ; => 40df9c
0040e158  90000940  adrp     x0, #0x536000
0040e15c  90000941  adrp     x1, #0x536000
0040e160  91156400  add      x0, x0, #0x559  ; -> 536559 "%s,line=%d: found the right emui version in list, allow to update.
"
0040e164  91109021  add      x1, x1, #0x424  ; -> 536424 "check_emui_version"
0040e168  52801d42  mov      w2, #0xea
0040e16c  17ffffa0  b        #0x40dfec  ; => 40dfec
0040e170  9403a72f  bl       #0x4f7e2c  ; => 4f7e2c
0040e174  a9ba6ffc  stp      x28, x27, [sp, #-0x60]!
0040e178  a90167fa  stp      x26, x25, [sp, #0x10]
0040e17c  a9025ff8  stp      x24, x23, [sp, #0x20]
0040e180  a90357f6  stp      x22, x21, [sp, #0x30]
0040e184  a9044ff4  stp      x20, x19, [sp, #0x40]
0040e188  a9057bfd  stp      x29, x30, [sp, #0x50]
0040e18c  910143fd  add      x29, sp, #0x50
0040e190  d10103ff  sub      sp, sp, #0x40
0040e194  aa0003f3  mov      x19, x0
0040e198  b4000833  cbz      x19, #0x40e29c
0040e19c  f9400276  ldr      x22, [x19]
