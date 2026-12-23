0dfd80  a9b07bfd  stp      x29, x30, [sp, #-0x100]!
0dfd84  eb1f003f  cmp      x1, xzr
0dfd88  910003fd  mov      x29, sp
0dfd8c  a9025bf5  stp      x21, x22, [sp, #0x20]
0dfd90  aa0103f5  mov      x21, x1
0dfd94  1a9f17e1  cset     w1, eq
0dfd98  eb1f005f  cmp      x2, xzr
0dfd9c  aa0003f6  mov      x22, x0
0dfda0  1a9f17e4  cset     w4, eq
0dfda4  a90153f3  stp      x19, x20, [sp, #0x10]
0dfda8  a90573fb  stp      x27, x28, [sp, #0x50]
0dfdac  a90363f7  stp      x23, x24, [sp, #0x30]
0dfdb0  a9046bf9  stp      x25, x26, [sp, #0x40]
0dfdb4  2a040024  orr      w4, w1, w4
0dfdb8  aa0203f3  mov      x19, x2
0dfdbc  aa0303fc  mov      x28, x3
0dfdc0  35000a44  cbnz     w4, #0xdff08
0dfdc4  b4000a20  cbz      x0, #0xdff08
0dfdc8  b00005a1  adrp     x1, #0x194000
0dfdcc  52800402  mov      w2, #0x20
0dfdd0  911bc021  add      x1, x1, #0x6f0  ; -> 1946f0 "xloader"
0dfdd4  aa1303e0  mov      x0, x19
0dfdd8  940196f5  bl       #0x1459ac  ; => 1459ac <strncmp>
0dfddc  2a0003f7  mov      w23, w0
0dfde0  52800021  mov      w1, #1
0dfde4  aa1303e0  mov      x0, x19
0dfde8  97fff7ee  bl       #0xddda0  ; => 0ddda0 <SecBoot_CheckBootupAddition>
0dfdec  2a0003fb  mov      w27, w0
0dfdf0  52800021  mov      w1, #1
0dfdf4  aa1303e0  mov      x0, x19
0dfdf8  97fff914  bl       #0xde248  ; => 0de248 <SecBoot_CheckPreloadAddition>
0dfdfc  2a0003fa  mov      w26, w0
0dfe00  aa1303e0  mov      x0, x19
0dfe04  97fff539  bl       #0xdd2e8  ; => 0dd2e8 <SecBoot_GetImgGrpID>
0dfe08  2a0003f9  mov      w25, w0
0dfe0c  9101f3a0  add      x0, x29, #0x7c
0dfe10  97fff967  bl       #0xde3ac  ; => 0de3ac <SecBoot_GetSecCfg>
0dfe14  2a0003f4  mov      w20, w0
0dfe18  35000c20  cbnz     w0, #0xdff9c
0dfe1c  d0000b80  adrp     x0, #0x251000
0dfe20  6b1f02ff  cmp      w23, wzr
0dfe24  d0000b98  adrp     x24, #0x251000
0dfe28  1a9f17f7  cset     w23, eq
0dfe2c  f9454c00  ldr      x0, [x0, #0xa98]
0dfe30  f9400000  ldr      x0, [x0]
0dfe34  f9400000  ldr      x0, [x0]
0dfe38  d63f0000  blr      x0
0dfe3c  b9006fa0  str      w0, [x29, #0x6c]
0dfe40  f945cb01  ldr      x1, [x24, #0xb90]
0dfe44  aa1303e2  mov      x2, x19
0dfe48  b94002c0  ldr      w0, [x22]
0dfe4c  b9400021  ldr      w1, [x1]
0dfe50  97fffacf  bl       #0xde98c  ; => 0de98c <SecBoot_VrlCopy>
0dfe54  35000ee0  cbnz     w0, #0xe0030
0dfe58  52800020  mov      w0, #1
0dfe5c  b9000380  str      w0, [x28]
0dfe60  b9407fa0  ldr      w0, [x29, #0x7c]
0dfe64  7100081f  cmp      w0, #2
0dfe68  54001440  b.eq     #0xe00f0  ; => 0e00f0 <hisi_secboot_download_verification+0x370>
0dfe6c  b9406fa0  ldr      w0, [x29, #0x6c]
0dfe70  7100041f  cmp      w0, #1
0dfe74  54001140  b.eq     #0xe009c  ; => 0e009c <hisi_secboot_download_verification+0x31c>
0dfe78  f945cb19  ldr      x25, [x24, #0xb90]
0dfe7c  910203a2  add      x2, x29, #0x80
0dfe80  aa1303e1  mov      x1, x19
0dfe84  52800023  mov      w3, #1
0dfe88  b9400320  ldr      w0, [x25]
0dfe8c  97fff821  bl       #0xddf10  ; => 0ddf10 <SecBoot_GetVrlAdditionData>
0dfe90  12800002  mov      w2, #-1
0dfe94  35000740  cbnz     w0, #0xdff7c
0dfe98  b9408ba0  ldr      w0, [x29, #0x88]
0dfe9c  350018a0  cbnz     w0, #0xe01b0
0dfea0  b9407fa0  ldr      w0, [x29, #0x7c]
0dfea4  34001560  cbz      w0, #0xe0150
0dfea8  34001e77  cbz      w23, #0xe0274
0dfeac  f9404ba1  ldr      x1, [x29, #0x90]
0dfeb0  aa1303e0  mov      x0, x19
0dfeb4  97fff79c  bl       #0xddd24  ; => 0ddd24 <SecBoot_UpdateAdditionBitMap>
0dfeb8  9400c1a0  bl       #0x110538  ; => 110538 <get_boot_time>
0dfebc  2a0003e1  mov      w1, w0
0dfec0  d0000520  adrp     x0, #0x185000
0dfec4  910e6000  add      x0, x0, #0x398  ; -> 185398 "[%d ms]"
0dfec8  9400eb4a  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0dfecc  f0000600  adrp     x0, #0x1a2000
0dfed0  91330000  add      x0, x0, #0xcc0  ; -> 1a2cc0 "secureboot"
0dfed4  9400eb47  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0dfed8  900005c0  adrp     x0, #0x197000
0dfedc  91196000  add      x0, x0, #0x658  ; -> 197658 ": "
0dfee0  9400eb44  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0dfee4  b0000502  adrp     x2, #0x180000
0dfee8  90000620  adrp     x0, #0x1a3000
0dfeec  910c0042  add      x2, x2, #0x300  ; -> 180300 "hisi_secboot_check_baseptn"
0dfef0  9121c000  add      x0, x0, #0x870  ; -> 1a3870 "%s %s ok!
"
0dfef4  aa1303e1  mov      x1, x19
0dfef8  9102a042  add      x2, x2, #0xa8  ; -> 1803a8 "hisi_secboot_download_verification"
0dfefc  9400eb3d  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0dff00  52800002  mov      w2, #0
0dff04  1400001e  b        #0xdff7c  ; => 0dff7c <hisi_secboot_download_verification+0x1fc>
0dff08  f0000616  adrp     x22, #0x1a2000
0dff0c  900005d5  adrp     x21, #0x197000
0dff10  913302d6  add      x22, x22, #0xcc0  ; -> 1a2cc0 "secureboot"
0dff14  911962b5  add      x21, x21, #0x658  ; -> 197658 ": "
0dff18  aa1603e0  mov      x0, x22
0dff1c  90000634  adrp     x20, #0x1a3000
0dff20  911e8294  add      x20, x20, #0x7a0  ; -> 1a37a0 "%s: image is null,check it out.
"
0dff24  94019102  bl       #0x14432c  ; => 14432c <cprintf>
0dff28  aa1503e0  mov      x0, x21
0dff2c  94019100  bl       #0x14432c  ; => 14432c <cprintf>
0dff30  b0000513  adrp     x19, #0x180000
0dff34  aa1403e0  mov      x0, x20
0dff38  910c0273  add      x19, x19, #0x300  ; -> 180300 "hisi_secboot_check_baseptn"
0dff3c  9102a273  add      x19, x19, #0xa8  ; -> 1803a8 "hisi_secboot_download_verification"
0dff40  aa1303e1  mov      x1, x19
0dff44  940190fa  bl       #0x14432c  ; => 14432c <cprintf>
0dff48  9400c17c  bl       #0x110538  ; => 110538 <get_boot_time>
0dff4c  2a0003e1  mov      w1, w0
0dff50  d0000520  adrp     x0, #0x185000
0dff54  910e6000  add      x0, x0, #0x398  ; -> 185398 "[%d ms]"
0dff58  9400eb26  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0dff5c  aa1603e0  mov      x0, x22
0dff60  9400eb24  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0dff64  aa1503e0  mov      x0, x21
0dff68  9400eb22  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0dff6c  aa1403e0  mov      x0, x20
0dff70  aa1303e1  mov      x1, x19
0dff74  9400eb1f  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0dff78  12800002  mov      w2, #-1
0dff7c  2a0203e0  mov      w0, w2
0dff80  a94153f3  ldp      x19, x20, [sp, #0x10]
0dff84  a9425bf5  ldp      x21, x22, [sp, #0x20]
0dff88  a94363f7  ldp      x23, x24, [sp, #0x30]
0dff8c  a9446bf9  ldp      x25, x26, [sp, #0x40]
0dff90  a94573fb  ldp      x27, x28, [sp, #0x50]
0dff94  a8d07bfd  ldp      x29, x30, [sp], #0x100
0dff98  d65f03c0  ret      
0dff9c  f0000617  adrp     x23, #0x1a2000
0dffa0  900005d6  adrp     x22, #0x197000
0dffa4  913302f7  add      x23, x23, #0xcc0  ; -> 1a2cc0 "secureboot"
0dffa8  911962d6  add      x22, x22, #0x658  ; -> 197658 ": "
0dffac  aa1703e0  mov      x0, x23
0dffb0  90000635  adrp     x21, #0x1a3000
0dffb4  9117a2b5  add      x21, x21, #0x5e8  ; -> 1a35e8 "%s: error!
"
0dffb8  940190dd  bl       #0x14432c  ; => 14432c <cprintf>
0dffbc  aa1603e0  mov      x0, x22
0dffc0  940190db  bl       #0x14432c  ; => 14432c <cprintf>
0dffc4  b0000513  adrp     x19, #0x180000
0dffc8  aa1503e0  mov      x0, x21
0dffcc  910c0273  add      x19, x19, #0x300  ; -> 180300 "hisi_secboot_check_baseptn"
0dffd0  9102a273  add      x19, x19, #0xa8  ; -> 1803a8 "hisi_secboot_download_verification"
0dffd4  aa1303e1  mov      x1, x19
0dffd8  940190d5  bl       #0x14432c  ; => 14432c <cprintf>
0dffdc  9400c157  bl       #0x110538  ; => 110538 <get_boot_time>
0dffe0  2a0003e1  mov      w1, w0
0dffe4  d0000520  adrp     x0, #0x185000
0dffe8  910e6000  add      x0, x0, #0x398  ; -> 185398 "[%d ms]"
0dffec  9400eb01  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0dfff0  aa1703e0  mov      x0, x23
0dfff4  9400eaff  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0dfff8  aa1603e0  mov      x0, x22
0dfffc  9400eafd  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0e0000  aa1503e0  mov      x0, x21
0e0004  aa1303e1  mov      x1, x19
0e0008  9400eafa  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0e000c  2a1403e2  mov      w2, w20
0e0010  2a0203e0  mov      w0, w2
0e0014  a94153f3  ldp      x19, x20, [sp, #0x10]
0e0018  a9425bf5  ldp      x21, x22, [sp, #0x20]
0e001c  a94363f7  ldp      x23, x24, [sp, #0x30]
0e0020  a9446bf9  ldp      x25, x26, [sp, #0x40]
0e0024  a94573fb  ldp      x27, x28, [sp, #0x50]
0e0028  a8d07bfd  ldp      x29, x30, [sp], #0x100
0e002c  d65f03c0  ret      
0e0030  aa1c03e0  mov      x0, x28
0e0034  2a1403e1  mov      w1, w20
0e0038  52880002  mov      w2, #0x4000
0e003c  b8004414  str      w20, [x0], #4
0e0040  94019357  bl       #0x144d9c  ; => 144d9c <memset>
0e0044  35000717  cbnz     w23, #0xe0124
0e0048  b9407fa0  ldr      w0, [x29, #0x7c]
0e004c  7100081f  cmp      w0, #2
0e0050  54fff580  b.eq     #0xdff00  ; => 0dff00 <hisi_secboot_download_verification+0x180>
0e0054  52801900  mov      w0, #0xc8
0e0058  6a00033f  tst      w25, w0
0e005c  54000041  b.ne     #0xe0064  ; => 0e0064 <hisi_secboot_download_verification+0x2e4>
0e0060  34fff51b  cbz      w27, #0xdff00
0e0064  b9406fa0  ldr      w0, [x29, #0x6c]
0e0068  7100041f  cmp      w0, #1
0e006c  540011a0  b.eq     #0xe02a0  ; => 0e02a0 <hisi_secboot_download_verification+0x520>
0e0070  d0000616  adrp     x22, #0x1a2000
0e0074  f00005b5  adrp     x21, #0x197000
0e0078  913302d6  add      x22, x22, #0xcc0  ; -> 1a2cc0 "secureboot"
0e007c  911962b5  add      x21, x21, #0x658  ; -> 197658 ": "
0e0080  aa1603e0  mov      x0, x22
0e0084  f0000614  adrp     x20, #0x1a3000
0e0088  911fa294  add      x20, x20, #0x7e8  ; -> 1a37e8 "%s: vrl copy error!
"
0e008c  940190a8  bl       #0x14432c  ; => 14432c <cprintf>
0e0090  aa1503e0  mov      x0, x21
0e0094  940190a6  bl       #0x14432c  ; => 14432c <cprintf>
0e0098  17ffffa6  b        #0xdff30  ; => 0dff30 <hisi_secboot_download_verification+0x1b0>
0e009c  52800900  mov      w0, #0x48
0e00a0  6a00033f  tst      w25, w0
0e00a4  54ffeea1  b.ne     #0xdfe78  ; => 0dfe78 <hisi_secboot_download_verification+0xf8>
0e00a8  35ffee9a  cbnz     w26, #0xdfe78
0e00ac  9400c123  bl       #0x110538  ; => 110538 <get_boot_time>
0e00b0  2a0003e1  mov      w1, w0
0e00b4  b0000520  adrp     x0, #0x185000
0e00b8  910e6000  add      x0, x0, #0x398  ; -> 185398 "[%d ms]"
0e00bc  9400eacd  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0e00c0  d0000600  adrp     x0, #0x1a2000
0e00c4  91330000  add      x0, x0, #0xcc0  ; -> 1a2cc0 "secureboot"
0e00c8  9400eaca  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0e00cc  f00005a0  adrp     x0, #0x197000
0e00d0  91196000  add      x0, x0, #0x658  ; -> 197658 ": "
0e00d4  9400eac7  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0e00d8  90000501  adrp     x1, #0x180000
0e00dc  f0000600  adrp     x0, #0x1a3000
0e00e0  910c0021  add      x1, x1, #0x300  ; -> 180300 "hisi_secboot_check_baseptn"
0e00e4  91200000  add      x0, x0, #0x800  ; -> 1a3800 "%s: info: unlock.
"
0e00e8  9102a021  add      x1, x1, #0xa8  ; -> 1803a8 "hisi_secboot_download_verification"
0e00ec  9400eac1  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0e00f0  35fff097  cbnz     w23, #0xdff00
0e00f4  b94002c1  ldr      w1, [x22]
0e00f8  52820002  mov      w2, #0x1000
0e00fc  91001380  add      x0, x28, #4
0e0100  9401922f  bl       #0x1449bc  ; => 1449bc <memcpy>
0e0104  b94002c0  ldr      w0, [x22]
0e0108  2a1703e2  mov      w2, w23
0e010c  11400400  add      w0, w0, #1, lsl #12
0e0110  b90002c0  str      w0, [x22]
0e0114  b94002a0  ldr      w0, [x21]
0e0118  51400400  sub      w0, w0, #1, lsl #12
0e011c  b90002a0  str      w0, [x21]
0e0120  17ffff97  b        #0xdff7c  ; => 0dff7c <hisi_secboot_download_verification+0x1fc>
0e0124  d0000616  adrp     x22, #0x1a2000
0e0128  f00005b5  adrp     x21, #0x197000
0e012c  913302d6  add      x22, x22, #0xcc0  ; -> 1a2cc0 "secureboot"
0e0130  911962b5  add      x21, x21, #0x658  ; -> 197658 ": "
0e0134  aa1603e0  mov      x0, x22
0e0138  f0000614  adrp     x20, #0x1a3000
0e013c  911f2294  add      x20, x20, #0x7c8  ; -> 1a37c8 "%s: xloader do not have vrl.
"
0e0140  9401907b  bl       #0x14432c  ; => 14432c <cprintf>
0e0144  aa1503e0  mov      x0, x21
0e0148  94019079  bl       #0x14432c  ; => 14432c <cprintf>
0e014c  17ffff79  b        #0xdff30  ; => 0dff30 <hisi_secboot_download_verification+0x1b0>
0e0150  52800021  mov      w1, #1
0e0154  b9400320  ldr      w0, [x25]
0e0158  2a0103e2  mov      w2, w1
0e015c  97fff17d  bl       #0xdc750  ; => 0dc750 <SecBoot_VRLVerification>
0e0160  2a0003f4  mov      w20, w0
0e0164  35000c00  cbnz     w0, #0xe02e4
0e0168  b9407fa0  ldr      w0, [x29, #0x7c]
0e016c  35ffe9e0  cbnz     w0, #0xdfea8
0e0170  f945cb18  ldr      x24, [x24, #0xb90]
0e0174  b9400300  ldr      w0, [x24]
0e0178  97fff3d3  bl       #0xdd0c4  ; => 0dd0c4 <SecBoot_CarrierVerification>
0e017c  2a0003f4  mov      w20, w0
0e0180  34ffe940  cbz      w0, #0xdfea8
0e0184  d0000617  adrp     x23, #0x1a2000
0e0188  f00005b6  adrp     x22, #0x197000
0e018c  913302f7  add      x23, x23, #0xcc0  ; -> 1a2cc0 "secureboot"
0e0190  911962d6  add      x22, x22, #0x658  ; -> 197658 ": "
0e0194  aa1703e0  mov      x0, x23
0e0198  f0000615  adrp     x21, #0x1a3000
0e019c  912122b5  add      x21, x21, #0x848  ; -> 1a3848 "%s: SecBoot_CarrierVerification error!
"
0e01a0  94019063  bl       #0x14432c  ; => 14432c <cprintf>
0e01a4  aa1603e0  mov      x0, x22
0e01a8  94019061  bl       #0x14432c  ; => 14432c <cprintf>
0e01ac  17ffff86  b        #0xdffc4  ; => 0dffc4 <hisi_secboot_download_verification+0x244>
0e01b0  b94002c1  ldr      w1, [x22]
0e01b4  aa1303e2  mov      x2, x19
0e01b8  b9400320  ldr      w0, [x25]
0e01bc  11400421  add      w1, w1, #1, lsl #12
0e01c0  97fff914  bl       #0xde610  ; => 0de610 <SecBoot_ChangeCompStoreAddr>
0e01c4  2a0003f4  mov      w20, w0
0e01c8  35000780  cbnz     w0, #0xe02b8
0e01cc  b9407fa2  ldr      w2, [x29, #0x7c]
0e01d0  52800023  mov      w3, #1
0e01d4  b9400320  ldr      w0, [x25]
0e01d8  aa1303e1  mov      x1, x19
0e01dc  6b1f005f  cmp      w2, wzr
0e01e0  2a0303e4  mov      w4, w3
0e01e4  1a9f17e2  cset     w2, eq
0e01e8  97fff4f4  bl       #0xdd5b8  ; => 0dd5b8 <SecBoot_ImageVerification>
0e01ec  2a0003f4  mov      w20, w0
0e01f0  34fffbc0  cbz      w0, #0xe0168
0e01f4  d0000617  adrp     x23, #0x1a2000
0e01f8  f00005b6  adrp     x22, #0x197000
0e01fc  913302f7  add      x23, x23, #0xcc0  ; -> 1a2cc0 "secureboot"
0e0200  911962d6  add      x22, x22, #0x658  ; -> 197658 ": "
0e0204  aa1703e0  mov      x0, x23
0e0208  f0000615  adrp     x21, #0x1a3000
0e020c  911da2b5  add      x21, x21, #0x768  ; -> 1a3768 "%s: SecBoot_ImageVerification error(0x%x)!
"
0e0210  94019047  bl       #0x14432c  ; => 14432c <cprintf>
0e0214  aa1603e0  mov      x0, x22
0e0218  94019045  bl       #0x14432c  ; => 14432c <cprintf>
0e021c  90000513  adrp     x19, #0x180000
0e0220  2a1403e2  mov      w2, w20
0e0224  910c0273  add      x19, x19, #0x300  ; -> 180300 "hisi_secboot_check_baseptn"
0e0228  aa1503e0  mov      x0, x21
0e022c  9102a273  add      x19, x19, #0xa8  ; -> 1803a8 "hisi_secboot_download_verification"
0e0230  aa1303e1  mov      x1, x19
0e0234  9401903e  bl       #0x14432c  ; => 14432c <cprintf>
0e0238  9400c0c0  bl       #0x110538  ; => 110538 <get_boot_time>
0e023c  2a0003e1  mov      w1, w0
0e0240  b0000520  adrp     x0, #0x185000
0e0244  910e6000  add      x0, x0, #0x398  ; -> 185398 "[%d ms]"
0e0248  9400ea6a  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0e024c  aa1703e0  mov      x0, x23
0e0250  9400ea68  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0e0254  aa1603e0  mov      x0, x22
0e0258  9400ea66  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0e025c  2a1403e2  mov      w2, w20
0e0260  aa1503e0  mov      x0, x21
0e0264  aa1303e1  mov      x1, x19
0e0268  9400ea62  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0e026c  2a1403e2  mov      w2, w20
0e0270  17ffff43  b        #0xdff7c  ; => 0dff7c <hisi_secboot_download_verification+0x1fc>
0e0274  b94002c1  ldr      w1, [x22]
0e0278  91001380  add      x0, x28, #4
0e027c  52820002  mov      w2, #0x1000
0e0280  940191cf  bl       #0x1449bc  ; => 1449bc <memcpy>
0e0284  b94002c0  ldr      w0, [x22]
0e0288  11400400  add      w0, w0, #1, lsl #12
0e028c  b90002c0  str      w0, [x22]
0e0290  b94002a0  ldr      w0, [x21]
0e0294  51400400  sub      w0, w0, #1, lsl #12
0e0298  b90002a0  str      w0, [x21]
0e029c  17ffff04  b        #0xdfeac  ; => 0dfeac <hisi_secboot_download_verification+0x12c>
0e02a0  35ffee9a  cbnz     w26, #0xe0070
0e02a4  52800900  mov      w0, #0x48
0e02a8  6a00033f  tst      w25, w0
0e02ac  54ffee21  b.ne     #0xe0070  ; => 0e0070 <hisi_secboot_download_verification+0x2f0>
0e02b0  52800002  mov      w2, #0
0e02b4  17ffff32  b        #0xdff7c  ; => 0dff7c <hisi_secboot_download_verification+0x1fc>
0e02b8  d0000617  adrp     x23, #0x1a2000
0e02bc  f00005b6  adrp     x22, #0x197000
0e02c0  913302f7  add      x23, x23, #0xcc0  ; -> 1a2cc0 "secureboot"
0e02c4  911962d6  add      x22, x22, #0x658  ; -> 197658 ": "
0e02c8  aa1703e0  mov      x0, x23
0e02cc  f0000615  adrp     x21, #0x1a3000
0e02d0  911d02b5  add      x21, x21, #0x740  ; -> 1a3740 "%s: SecBoot_ChangeCompStoreAddr error!
"
0e02d4  94019016  bl       #0x14432c  ; => 14432c <cprintf>
0e02d8  aa1603e0  mov      x0, x22
0e02dc  94019014  bl       #0x14432c  ; => 14432c <cprintf>
0e02e0  17ffff39  b        #0xdffc4  ; => 0dffc4 <hisi_secboot_download_verification+0x244>
0e02e4  d0000617  adrp     x23, #0x1a2000
0e02e8  f00005b6  adrp     x22, #0x197000
0e02ec  913302f7  add      x23, x23, #0xcc0  ; -> 1a2cc0 "secureboot"
0e02f0  911962d6  add      x22, x22, #0x658  ; -> 197658 ": "
0e02f4  aa1703e0  mov      x0, x23
0e02f8  f0000615  adrp     x21, #0x1a3000
0e02fc  912062b5  add      x21, x21, #0x818  ; -> 1a3818 "%s: SecBoot_VRLVerification error(0x%x)!
"
0e0300  9401900b  bl       #0x14432c  ; => 14432c <cprintf>
0e0304  aa1603e0  mov      x0, x22
0e0308  94019009  bl       #0x14432c  ; => 14432c <cprintf>
0e030c  17ffffc4  b        #0xe021c  ; => 0e021c <hisi_secboot_download_verification+0x49c>
