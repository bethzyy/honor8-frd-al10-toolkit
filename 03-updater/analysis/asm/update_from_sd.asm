13b40c  a9b87bfd  stp      x29, x30, [sp, #-0x80]!
13b410  900002c0  adrp     x0, #0x193000
13b414  910003fd  mov      x29, sp
13b418  9110e000  add      x0, x0, #0x438  ; -> 193438 "display"
13b41c  a90153f3  stp      x19, x20, [sp, #0x10]
13b420  a9025bf5  stp      x21, x22, [sp, #0x20]
13b424  a90363f7  stp      x23, x24, [sp, #0x30]
13b428  a9046bf9  stp      x25, x26, [sp, #0x40]
13b42c  a90573fb  stp      x27, x28, [sp, #0x50]
13b430  94002208  bl       #0x143c50  ; => 143c50 <get_operators>
13b434  b4002aa0  cbz      x0, #0x13b988
13b438  f9400001  ldr      x1, [x0]
13b43c  52800000  mov      w0, #0
13b440  900002f6  adrp     x22, #0x197000
13b444  900002f5  adrp     x21, #0x197000
13b448  d0000258  adrp     x24, #0x185000
13b44c  d63f0020  blr      x1
13b450  97ff543a  bl       #0x110538  ; => 110538 <get_boot_time>
13b454  910e631b  add      x27, x24, #0x398
13b458  2a0003e1  mov      w1, w0
13b45c  aa1b03e0  mov      x0, x27
13b460  912b02da  add      x26, x22, #0xac0
13b464  911962b9  add      x25, x21, #0x658
13b468  97ff7de2  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b46c  aa1a03e0  mov      x0, x26
13b470  97ff7de0  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b474  aa1903e0  mov      x0, x25
13b478  97ff7dde  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b47c  900003c0  adrp     x0, #0x1b3000
13b480  9118c000  add      x0, x0, #0x630  ; -> 1b3630 "
 enter update_from_sd mode
"
13b484  97ff7ddb  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b488  b0000360  adrp     x0, #0x1a8000
13b48c  91218000  add      x0, x0, #0x860  ; -> 1a8860 "sdcard"
13b490  940021f0  bl       #0x143c50  ; => 143c50 <get_operators>
13b494  aa0003f3  mov      x19, x0
13b498  b4003d80  cbz      x0, #0x13bc48
13b49c  b00002e0  adrp     x0, #0x198000
13b4a0  91232000  add      x0, x0, #0x8c8  ; -> 1988c8 "boardid"
13b4a4  940021eb  bl       #0x143c50  ; => 143c50 <get_operators>
13b4a8  b4003de0  cbz      x0, #0x13bc64
13b4ac  f9400660  ldr      x0, [x19, #8]
13b4b0  d63f0000  blr      x0
13b4b4  340029a0  cbz      w0, #0x13b9e8
13b4b8  f9400260  ldr      x0, [x19]
13b4bc  d63f0000  blr      x0
13b4c0  35003480  cbnz     w0, #0x13bb50
13b4c4  97ff541d  bl       #0x110538  ; => 110538 <get_boot_time>
13b4c8  2a0003e1  mov      w1, w0
13b4cc  aa1b03e0  mov      x0, x27
13b4d0  b0000254  adrp     x20, #0x184000
13b4d4  91116297  add      x23, x20, #0x458
13b4d8  d00008b3  adrp     x19, #0x251000
13b4dc  97ff7dc5  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b4e0  aa1a03e0  mov      x0, x26
13b4e4  97ff7dc3  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b4e8  aa1903e0  mov      x0, x25
13b4ec  97ff7dc1  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b4f0  b0000360  adrp     x0, #0x1a8000
13b4f4  aa1703e1  mov      x1, x23
13b4f8  91232000  add      x0, x0, #0x8c8  ; -> 1a88c8 "%s: SDCard init OK.
"
13b4fc  97ff7dbd  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b500  b0000360  adrp     x0, #0x1a8000
13b504  91238000  add      x0, x0, #0x8e0  ; -> 1a88e0 "bl_fat"
13b508  940021d2  bl       #0x143c50  ; => 143c50 <get_operators>
13b50c  f9420673  ldr      x19, [x19, #0x408]
13b510  f9000260  str      x0, [x19]
13b514  b4004060  cbz      x0, #0x13bd20
13b518  f9400000  ldr      x0, [x0]
13b51c  d63f0000  blr      x0
13b520  2a0003fc  mov      w28, w0
13b524  350028e0  cbnz     w0, #0x13ba40
13b528  97ff5404  bl       #0x110538  ; => 110538 <get_boot_time>
13b52c  2a0003e1  mov      w1, w0
13b530  aa1b03e0  mov      x0, x27
13b534  97ff7daf  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b538  aa1a03e0  mov      x0, x26
13b53c  97ff7dad  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b540  aa1903e0  mov      x0, x25
13b544  97ff7dab  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b548  b0000360  adrp     x0, #0x1a8000
13b54c  aa1703e1  mov      x1, x23
13b550  91242000  add      x0, x0, #0x908  ; -> 1a8908 "%s: SD fs init OK.
"
13b554  97ff7da7  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b558  f9400260  ldr      x0, [x19]
13b55c  f9403000  ldr      x0, [x0, #0x60]
13b560  d63f0000  blr      x0
13b564  340028c0  cbz      w0, #0x13ba7c
13b568  f9400262  ldr      x2, [x19]
13b56c  f0000900  adrp     x0, #0x25e000
13b570  91256017  add      x23, x0, #0x958
13b574  900003c0  adrp     x0, #0x1b3000
13b578  aa1703e1  mov      x1, x23
13b57c  910e2000  add      x0, x0, #0x388  ; -> 1b3388 "/dload/UPDATE.APP"
13b580  f9400442  ldr      x2, [x2, #8]
13b584  d63f0040  blr      x2
13b588  f9400261  ldr      x1, [x19]
13b58c  aa1703e0  mov      x0, x23
13b590  f9402821  ldr      x1, [x1, #0x50]
13b594  d63f0020  blr      x1
13b598  2a0003e2  mov      w2, w0
13b59c  f9400263  ldr      x3, [x19]
13b5a0  900003c0  adrp     x0, #0x1b3000
13b5a4  910e8000  add      x0, x0, #0x3a0  ; -> 1b33a0 "/dload/update.app"
13b5a8  aa1703e1  mov      x1, x23
13b5ac  f90037a2  str      x2, [x29, #0x68]
13b5b0  f9400463  ldr      x3, [x3, #8]
13b5b4  d63f0060  blr      x3
13b5b8  f9400261  ldr      x1, [x19]
13b5bc  aa1703e0  mov      x0, x23
13b5c0  f9402821  ldr      x1, [x1, #0x50]
13b5c4  d63f0020  blr      x1
13b5c8  f94037a2  ldr      x2, [x29, #0x68]
13b5cc  2a020000  orr      w0, w0, w2
13b5d0  340026c0  cbz      w0, #0x13baa8
13b5d4  97ff53d9  bl       #0x110538  ; => 110538 <get_boot_time>
13b5d8  2a0003e1  mov      w1, w0
13b5dc  aa1b03e0  mov      x0, x27
13b5e0  97ff7d84  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b5e4  aa1a03e0  mov      x0, x26
13b5e8  97ff7d82  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b5ec  aa1903e0  mov      x0, x25
13b5f0  97ff7d80  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b5f4  900003c0  adrp     x0, #0x1b3000
13b5f8  911a4000  add      x0, x0, #0x690  ; -> 1b3690 "UPDATE_APP is exist
"
13b5fc  97ff7d7d  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b600  97fffdae  bl       #0x13acb8  ; => 13acb8 <download_recovery_to_ram>
13b604  3100041f  cmn      w0, #1
13b608  2a0003e1  mov      w1, w0
13b60c  54002f60  b.eq     #0x13bbf8  ; => 13bbf8 <update_from_sd+0x7ec>
13b610  52880080  mov      w0, #0x4004
13b614  940023b7  bl       #0x1444f0  ; => 1444f0 <alloc>
13b618  f90066e0  str      x0, [x23, #0xc8]
13b61c  b4003320  cbz      x0, #0x13bc80
13b620  52880082  mov      w2, #0x4004
13b624  52800001  mov      w1, #0
13b628  910e6319  add      x25, x24, #0x398
13b62c  912b02d7  add      x23, x22, #0xac0
13b630  940025db  bl       #0x144d9c  ; => 144d9c <memset>
13b634  911962b3  add      x19, x21, #0x658
13b638  97ff53c0  bl       #0x110538  ; => 110538 <get_boot_time>
13b63c  2a0003e1  mov      w1, w0
13b640  aa1903e0  mov      x0, x25
13b644  97ff7d6b  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b648  aa1703e0  mov      x0, x23
13b64c  97ff7d69  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b650  aa1303e0  mov      x0, x19
13b654  97ff7d67  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b658  900003c0  adrp     x0, #0x1b3000
13b65c  911b4000  add      x0, x0, #0x6d0  ; -> 1b36d0 "check_image_in_ram beg
"
13b660  97ff7d64  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b664  900002c0  adrp     x0, #0x193000
13b668  91188000  add      x0, x0, #0x620  ; -> 193620 "secboot"
13b66c  94002179  bl       #0x143c50  ; => 143c50 <get_operators>
13b670  aa0003fa  mov      x26, x0
13b674  b4003300  cbz      x0, #0x13bcd4
13b678  f9401401  ldr      x1, [x0, #0x28]
13b67c  9101f3a0  add      x0, x29, #0x7c
13b680  d63f0020  blr      x1
13b684  350028c0  cbnz     w0, #0x13bb9c
13b688  d00008bb  adrp     x27, #0x251000
13b68c  f943e37b  ldr      x27, [x27, #0x7c0]
13b690  f9400360  ldr      x0, [x27]
13b694  b9408000  ldr      w0, [x0, #0x80]
13b698  b9006ba0  str      w0, [x29, #0x68]
13b69c  b9407fa0  ldr      w0, [x29, #0x7c]
13b6a0  34000860  cbz      w0, #0x13b7ac
13b6a4  aa1703e0  mov      x0, x23
13b6a8  91116294  add      x20, x20, #0x458  ; -> 184458 "operators_init"
13b6ac  91004294  add      x20, x20, #0x10  ; -> 184468 "check_image_in_ram"
13b6b0  9400231f  bl       #0x14432c  ; => 14432c <cprintf>
13b6b4  aa1303e0  mov      x0, x19
13b6b8  9400231d  bl       #0x14432c  ; => 14432c <cprintf>
13b6bc  d0000342  adrp     x2, #0x1a5000
13b6c0  aa1403e1  mov      x1, x20
13b6c4  91298042  add      x2, x2, #0xa60  ; -> 1a5a60 "%s:This is NOT sec phone!
"
13b6c8  f90033a2  str      x2, [x29, #0x60]
13b6cc  aa0203e0  mov      x0, x2
13b6d0  94002317  bl       #0x14432c  ; => 14432c <cprintf>
13b6d4  97ff5399  bl       #0x110538  ; => 110538 <get_boot_time>
13b6d8  2a0003e1  mov      w1, w0
13b6dc  aa1903e0  mov      x0, x25
13b6e0  97ff7d44  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b6e4  aa1703e0  mov      x0, x23
13b6e8  97ff7d42  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b6ec  aa1303e0  mov      x0, x19
13b6f0  97ff7d40  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b6f4  f94033a2  ldr      x2, [x29, #0x60]
13b6f8  aa1403e1  mov      x1, x20
13b6fc  aa0203e0  mov      x0, x2
13b700  97ff7d3c  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b704  529e6b00  mov      w0, #0xf358
13b708  b9406ba1  ldr      w1, [x29, #0x68]
13b70c  72bc5220  movk     w0, #0xe291, lsl #16
13b710  6b00003f  cmp      w1, w0
13b714  54001de0  b.eq     #0x13bad0  ; => 13bad0 <update_from_sd+0x6c4>
13b718  97ff5388  bl       #0x110538  ; => 110538 <get_boot_time>
13b71c  2a0003e1  mov      w1, w0
13b720  aa1903e0  mov      x0, x25
13b724  97ff7d33  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b728  aa1703e0  mov      x0, x23
13b72c  97ff7d31  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b730  aa1303e0  mov      x0, x19
13b734  97ff7d2f  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b738  d0000340  adrp     x0, #0x1a5000
13b73c  9127a000  add      x0, x0, #0x9e8  ; -> 1a59e8 "this is not secboot recovery image.
"
13b740  97ff7d2c  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b744  f00008a1  adrp     x1, #0x252000
13b748  d00008a0  adrp     x0, #0x251000
13b74c  52800022  mov      w2, #1
13b750  f9405021  ldr      x1, [x1, #0xa0]
13b754  f946f000  ldr      x0, [x0, #0xde0]
13b758  b9000022  str      w2, [x1]
13b75c  b9000002  str      w2, [x0]
13b760  97ff5376  bl       #0x110538  ; => 110538 <get_boot_time>
13b764  2a0003e1  mov      w1, w0
13b768  910e6300  add      x0, x24, #0x398
13b76c  97ff7d21  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b770  912b02c0  add      x0, x22, #0xac0
13b774  97ff7d1f  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b778  911962a0  add      x0, x21, #0x658
13b77c  97ff7d1d  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b780  900003c0  adrp     x0, #0x1b3000
13b784  911d6000  add      x0, x0, #0x758  ; -> 1b3758 "read to update form sd
"
13b788  97ff7d1a  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b78c  2a1c03e0  mov      w0, w28
13b790  a94153f3  ldp      x19, x20, [sp, #0x10]
13b794  a9425bf5  ldp      x21, x22, [sp, #0x20]
13b798  a94363f7  ldp      x23, x24, [sp, #0x30]
13b79c  a9446bf9  ldp      x25, x26, [sp, #0x40]
13b7a0  a94573fb  ldp      x27, x28, [sp, #0x50]
13b7a4  a8c87bfd  ldp      x29, x30, [sp], #0x80
13b7a8  d65f03c0  ret      
13b7ac  aa1703e0  mov      x0, x23
13b7b0  91116294  add      x20, x20, #0x458
13b7b4  91004294  add      x20, x20, #0x10
13b7b8  940022dd  bl       #0x14432c  ; => 14432c <cprintf>
13b7bc  aa1303e0  mov      x0, x19
13b7c0  940022db  bl       #0x14432c  ; => 14432c <cprintf>
13b7c4  d0000343  adrp     x3, #0x1a5000
13b7c8  aa1403e1  mov      x1, x20
13b7cc  91256063  add      x3, x3, #0x958  ; -> 1a5958 "%s:This is sec phone!
"
13b7d0  f90033a3  str      x3, [x29, #0x60]
13b7d4  aa0303e0  mov      x0, x3
13b7d8  940022d5  bl       #0x14432c  ; => 14432c <cprintf>
13b7dc  97ff5357  bl       #0x110538  ; => 110538 <get_boot_time>
13b7e0  2a0003e1  mov      w1, w0
13b7e4  aa1903e0  mov      x0, x25
13b7e8  97ff7d02  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b7ec  aa1703e0  mov      x0, x23
13b7f0  97ff7d00  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b7f4  aa1303e0  mov      x0, x19
13b7f8  97ff7cfe  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b7fc  f94033a3  ldr      x3, [x29, #0x60]
13b800  aa1403e1  mov      x1, x20
13b804  aa0303e0  mov      x0, x3
13b808  97ff7cfa  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b80c  f0000900  adrp     x0, #0x25e000
13b810  d00008a1  adrp     x1, #0x251000
13b814  91256003  add      x3, x0, #0x958
13b818  b00002c2  adrp     x2, #0x194000
13b81c  f9403344  ldr      x4, [x26, #0x60]
13b820  aa1b03e0  mov      x0, x27
13b824  f9475421  ldr      x1, [x1, #0xea8]
13b828  9105c042  add      x2, x2, #0x170  ; -> 194170 "recovery"
13b82c  f9406463  ldr      x3, [x3, #0xc8]
13b830  d63f0080  blr      x4
13b834  34fff880  cbz      w0, #0x13b744
13b838  aa1703e0  mov      x0, x23
13b83c  d000035b  adrp     x27, #0x1a5000
13b840  9126237b  add      x27, x27, #0x988  ; -> 1a5988 "%s:verify secure image fail
"
13b844  940022ba  bl       #0x14432c  ; => 14432c <cprintf>
13b848  aa1303e0  mov      x0, x19
13b84c  940022b8  bl       #0x14432c  ; => 14432c <cprintf>
13b850  aa1403e1  mov      x1, x20
13b854  aa1b03e0  mov      x0, x27
13b858  940022b5  bl       #0x14432c  ; => 14432c <cprintf>
13b85c  97ff5337  bl       #0x110538  ; => 110538 <get_boot_time>
13b860  2a0003e1  mov      w1, w0
13b864  aa1903e0  mov      x0, x25
13b868  97ff7ce2  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b86c  aa1703e0  mov      x0, x23
13b870  97ff7ce0  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b874  aa1303e0  mov      x0, x19
13b878  97ff7cde  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b87c  aa1b03e0  mov      x0, x27
13b880  aa1403e1  mov      x1, x20
13b884  97ff7cdb  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b888  529e6b00  mov      w0, #0xf358
13b88c  b9406ba1  ldr      w1, [x29, #0x68]
13b890  72bc5220  movk     w0, #0xe291, lsl #16
13b894  6b00003f  cmp      w1, w0
13b898  54001440  b.eq     #0x13bb20  ; => 13bb20 <update_from_sd+0x714>
13b89c  97ff5327  bl       #0x110538  ; => 110538 <get_boot_time>
13b8a0  2a0003e1  mov      w1, w0
13b8a4  aa1903e0  mov      x0, x25
13b8a8  97ff7cd2  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b8ac  aa1703e0  mov      x0, x23
13b8b0  97ff7cd0  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b8b4  aa1303e0  mov      x0, x19
13b8b8  97ff7cce  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b8bc  d0000340  adrp     x0, #0x1a5000
13b8c0  9127a000  add      x0, x0, #0x9e8  ; -> 1a59e8 "this is not secboot recovery image.
"
13b8c4  97ff7ccb  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b8c8  912b02d6  add      x22, x22, #0xac0
13b8cc  911962b5  add      x21, x21, #0x658
13b8d0  aa1603e0  mov      x0, x22
13b8d4  900003d3  adrp     x19, #0x1b3000
13b8d8  911ca273  add      x19, x19, #0x728  ; -> 1b3728 "image check fail
"
13b8dc  910e6318  add      x24, x24, #0x398
13b8e0  94002293  bl       #0x14432c  ; => 14432c <cprintf>
13b8e4  1280001c  mov      w28, #-1
13b8e8  aa1503e0  mov      x0, x21
13b8ec  94002290  bl       #0x14432c  ; => 14432c <cprintf>
13b8f0  aa1303e0  mov      x0, x19
13b8f4  9400228e  bl       #0x14432c  ; => 14432c <cprintf>
13b8f8  97ff5310  bl       #0x110538  ; => 110538 <get_boot_time>
13b8fc  2a0003e1  mov      w1, w0
13b900  aa1803e0  mov      x0, x24
13b904  97ff7cbb  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b908  aa1603e0  mov      x0, x22
13b90c  97ff7cb9  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b910  aa1503e0  mov      x0, x21
13b914  97ff7cb7  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b918  aa1303e0  mov      x0, x19
13b91c  900003d3  adrp     x19, #0x1b3000
13b920  911d0273  add      x19, x19, #0x740  ; -> 1b3740 "security check fail!
"
13b924  97ff7cb3  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b928  aa1603e0  mov      x0, x22
13b92c  94002280  bl       #0x14432c  ; => 14432c <cprintf>
13b930  aa1503e0  mov      x0, x21
13b934  9400227e  bl       #0x14432c  ; => 14432c <cprintf>
13b938  aa1303e0  mov      x0, x19
13b93c  9400227c  bl       #0x14432c  ; => 14432c <cprintf>
13b940  97ff52fe  bl       #0x110538  ; => 110538 <get_boot_time>
13b944  2a0003e1  mov      w1, w0
13b948  aa1803e0  mov      x0, x24
13b94c  97ff7ca9  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b950  aa1603e0  mov      x0, x22
13b954  97ff7ca7  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b958  aa1503e0  mov      x0, x21
13b95c  97ff7ca5  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b960  aa1303e0  mov      x0, x19
13b964  97ff7ca3  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b968  2a1c03e0  mov      w0, w28
13b96c  a94153f3  ldp      x19, x20, [sp, #0x10]
13b970  a9425bf5  ldp      x21, x22, [sp, #0x20]
13b974  a94363f7  ldp      x23, x24, [sp, #0x30]
13b978  a9446bf9  ldp      x25, x26, [sp, #0x40]
13b97c  a94573fb  ldp      x27, x28, [sp, #0x50]
13b980  a8c87bfd  ldp      x29, x30, [sp], #0x80
13b984  d65f03c0  ret      
13b988  900002f6  adrp     x22, #0x197000
13b98c  900002f5  adrp     x21, #0x197000
13b990  912b02d7  add      x23, x22, #0xac0
13b994  911962b4  add      x20, x21, #0x658
13b998  aa1703e0  mov      x0, x23
13b99c  900003d3  adrp     x19, #0x1b3000
13b9a0  91184273  add      x19, x19, #0x610  ; -> 1b3610 "logo operator get FAIL!
"
13b9a4  d0000258  adrp     x24, #0x185000
13b9a8  94002261  bl       #0x14432c  ; => 14432c <cprintf>
13b9ac  aa1403e0  mov      x0, x20
13b9b0  9400225f  bl       #0x14432c  ; => 14432c <cprintf>
13b9b4  aa1303e0  mov      x0, x19
13b9b8  9400225d  bl       #0x14432c  ; => 14432c <cprintf>
13b9bc  97ff52df  bl       #0x110538  ; => 110538 <get_boot_time>
13b9c0  2a0003e1  mov      w1, w0
13b9c4  910e6300  add      x0, x24, #0x398
13b9c8  97ff7c8a  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b9cc  aa1703e0  mov      x0, x23
13b9d0  97ff7c88  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b9d4  aa1403e0  mov      x0, x20
13b9d8  97ff7c86  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b9dc  aa1303e0  mov      x0, x19
13b9e0  97ff7c84  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b9e4  17fffe9b  b        #0x13b450  ; => 13b450 <update_from_sd+0x44>
13b9e8  aa1a03e0  mov      x0, x26
13b9ec  b0000374  adrp     x20, #0x1a8000
13b9f0  91222294  add      x20, x20, #0x888  ; -> 1a8888 "%s: SDCard isn't present !
"
13b9f4  9400224e  bl       #0x14432c  ; => 14432c <cprintf>
13b9f8  aa1903e0  mov      x0, x25
13b9fc  9400224c  bl       #0x14432c  ; => 14432c <cprintf>
13ba00  b0000253  adrp     x19, #0x184000
13ba04  aa1403e0  mov      x0, x20
13ba08  91116273  add      x19, x19, #0x458  ; -> 184458 "operators_init"
13ba0c  aa1303e1  mov      x1, x19
13ba10  94002247  bl       #0x14432c  ; => 14432c <cprintf>
13ba14  97ff52c9  bl       #0x110538  ; => 110538 <get_boot_time>
13ba18  2a0003e1  mov      w1, w0
13ba1c  aa1b03e0  mov      x0, x27
13ba20  97ff7c74  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13ba24  aa1a03e0  mov      x0, x26
13ba28  97ff7c72  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13ba2c  aa1903e0  mov      x0, x25
13ba30  97ff7c70  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13ba34  aa1403e0  mov      x0, x20
13ba38  aa1303e1  mov      x1, x19
13ba3c  97ff7c6d  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13ba40  912b02d6  add      x22, x22, #0xac0  ; -> 197ac0 "no_module"
13ba44  911962b5  add      x21, x21, #0x658  ; -> 197658 ": "
13ba48  aa1603e0  mov      x0, x22
13ba4c  900003d3  adrp     x19, #0x1b3000
13ba50  1280001c  mov      w28, #-1
13ba54  911ba273  add      x19, x19, #0x6e8  ; -> 1b36e8 "fail to init perrators
"
13ba58  94002235  bl       #0x14432c  ; => 14432c <cprintf>
13ba5c  aa1503e0  mov      x0, x21
13ba60  94002233  bl       #0x14432c  ; => 14432c <cprintf>
13ba64  aa1303e0  mov      x0, x19
13ba68  94002231  bl       #0x14432c  ; => 14432c <cprintf>
13ba6c  97ff52b3  bl       #0x110538  ; => 110538 <get_boot_time>
13ba70  2a0003e1  mov      w1, w0
13ba74  910e6300  add      x0, x24, #0x398
13ba78  17ffffb5  b        #0x13b94c  ; => 13b94c <update_from_sd+0x540>
13ba7c  97ff52af  bl       #0x110538  ; => 110538 <get_boot_time>
13ba80  2a0003e1  mov      w1, w0
13ba84  aa1b03e0  mov      x0, x27
13ba88  97ff7c5a  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13ba8c  aa1a03e0  mov      x0, x26
13ba90  97ff7c58  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13ba94  aa1903e0  mov      x0, x25
13ba98  97ff7c56  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13ba9c  900003c0  adrp     x0, #0x1b3000
13baa0  9119c000  add      x0, x0, #0x670  ; -> 1b3670 "File Fail... fail to check pkg
"
13baa4  97ff7c53  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13baa8  912b02d6  add      x22, x22, #0xac0  ; -> 198580
13baac  911962b5  add      x21, x21, #0x658  ; -> 197cb0
13bab0  aa1603e0  mov      x0, x22
13bab4  900003d3  adrp     x19, #0x1b3000
13bab8  1280001c  mov      w28, #-1
13babc  911c0273  add      x19, x19, #0x700  ; -> 1b3700 "update_app is not exist or is bad file
"
13bac0  9400221b  bl       #0x14432c  ; => 14432c <cprintf>
13bac4  aa1503e0  mov      x0, x21
13bac8  94002219  bl       #0x14432c  ; => 14432c <cprintf>
13bacc  17ffffe6  b        #0x13ba64  ; => 13ba64 <update_from_sd+0x658>
13bad0  97ff529a  bl       #0x110538  ; => 110538 <get_boot_time>
13bad4  2a0003e1  mov      w1, w0
13bad8  aa1903e0  mov      x0, x25
13badc  97ff7c45  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13bae0  aa1703e0  mov      x0, x23
13bae4  97ff7c43  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13bae8  aa1303e0  mov      x0, x19
13baec  97ff7c41  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13baf0  d0000340  adrp     x0, #0x1a5000
13baf4  9126a000  add      x0, x0, #0x9a8  ; -> 1a59a8 "this is secboot recovery image
"
13baf8  97ff7c3e  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13bafc  d00008a0  adrp     x0, #0x251000
13bb00  f9400361  ldr      x1, [x27]
13bb04  91400421  add      x1, x1, #1, lsl #12
13bb08  f9475400  ldr      x0, [x0, #0xea8]
13bb0c  f9000361  str      x1, [x27]
13bb10  b9400001  ldr      w1, [x0]
13bb14  51400421  sub      w1, w1, #1, lsl #12
13bb18  b9000001  str      w1, [x0]
13bb1c  17ffff0a  b        #0x13b744  ; => 13b744 <update_from_sd+0x338>
13bb20  97ff5286  bl       #0x110538  ; => 110538 <get_boot_time>
13bb24  2a0003e1  mov      w1, w0
13bb28  aa1903e0  mov      x0, x25
13bb2c  97ff7c31  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13bb30  aa1703e0  mov      x0, x23
13bb34  97ff7c2f  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13bb38  aa1303e0  mov      x0, x19
13bb3c  97ff7c2d  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13bb40  d0000340  adrp     x0, #0x1a5000
13bb44  9126a000  add      x0, x0, #0x9a8  ; -> 1a59a8 "this is secboot recovery image
"
13bb48  97ff7c2a  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13bb4c  17ffff5f  b        #0x13b8c8  ; => 13b8c8 <update_from_sd+0x4bc>
13bb50  aa1a03e0  mov      x0, x26
13bb54  b0000373  adrp     x19, #0x1a8000
13bb58  9122a273  add      x19, x19, #0x8a8  ; -> 1a88a8 "sd_init_result failed !
"
13bb5c  940021f4  bl       #0x14432c  ; => 14432c <cprintf>
13bb60  aa1903e0  mov      x0, x25
13bb64  940021f2  bl       #0x14432c  ; => 14432c <cprintf>
13bb68  aa1303e0  mov      x0, x19
13bb6c  940021f0  bl       #0x14432c  ; => 14432c <cprintf>
13bb70  97ff5272  bl       #0x110538  ; => 110538 <get_boot_time>
13bb74  2a0003e1  mov      w1, w0
13bb78  aa1b03e0  mov      x0, x27
13bb7c  97ff7c1d  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13bb80  aa1a03e0  mov      x0, x26
13bb84  97ff7c1b  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13bb88  aa1903e0  mov      x0, x25
13bb8c  97ff7c19  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13bb90  aa1303e0  mov      x0, x19
13bb94  97ff7c17  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13bb98  17ffffaa  b        #0x13ba40  ; => 13ba40 <update_from_sd+0x634>
13bb9c  aa1703e0  mov      x0, x23
13bba0  91116294  add      x20, x20, #0x458  ; -> 1a8ce0 "ist result is %d.
"
13bba4  f00002fa  adrp     x26, #0x19a000
13bba8  91004294  add      x20, x20, #0x10  ; -> 1a8cf0 ".
"
13bbac  940021e0  bl       #0x14432c  ; => 14432c <cprintf>
13bbb0  9130c35a  add      x26, x26, #0xc30  ; -> 19ac30 "%s:get secure status fail
"
13bbb4  aa1303e0  mov      x0, x19
13bbb8  940021dd  bl       #0x14432c  ; => 14432c <cprintf>
13bbbc  aa1403e1  mov      x1, x20
13bbc0  aa1a03e0  mov      x0, x26
13bbc4  940021da  bl       #0x14432c  ; => 14432c <cprintf>
13bbc8  97ff525c  bl       #0x110538  ; => 110538 <get_boot_time>
13bbcc  2a0003e1  mov      w1, w0
13bbd0  aa1903e0  mov      x0, x25
13bbd4  97ff7c07  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13bbd8  aa1703e0  mov      x0, x23
13bbdc  97ff7c05  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13bbe0  aa1303e0  mov      x0, x19
13bbe4  97ff7c03  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13bbe8  aa1a03e0  mov      x0, x26
13bbec  aa1403e1  mov      x1, x20
13bbf0  97ff7c00  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13bbf4  17ffff35  b        #0x13b8c8  ; => 13b8c8 <update_from_sd+0x4bc>
13bbf8  aa1a03e0  mov      x0, x26
13bbfc  2a0103fc  mov      w28, w1
13bc00  900003d3  adrp     x19, #0x1b3000
13bc04  940021ca  bl       #0x14432c  ; => 14432c <cprintf>
13bc08  911aa273  add      x19, x19, #0x6a8  ; -> 1b36a8 "load_recovery_from_app fail----
"
13bc0c  aa1903e0  mov      x0, x25
13bc10  940021c7  bl       #0x14432c  ; => 14432c <cprintf>
13bc14  aa1303e0  mov      x0, x19
13bc18  940021c5  bl       #0x14432c  ; => 14432c <cprintf>
13bc1c  97ff5247  bl       #0x110538  ; => 110538 <get_boot_time>
13bc20  2a0003e1  mov      w1, w0
13bc24  aa1b03e0  mov      x0, x27
13bc28  97ff7bf2  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13bc2c  aa1a03e0  mov      x0, x26
13bc30  97ff7bf0  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13bc34  aa1903e0  mov      x0, x25
13bc38  97ff7bee  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13bc3c  aa1303e0  mov      x0, x19
13bc40  97ff7bec  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13bc44  17fffed2  b        #0x13b78c  ; => 13b78c <update_from_sd+0x380>
13bc48  aa1a03e0  mov      x0, x26
13bc4c  b0000374  adrp     x20, #0x1a8000
13bc50  9121a294  add      x20, x20, #0x868  ; -> 1a8868 "%s: Get sdcard_ops Failed !
"
13bc54  940021b6  bl       #0x14432c  ; => 14432c <cprintf>
13bc58  aa1903e0  mov      x0, x25
13bc5c  940021b4  bl       #0x14432c  ; => 14432c <cprintf>
13bc60  17ffff68  b        #0x13ba00  ; => 13ba00 <update_from_sd+0x5f4>
13bc64  aa1a03e0  mov      x0, x26
13bc68  900003d3  adrp     x19, #0x1b3000
13bc6c  91194273  add      x19, x19, #0x650  ; -> 1b3650 "sdcard:no boardid_operators
"
13bc70  940021af  bl       #0x14432c  ; => 14432c <cprintf>
13bc74  aa1903e0  mov      x0, x25
13bc78  940021ad  bl       #0x14432c  ; => 14432c <cprintf>
13bc7c  17ffffbb  b        #0x13bb68  ; => 13bb68 <update_from_sd+0x75c>
13bc80  912b02d7  add      x23, x22, #0xac0
13bc84  911962b4  add      x20, x21, #0x658
13bc88  aa1703e0  mov      x0, x23
13bc8c  d0000353  adrp     x19, #0x1a5000
13bc90  91234273  add      x19, x19, #0x8d0  ; -> 1a58d0 "alloc vrl failed!
"
13bc94  940021a6  bl       #0x14432c  ; => 14432c <cprintf>
13bc98  aa1403e0  mov      x0, x20
13bc9c  940021a4  bl       #0x14432c  ; => 14432c <cprintf>
13bca0  aa1303e0  mov      x0, x19
13bca4  940021a2  bl       #0x14432c  ; => 14432c <cprintf>
13bca8  97ff5224  bl       #0x110538  ; => 110538 <get_boot_time>
13bcac  2a0003e1  mov      w1, w0
13bcb0  910e6300  add      x0, x24, #0x398
13bcb4  97ff7bcf  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13bcb8  aa1703e0  mov      x0, x23
13bcbc  97ff7bcd  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13bcc0  aa1403e0  mov      x0, x20
13bcc4  97ff7bcb  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13bcc8  aa1303e0  mov      x0, x19
13bccc  97ff7bc9  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13bcd0  17fffefe  b        #0x13b8c8  ; => 13b8c8 <update_from_sd+0x4bc>
13bcd4  aa1703e0  mov      x0, x23
13bcd8  b00002d4  adrp     x20, #0x194000
13bcdc  91128294  add      x20, x20, #0x4a0  ; -> 1944a0 "can not get secboot_ops!
"
13bce0  94002193  bl       #0x14432c  ; => 14432c <cprintf>
13bce4  aa1303e0  mov      x0, x19
13bce8  94002191  bl       #0x14432c  ; => 14432c <cprintf>
13bcec  aa1403e0  mov      x0, x20
13bcf0  9400218f  bl       #0x14432c  ; => 14432c <cprintf>
13bcf4  97ff5211  bl       #0x110538  ; => 110538 <get_boot_time>
13bcf8  2a0003e1  mov      w1, w0
13bcfc  aa1903e0  mov      x0, x25
13bd00  97ff7bbc  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13bd04  aa1703e0  mov      x0, x23
13bd08  97ff7bba  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13bd0c  aa1303e0  mov      x0, x19
13bd10  97ff7bb8  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13bd14  aa1403e0  mov      x0, x20
13bd18  97ff7bb6  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13bd1c  17fffeeb  b        #0x13b8c8  ; => 13b8c8 <update_from_sd+0x4bc>
13bd20  aa1a03e0  mov      x0, x26
13bd24  b0000373  adrp     x19, #0x1a8000
13bd28  9123a273  add      x19, x19, #0x8e8  ; -> 1a88e8 "%s: Get fat_operators Failed !
"
13bd2c  94002180  bl       #0x14432c  ; => 14432c <cprintf>
13bd30  aa1903e0  mov      x0, x25
13bd34  9400217e  bl       #0x14432c  ; => 14432c <cprintf>
13bd38  aa1703e1  mov      x1, x23
13bd3c  aa1303e0  mov      x0, x19
13bd40  9400217b  bl       #0x14432c  ; => 14432c <cprintf>
13bd44  97ff51fd  bl       #0x110538  ; => 110538 <get_boot_time>
13bd48  2a0003e1  mov      w1, w0
13bd4c  aa1b03e0  mov      x0, x27
13bd50  97ff7ba8  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13bd54  aa1a03e0  mov      x0, x26
13bd58  97ff7ba6  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13bd5c  aa1903e0  mov      x0, x25
13bd60  97ff7ba4  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13bd64  aa1303e0  mov      x0, x19
13bd68  aa1703e1  mov      x1, x23
13bd6c  97ff7ba1  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13bd70  17ffff34  b        #0x13ba40  ; => 13ba40 <update_from_sd+0x634>
