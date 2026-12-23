0f7610  a9b97bfd  stp      x29, x30, [sp, #-0x70]!
0f7614  910003fd  mov      x29, sp
0f7618  a90363f7  stp      x23, x24, [sp, #0x30]
0f761c  a9025bf5  stp      x21, x22, [sp, #0x20]
0f7620  d0000b38  adrp     x24, #0x25d000
0f7624  f00004d6  adrp     x22, #0x192000
0f7628  910902c0  add      x0, x22, #0x240
0f762c  a90153f3  stp      x19, x20, [sp, #0x10]
0f7630  a9046bf9  stp      x25, x26, [sp, #0x40]
0f7634  a90573fb  stp      x27, x28, [sp, #0x50]
0f7638  f9408717  ldr      x23, [x24, #0x108]
0f763c  94013185  bl       #0x143c50  ; => 143c50 <get_operators>
0f7640  b4000ee0  cbz      x0, #0xf781c
0f7644  f9401000  ldr      x0, [x0, #0x20]
0f7648  d63f0000  blr      x0
0f764c  2a0003f3  mov      w19, w0
0f7650  b94006e1  ldr      w1, [x23, #4]
0f7654  7100043f  cmp      w1, #1
0f7658  54000ea0  b.eq     #0xf782c  ; => 0f782c <load_kernel+0x21c>
0f765c  7100083f  cmp      w1, #2
0f7660  54001500  b.eq     #0xf7900  ; => 0f7900 <load_kernel+0x2f0>
0f7664  71000c3f  cmp      w1, #3
0f7668  54000120  b.eq     #0xf768c  ; => 0f768c <load_kernel+0x7c>
0f766c  52800000  mov      w0, #0
0f7670  a94153f3  ldp      x19, x20, [sp, #0x10]
0f7674  a9425bf5  ldp      x21, x22, [sp, #0x20]
0f7678  a94363f7  ldp      x23, x24, [sp, #0x30]
0f767c  a9446bf9  ldp      x25, x26, [sp, #0x40]
0f7680  a94573fb  ldp      x27, x28, [sp, #0x50]
0f7684  a8c77bfd  ldp      x29, x30, [sp], #0x70
0f7688  d65f03c0  ret      
0f768c  900004fb  adrp     x27, #0x193000
0f7690  f0000579  adrp     x25, #0x1a6000
0f7694  9133637b  add      x27, x27, #0xcd8  ; -> 193cd8 "recovery2"
0f7698  90000515  adrp     x21, #0x197000
0f769c  d000047a  adrp     x26, #0x185000
0f76a0  d0000560  adrp     x0, #0x1a5000
0f76a4  91340000  add      x0, x0, #0xd00  ; -> 1a5d00 "trustfirmware"
0f76a8  9401316a  bl       #0x143c50  ; => 143c50 <get_operators>
0f76ac  b4001a00  cbz      x0, #0xf79ec
0f76b0  f9400000  ldr      x0, [x0]
0f76b4  d63f0000  blr      x0
0f76b8  35000ec0  cbnz     w0, #0xf7890
0f76bc  d00004e0  adrp     x0, #0x195000
0f76c0  911e6000  add      x0, x0, #0x798  ; -> 195798 "teeos"
0f76c4  94013163  bl       #0x143c50  ; => 143c50 <get_operators>
0f76c8  b4001680  cbz      x0, #0xf7998
0f76cc  f9400000  ldr      x0, [x0]
0f76d0  d0000ad3  adrp     x19, #0x251000
0f76d4  d63f0000  blr      x0
0f76d8  f9439a61  ldr      x1, [x19, #0x730]
0f76dc  f9000020  str      x0, [x1]
0f76e0  b4000e20  cbz      x0, #0xf78a4
0f76e4  911b0322  add      x2, x25, #0x6c0
0f76e8  911962bc  add      x28, x21, #0x658
0f76ec  aa0203e0  mov      x0, x2
0f76f0  f90037a2  str      x2, [x29, #0x68]
0f76f4  d0000574  adrp     x20, #0x1a5000
0f76f8  9401330d  bl       #0x14432c  ; => 14432c <cprintf>
0f76fc  9135a294  add      x20, x20, #0xd68  ; -> 1a5d68 "teeos load addr is %x
"
0f7700  aa1c03e0  mov      x0, x28
0f7704  9401330a  bl       #0x14432c  ; => 14432c <cprintf>
0f7708  f9439a73  ldr      x19, [x19, #0x730]
0f770c  aa1403e0  mov      x0, x20
0f7710  f9400261  ldr      x1, [x19]
0f7714  94013306  bl       #0x14432c  ; => 14432c <cprintf>
0f7718  94006388  bl       #0x110538  ; => 110538 <get_boot_time>
0f771c  2a0003e1  mov      w1, w0
0f7720  910e6340  add      x0, x26, #0x398
0f7724  94008d33  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f7728  f94037a2  ldr      x2, [x29, #0x68]
0f772c  aa0203e0  mov      x0, x2
0f7730  94008d30  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f7734  aa1c03e0  mov      x0, x28
0f7738  94008d2e  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f773c  f9400261  ldr      x1, [x19]
0f7740  aa1403e0  mov      x0, x20
0f7744  94008d2b  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f7748  b00004e0  adrp     x0, #0x194000
0f774c  910ea000  add      x0, x0, #0x3a8  ; -> 1943a8 "partition"
0f7750  94013140  bl       #0x143c50  ; => 143c50 <get_operators>
0f7754  aa0003f4  mov      x20, x0
0f7758  b40027a0  cbz      x0, #0xf7c4c
0f775c  f9400001  ldr      x1, [x0]
0f7760  aa1b03e0  mov      x0, x27
0f7764  d63f0020  blr      x1
0f7768  aa0003f3  mov      x19, x0
0f776c  b40025e0  cbz      x0, #0xf7c28
0f7770  97fffa7e  bl       #0xf6168  ; => 0f6168 <load_kernel_head>
0f7774  aa0003fb  mov      x27, x0
0f7778  b4001640  cbz      x0, #0xf7a40
0f777c  aa1303e0  mov      x0, x19
0f7780  97fffdcc  bl       #0xf6eb0  ; => 0f6eb0 <load_and_verify_image>
0f7784  2a0003f3  mov      w19, w0
0f7788  350005e0  cbnz     w0, #0xf7844
0f778c  d0000560  adrp     x0, #0x1a5000
0f7790  91386000  add      x0, x0, #0xe18  ; -> 1a5e18 "seccfg"
0f7794  9401312f  bl       #0x143c50  ; => 143c50 <get_operators>
0f7798  aa0003f4  mov      x20, x0
0f779c  b4001be0  cbz      x0, #0xf7b18
0f77a0  f9400000  ldr      x0, [x0]
0f77a4  d63f0000  blr      x0
0f77a8  34fff620  cbz      w0, #0xf766c
0f77ac  911b0339  add      x25, x25, #0x6c0  ; -> 1a66c0 "load_kernel"
0f77b0  911962b5  add      x21, x21, #0x658  ; -> 197658 ": "
0f77b4  aa1903e0  mov      x0, x25
0f77b8  d0000574  adrp     x20, #0x1a5000
0f77bc  91390294  add      x20, x20, #0xe40  ; -> 1a5e40 "do security prepare cfg failed
"
0f77c0  940132db  bl       #0x14432c  ; => 14432c <cprintf>
0f77c4  aa1503e0  mov      x0, x21
0f77c8  940132d9  bl       #0x14432c  ; => 14432c <cprintf>
0f77cc  aa1403e0  mov      x0, x20
0f77d0  940132d7  bl       #0x14432c  ; => 14432c <cprintf>
0f77d4  94006359  bl       #0x110538  ; => 110538 <get_boot_time>
0f77d8  2a0003e1  mov      w1, w0
0f77dc  910e6340  add      x0, x26, #0x398
0f77e0  94008d04  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f77e4  aa1903e0  mov      x0, x25
0f77e8  94008d02  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f77ec  aa1503e0  mov      x0, x21
0f77f0  94008d00  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f77f4  aa1403e0  mov      x0, x20
0f77f8  94008cfe  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f77fc  2a1303e0  mov      w0, w19
0f7800  a94153f3  ldp      x19, x20, [sp, #0x10]
0f7804  a9425bf5  ldp      x21, x22, [sp, #0x20]
0f7808  a94363f7  ldp      x23, x24, [sp, #0x30]
0f780c  a9446bf9  ldp      x25, x26, [sp, #0x40]
0f7810  a94573fb  ldp      x27, x28, [sp, #0x50]
0f7814  a8c77bfd  ldp      x29, x30, [sp], #0x70
0f7818  d65f03c0  ret      
0f781c  b94006e1  ldr      w1, [x23, #4]
0f7820  2a0003f3  mov      w19, w0
0f7824  7100043f  cmp      w1, #1
0f7828  54fff1a1  b.ne     #0xf765c  ; => 0f765c <load_kernel+0x4c>
0f782c  f00004fb  adrp     x27, #0x196000
0f7830  f0000579  adrp     x25, #0x1a6000
0f7834  9121437b  add      x27, x27, #0x850  ; -> 196850 "boot"
0f7838  90000515  adrp     x21, #0x197000
0f783c  d000047a  adrp     x26, #0x185000
0f7840  17ffff98  b        #0xf76a0  ; => 0f76a0 <load_kernel+0x90>
0f7844  9400633d  bl       #0x110538  ; => 110538 <get_boot_time>
0f7848  2a0003e1  mov      w1, w0
0f784c  910e6340  add      x0, x26, #0x398
0f7850  94008ce8  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f7854  911b0320  add      x0, x25, #0x6c0
0f7858  94008ce6  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f785c  911962a0  add      x0, x21, #0x658
0f7860  94008ce4  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f7864  f0000560  adrp     x0, #0x1a6000
0f7868  912ce000  add      x0, x0, #0xb38  ; -> 1a6b38 "load_and_verify_image verification fail!
"
0f786c  94008ce1  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f7870  2a1303e0  mov      w0, w19
0f7874  a94153f3  ldp      x19, x20, [sp, #0x10]
0f7878  a9425bf5  ldp      x21, x22, [sp, #0x20]
0f787c  a94363f7  ldp      x23, x24, [sp, #0x30]
0f7880  a9446bf9  ldp      x25, x26, [sp, #0x40]
0f7884  a94573fb  ldp      x27, x28, [sp, #0x50]
0f7888  a8c77bfd  ldp      x29, x30, [sp], #0x70
0f788c  d65f03c0  ret      
0f7890  528001a0  mov      w0, #0xd
0f7894  528001e1  mov      w1, #0xf
0f7898  52800042  mov      w2, #2
0f789c  940022ad  bl       #0x100350  ; => 100350 <hw_error_print>
0f78a0  17ffff87  b        #0xf76bc  ; => 0f76bc <load_kernel+0xac>
0f78a4  911b0322  add      x2, x25, #0x6c0
0f78a8  911962bc  add      x28, x21, #0x658
0f78ac  aa0203e0  mov      x0, x2
0f78b0  f90037a2  str      x2, [x29, #0x68]
0f78b4  d0000574  adrp     x20, #0x1a5000
0f78b8  9401329d  bl       #0x14432c  ; => 14432c <cprintf>
0f78bc  91354294  add      x20, x20, #0xd50  ; -> 1a5d50 "load teeosimage failed
"
0f78c0  aa1c03e0  mov      x0, x28
0f78c4  9401329a  bl       #0x14432c  ; => 14432c <cprintf>
0f78c8  aa1403e0  mov      x0, x20
0f78cc  94013298  bl       #0x14432c  ; => 14432c <cprintf>
0f78d0  9400631a  bl       #0x110538  ; => 110538 <get_boot_time>
0f78d4  2a0003e1  mov      w1, w0
0f78d8  910e6340  add      x0, x26, #0x398
0f78dc  94008cc5  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f78e0  f94037a2  ldr      x2, [x29, #0x68]
0f78e4  aa0203e0  mov      x0, x2
0f78e8  94008cc2  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f78ec  aa1c03e0  mov      x0, x28
0f78f0  94008cc0  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f78f4  aa1403e0  mov      x0, x20
0f78f8  94008cbe  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f78fc  17ffff7a  b        #0xf76e4  ; => 0f76e4 <load_kernel+0xd4>
0f7900  97fdd262  bl       #0x6c288  ; => 06c288 <get_erecovery_damage_flag>
0f7904  7100041f  cmp      w0, #1
0f7908  f0000579  adrp     x25, #0x1a6000
0f790c  54000fc0  b.eq     #0xf7b04  ; => 0f7b04 <load_kernel+0x4f4>
0f7910  71010a7f  cmp      w19, #0x42
0f7914  54001580  b.eq     #0xf7bc4  ; => 0f7bc4 <load_kernel+0x5b4>
0f7918  b00004fb  adrp     x27, #0x194000
0f791c  90000515  adrp     x21, #0x197000
0f7920  9105c37b  add      x27, x27, #0x170  ; -> 194170 "recovery"
0f7924  d000047a  adrp     x26, #0x185000
0f7928  f0000ac0  adrp     x0, #0x252000
0f792c  f9405000  ldr      x0, [x0, #0xa0]
0f7930  b9400000  ldr      w0, [x0]
0f7934  7100041f  cmp      w0, #1
0f7938  54ffeb41  b.ne     #0xf76a0  ; => 0f76a0 <load_kernel+0x90>
0f793c  911b033b  add      x27, x25, #0x6c0
0f7940  911962b4  add      x20, x21, #0x658
0f7944  aa1b03e0  mov      x0, x27
0f7948  f0000573  adrp     x19, #0x1a6000
0f794c  912c2273  add      x19, x19, #0xb08  ; -> 1a6b08 "do hisute-rescue from erecovery image in emmc
"
0f7950  94013277  bl       #0x14432c  ; => 14432c <cprintf>
0f7954  aa1403e0  mov      x0, x20
0f7958  94013275  bl       #0x14432c  ; => 14432c <cprintf>
0f795c  aa1303e0  mov      x0, x19
0f7960  94013273  bl       #0x14432c  ; => 14432c <cprintf>
0f7964  940062f5  bl       #0x110538  ; => 110538 <get_boot_time>
0f7968  2a0003e1  mov      w1, w0
0f796c  910e6340  add      x0, x26, #0x398
0f7970  94008ca0  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f7974  aa1b03e0  mov      x0, x27
0f7978  900004fb  adrp     x27, #0x193000
0f797c  9133637b  add      x27, x27, #0xcd8  ; -> 193cd8 "recovery2"
0f7980  94008c9c  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f7984  aa1403e0  mov      x0, x20
0f7988  94008c9a  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f798c  aa1303e0  mov      x0, x19
0f7990  94008c98  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f7994  17ffff43  b        #0xf76a0  ; => 0f76a0 <load_kernel+0x90>
0f7998  911b033c  add      x28, x25, #0x6c0
0f799c  911962b4  add      x20, x21, #0x658
0f79a0  aa1c03e0  mov      x0, x28
0f79a4  d0000573  adrp     x19, #0x1a5000
0f79a8  9134c273  add      x19, x19, #0xd30  ; -> 1a5d30 "can not get loadteeos_ops
"
0f79ac  94013260  bl       #0x14432c  ; => 14432c <cprintf>
0f79b0  aa1403e0  mov      x0, x20
0f79b4  9401325e  bl       #0x14432c  ; => 14432c <cprintf>
0f79b8  aa1303e0  mov      x0, x19
0f79bc  9401325c  bl       #0x14432c  ; => 14432c <cprintf>
0f79c0  940062de  bl       #0x110538  ; => 110538 <get_boot_time>
0f79c4  2a0003e1  mov      w1, w0
0f79c8  910e6340  add      x0, x26, #0x398
0f79cc  94008c89  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f79d0  aa1c03e0  mov      x0, x28
0f79d4  94008c87  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f79d8  aa1403e0  mov      x0, x20
0f79dc  94008c85  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f79e0  aa1303e0  mov      x0, x19
0f79e4  94008c83  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f79e8  17ffff58  b        #0xf7748  ; => 0f7748 <load_kernel+0x138>
0f79ec  911b033c  add      x28, x25, #0x6c0
0f79f0  911962b4  add      x20, x21, #0x658
0f79f4  aa1c03e0  mov      x0, x28
0f79f8  d0000573  adrp     x19, #0x1a5000
0f79fc  91344273  add      x19, x19, #0xd10  ; -> 1a5d10 "can not get loadbl31_ops
"
0f7a00  9401324b  bl       #0x14432c  ; => 14432c <cprintf>
0f7a04  aa1403e0  mov      x0, x20
0f7a08  94013249  bl       #0x14432c  ; => 14432c <cprintf>
0f7a0c  aa1303e0  mov      x0, x19
0f7a10  94013247  bl       #0x14432c  ; => 14432c <cprintf>
0f7a14  940062c9  bl       #0x110538  ; => 110538 <get_boot_time>
0f7a18  2a0003e1  mov      w1, w0
0f7a1c  910e6340  add      x0, x26, #0x398
0f7a20  94008c74  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f7a24  aa1c03e0  mov      x0, x28
0f7a28  94008c72  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f7a2c  aa1403e0  mov      x0, x20
0f7a30  94008c70  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f7a34  aa1303e0  mov      x0, x19
0f7a38  94008c6e  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f7a3c  17ffff20  b        #0xf76bc  ; => 0f76bc <load_kernel+0xac>
0f7a40  910902c0  add      x0, x22, #0x240
0f7a44  94013083  bl       #0x143c50  ; => 143c50 <get_operators>
0f7a48  b4000940  cbz      x0, #0xf7b70
0f7a4c  f9400000  ldr      x0, [x0]
0f7a50  b4000900  cbz      x0, #0xf7b70
0f7a54  d63f0000  blr      x0
0f7a58  350002a0  cbnz     w0, #0xf7aac
0f7a5c  b94006e0  ldr      w0, [x23, #4]
0f7a60  51000400  sub      w0, w0, #1
0f7a64  7100041f  cmp      w0, #1
0f7a68  54000228  b.hi     #0xf7aac  ; => 0f7aac <load_kernel+0x49c>
0f7a6c  52800060  mov      w0, #3
0f7a70  97fffcc8  bl       #0xf6d90  ; => 0f6d90 <reset_boot_mode>
0f7a74  f9408702  ldr      x2, [x24, #0x108]
0f7a78  900004e0  adrp     x0, #0x193000
0f7a7c  f9400281  ldr      x1, [x20]
0f7a80  52800063  mov      w3, #3
0f7a84  91336000  add      x0, x0, #0xcd8  ; -> 193cd8 "recovery2"
0f7a88  b9000443  str      w3, [x2, #4]
0f7a8c  d63f0020  blr      x1
0f7a90  aa0003f3  mov      x19, x0
0f7a94  b4000ca0  cbz      x0, #0xf7c28
0f7a98  d0000ac1  adrp     x1, #0x251000
0f7a9c  f940b421  ldr      x1, [x1, #0x168]
0f7aa0  f900003b  str      x27, [x1]
0f7aa4  97fff9b1  bl       #0xf6168  ; => 0f6168 <load_kernel_head>
0f7aa8  b5ffe6a0  cbnz     x0, #0xf777c
0f7aac  911b0339  add      x25, x25, #0x6c0  ; -> 1a66c0 "load_kernel"
0f7ab0  911962b5  add      x21, x21, #0x658  ; -> 197658 ": "
0f7ab4  aa1903e0  mov      x0, x25
0f7ab8  f0000573  adrp     x19, #0x1a6000
0f7abc  9125c273  add      x19, x19, #0x970  ; -> 1a6970 "get kernel head fail!
"
0f7ac0  9401321b  bl       #0x14432c  ; => 14432c <cprintf>
0f7ac4  aa1503e0  mov      x0, x21
0f7ac8  94013219  bl       #0x14432c  ; => 14432c <cprintf>
0f7acc  aa1303e0  mov      x0, x19
0f7ad0  94013217  bl       #0x14432c  ; => 14432c <cprintf>
0f7ad4  94006299  bl       #0x110538  ; => 110538 <get_boot_time>
0f7ad8  2a0003e1  mov      w1, w0
0f7adc  910e6340  add      x0, x26, #0x398
0f7ae0  94008c44  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f7ae4  aa1903e0  mov      x0, x25
0f7ae8  94008c42  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f7aec  aa1503e0  mov      x0, x21
0f7af0  94008c40  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f7af4  aa1303e0  mov      x0, x19
0f7af8  94008c3e  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f7afc  12800000  mov      w0, #-1
0f7b00  17fffedc  b        #0xf7670  ; => 0f7670 <load_kernel+0x60>
0f7b04  b00004fb  adrp     x27, #0x194000
0f7b08  90000515  adrp     x21, #0x197000
0f7b0c  9105c37b  add      x27, x27, #0x170  ; -> 194170 "recovery"
0f7b10  d000047a  adrp     x26, #0x185000
0f7b14  17fffee3  b        #0xf76a0  ; => 0f76a0 <load_kernel+0x90>
0f7b18  911b0339  add      x25, x25, #0x6c0  ; -> 1a6d80
0f7b1c  911962b5  add      x21, x21, #0x658  ; -> 197658 ": "
0f7b20  aa1903e0  mov      x0, x25
0f7b24  d0000573  adrp     x19, #0x1a5000
0f7b28  91388273  add      x19, x19, #0xe20  ; -> 1a5e20 "can not get sec_cfg_ops!
"
0f7b2c  94013200  bl       #0x14432c  ; => 14432c <cprintf>
0f7b30  aa1503e0  mov      x0, x21
0f7b34  940131fe  bl       #0x14432c  ; => 14432c <cprintf>
0f7b38  aa1303e0  mov      x0, x19
0f7b3c  940131fc  bl       #0x14432c  ; => 14432c <cprintf>
0f7b40  9400627e  bl       #0x110538  ; => 110538 <get_boot_time>
0f7b44  2a0003e1  mov      w1, w0
0f7b48  910e6340  add      x0, x26, #0x398
0f7b4c  94008c29  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f7b50  aa1903e0  mov      x0, x25
0f7b54  94008c27  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f7b58  aa1503e0  mov      x0, x21
0f7b5c  94008c25  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f7b60  aa1303e0  mov      x0, x19
0f7b64  94008c23  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f7b68  2a1403e0  mov      w0, w20
0f7b6c  17fffec1  b        #0xf7670  ; => 0f7670 <load_kernel+0x60>
0f7b70  911b0336  add      x22, x25, #0x6c0
0f7b74  911962b4  add      x20, x21, #0x658
0f7b78  aa1603e0  mov      x0, x22
0f7b7c  f0000513  adrp     x19, #0x19a000
0f7b80  913ee273  add      x19, x19, #0xfb8  ; -> 19afb8 "bad preboot_ops
"
0f7b84  940131ea  bl       #0x14432c  ; => 14432c <cprintf>
0f7b88  aa1403e0  mov      x0, x20
0f7b8c  940131e8  bl       #0x14432c  ; => 14432c <cprintf>
0f7b90  aa1303e0  mov      x0, x19
0f7b94  940131e6  bl       #0x14432c  ; => 14432c <cprintf>
0f7b98  94006268  bl       #0x110538  ; => 110538 <get_boot_time>
0f7b9c  2a0003e1  mov      w1, w0
0f7ba0  910e6340  add      x0, x26, #0x398
0f7ba4  94008c13  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f7ba8  aa1603e0  mov      x0, x22
0f7bac  94008c11  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f7bb0  aa1403e0  mov      x0, x20
0f7bb4  94008c0f  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f7bb8  aa1303e0  mov      x0, x19
0f7bbc  94008c0d  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f7bc0  17ffffbb  b        #0xf7aac  ; => 0f7aac <load_kernel+0x49c>
0f7bc4  911b033b  add      x27, x25, #0x6c0
0f7bc8  90000515  adrp     x21, #0x197000
0f7bcc  aa1b03e0  mov      x0, x27
0f7bd0  911962b4  add      x20, x21, #0x658
0f7bd4  f0000573  adrp     x19, #0x1a6000
0f7bd8  d000047a  adrp     x26, #0x185000
0f7bdc  940131d4  bl       #0x14432c  ; => 14432c <cprintf>
0f7be0  912b6273  add      x19, x19, #0xad8  ; -> 1a6ad8 "do force-upgrade from erecovery image in emmc!
"
0f7be4  aa1403e0  mov      x0, x20
0f7be8  940131d1  bl       #0x14432c  ; => 14432c <cprintf>
0f7bec  aa1303e0  mov      x0, x19
0f7bf0  940131cf  bl       #0x14432c  ; => 14432c <cprintf>
0f7bf4  94006251  bl       #0x110538  ; => 110538 <get_boot_time>
0f7bf8  2a0003e1  mov      w1, w0
0f7bfc  910e6340  add      x0, x26, #0x398
0f7c00  94008bfc  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f7c04  aa1b03e0  mov      x0, x27
0f7c08  900004fb  adrp     x27, #0x193000
0f7c0c  9133637b  add      x27, x27, #0xcd8  ; -> 193cd8 "recovery2"
0f7c10  94008bf8  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f7c14  aa1403e0  mov      x0, x20
0f7c18  94008bf6  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f7c1c  aa1303e0  mov      x0, x19
0f7c20  94008bf4  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f7c24  17ffff41  b        #0xf7928  ; => 0f7928 <load_kernel+0x318>
0f7c28  911b0339  add      x25, x25, #0x6c0  ; -> 1a7440 "rofile volt is overflow please make sure modify range is +-100mv and little step is 6.1mv "
0f7c2c  911962b5  add      x21, x21, #0x658  ; -> 197658 ": "
0f7c30  aa1903e0  mov      x0, x25
0f7c34  f0000573  adrp     x19, #0x1a6000
0f7c38  91256273  add      x19, x19, #0x958  ; -> 1a6958 "can't find ptn boot
"
0f7c3c  940131bc  bl       #0x14432c  ; => 14432c <cprintf>
0f7c40  aa1503e0  mov      x0, x21
0f7c44  940131ba  bl       #0x14432c  ; => 14432c <cprintf>
0f7c48  17ffffa1  b        #0xf7acc  ; => 0f7acc <load_kernel+0x4bc>
0f7c4c  911b0339  add      x25, x25, #0x6c0  ; -> 1a7b00 "buck3 output current over limit"
0f7c50  911962b5  add      x21, x21, #0x658  ; -> 197cb0
0f7c54  aa1903e0  mov      x0, x25
0f7c58  b00004f3  adrp     x19, #0x194000
0f7c5c  91324273  add      x19, x19, #0xc90  ; -> 194c90 "can not get partition_ops!
"
0f7c60  940131b3  bl       #0x14432c  ; => 14432c <cprintf>
0f7c64  aa1503e0  mov      x0, x21
0f7c68  940131b1  bl       #0x14432c  ; => 14432c <cprintf>
0f7c6c  17ffff98  b        #0xf7acc  ; => 0f7acc <load_kernel+0x4bc>
copy_dts:
0f7c70  a9bd7bfd  stp      x29, x30, [sp, #-0x30]!
0f7c74  910003fd  mov      x29, sp
0f7c78  a90153f3  stp      x19, x20, [sp, #0x10]
0f7c7c  aa0003f3  mov      x19, x0
