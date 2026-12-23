004031a0  320007e0  mov      w0, #3
004031a4  911383e1  add      x1, sp, #0x4e0
004031a8  aa1b03e2  mov      x2, x27
004031ac  97fffd2c  bl       #0x40265c  ; => 40265c
004031b0  f90017e0  str      x0, [sp, #0x28]
004031b4  b7f80ac0  tbnz     x0, #0x3f, #0x40330c
004031b8  f0000954  adrp     x20, #0x52e000
004031bc  f0000955  adrp     x21, #0x52e000
004031c0  b0000977  adrp     x23, #0x530000
004031c4  b0000978  adrp     x24, #0x530000
004031c8  2a1f03f6  mov      w22, wzr
004031cc  321d07fa  mov      w26, #0x18
004031d0  911203fc  add      x28, sp, #0x480
004031d4  912a0694  add      x20, x20, #0xa81  ; -> 52ea81
004031d8  912a0ab5  add      x21, x21, #0xa82  ; -> 52ea82 "factory"
004031dc  9103e6f7  add      x23, x23, #0xf9  ; -> 5300f9 "update_sd_update"
004031e0  91065b18  add      x24, x24, #0x196  ; -> 530196 "Please insert otg or sd."
004031e4  d0000fd9  adrp     x25, #0x5fd000
004031e8  f100001f  cmp      x0, #0
004031ec  54000a0c  b.gt     #0x40332c  ; => 40332c
004031f0  110006d6  add      w22, w22, #1
004031f4  71000edf  cmp      w22, #3
004031f8  54000789  b.ls     #0x4032e8  ; => 4032e8
004031fc  910103e0  add      x0, sp, #0x40
00403200  52800ba2  mov      w2, #0x5d
00403204  2a1f03e1  mov      w1, wzr
00403208  94038d6e  bl       #0x4e67c0  ; => 4e67c0
0040320c  f0000940  adrp     x0, #0x52e000
00403210  910103e1  add      x1, sp, #0x40
00403214  9129d800  add      x0, x0, #0xa76  ; -> 52ea76 "ro.runmode"
00403218  aa1403e2  mov      x2, x20
0040321c  9400811b  bl       #0x423688  ; => 423688
00403220  910103e0  add      x0, sp, #0x40
00403224  aa1503e1  mov      x1, x21
00403228  94038dc7  bl       #0x4e6944  ; => 4e6944
0040322c  35000ce0  cbnz     w0, #0x4033c8
00403230  b0000960  adrp     x0, #0x530000
00403234  52810c02  mov      w2, #0x860
00403238  9105c800  add      x0, x0, #0x172  ; -> 530172 "%s,line=%d: waiting for package...
"
0040323c  aa1703e1  mov      x1, x23
00403240  94000b53  bl       #0x405f8c  ; => 405f8c
00403244  aa1803e0  mov      x0, x24
00403248  97fff44e  bl       #0x400380  ; => 400380
0040324c  320003e0  mov      w0, #1
00403250  9403a414  bl       #0x4ec2a0  ; => 4ec2a0
00403254  394dbb28  ldrb     w8, [x25, #0x36e]
00403258  37000388  tbnz     w8, #0, #0x4032c8
0040325c  d0000fc0  adrp     x0, #0x5fd000
00403260  910dbc00  add      x0, x0, #0x36f  ; -> 5fd36f
00403264  940085a6  bl       #0x4248fc  ; => 4248fc
00403268  37f80260  tbnz     w0, #0x1f, #0x4032b4
0040326c  320003e8  mov      w8, #1
00403270  910103e0  add      x0, sp, #0x40
00403274  52808802  mov      w2, #0x440
00403278  2a1f03e1  mov      w1, wzr
0040327c  390dbb28  strb     w8, [x25, #0x36e]
00403280  94038d50  bl       #0x4e67c0  ; => 4e67c0
00403284  910103e0  add      x0, sp, #0x40
00403288  9400866d  bl       #0x424c3c  ; => 424c3c
0040328c  36f800c0  tbz      w0, #0x1f, #0x4032a4
00403290  b0000960  adrp     x0, #0x530000
00403294  52810d62  mov      w2, #0x86b
00403298  91077c00  add      x0, x0, #0x1df  ; -> 5301df "%s,line=%d: pkg not found, clear misc failed!
"
0040329c  aa1703e1  mov      x1, x23
004032a0  94000b3b  bl       #0x405f8c  ; => 405f8c
004032a4  b0000960  adrp     x0, #0x530000
004032a8  52810da2  mov      w2, #0x86d
004032ac  91083800  add      x0, x0, #0x20e  ; -> 53020e "%s,line=%d: pkg not found, backup misc success!
"
004032b0  14000004  b        #0x4032c0  ; => 4032c0
004032b4  b0000960  adrp     x0, #0x530000
004032b8  52810ca2  mov      w2, #0x865
004032bc  9106bc00  add      x0, x0, #0x1af  ; -> 5301af "%s,line=%d: pkg not found, backup misc failed!
"
004032c0  aa1703e1  mov      x1, x23
004032c4  94000b32  bl       #0x405f8c  ; => 405f8c
004032c8  9100c3e0  add      x0, sp, #0x30
004032cc  9403ae11  bl       #0x4eeb10  ; => 4eeb10
004032d0  b94033e8  ldr      w8, [sp, #0x30]
004032d4  b9403be9  ldr      w9, [sp, #0x38]
004032d8  4b090108  sub      w8, w8, w9
004032dc  7101e11f  cmp      w8, #0x78
004032e0  5400080a  b.ge     #0x4033e0  ; => 4033e0
004032e4  2a1f03f6  mov      w22, wzr
004032e8  93407ec8  sxtw     x8, w22
004032ec  9b1a7108  madd     x8, x8, x26, x28
004032f0  a940ed01  ldp      x1, x27, [x8, #8]
004032f4  f9400113  ldr      x19, [x8]
004032f8  320007e0  mov      w0, #3
004032fc  aa1b03e2  mov      x2, x27
00403300  97fffcd7  bl       #0x40265c  ; => 40265c
00403304  f9000260  str      x0, [x19]
00403308  b6fff700  tbz      x0, #0x3f, #0x4031e8
0040330c  b0000960  adrp     x0, #0x530000
00403310  b0000961  adrp     x1, #0x530000
00403314  91044400  add      x0, x0, #0x111  ; -> 530111 "%s,line=%d: update from %s fail
"
00403318  9103e421  add      x1, x1, #0xf9  ; -> 5300f9 "update_sd_update"
0040331c  52810a22  mov      w2, #0x851
00403320  aa1b03e3  mov      x3, x27
00403324  94000b1a  bl       #0x405f8c  ; => 405f8c
00403328  1400003e  b        #0x403420  ; => 403420
0040332c  b0000973  adrp     x19, #0x530000
00403330  b0000960  adrp     x0, #0x530000
00403334  9103e673  add      x19, x19, #0xf9  ; -> 5300f9 "update_sd_update"
00403338  910a1400  add      x0, x0, #0x285  ; -> 530285 "%s,line=%d: pop SD_UPDATE_PROCESS_L2
"
0040333c  52811022  mov      w2, #0x881
00403340  aa1303e1  mov      x1, x19
00403344  94000b12  bl       #0x405f8c  ; => 405f8c
00403348  a9420fe4  ldp      x4, x3, [sp, #0x20]
0040334c  f9400fe5  ldr      x5, [sp, #0x18]
00403350  b0000960  adrp     x0, #0x530000
00403354  910aac00  add      x0, x0, #0x2ab  ; -> 5302ab "%s,line=%d: otg_update_result =%lld  ext_update_result=%lld inter_update_result=%lld
"
00403358  52811062  mov      w2, #0x883
0040335c  aa1303e1  mov      x1, x19
00403360  94000b0b  bl       #0x405f8c  ; => 405f8c
00403364  f94013e8  ldr      x8, [sp, #0x20]
00403368  f100011f  cmp      x8, #0
0040336c  540001ac  b.gt     #0x4033a0  ; => 4033a0
00403370  f94017e8  ldr      x8, [sp, #0x28]
00403374  f100051f  cmp      x8, #1
00403378  5400014a  b.ge     #0x4033a0  ; => 4033a0
0040337c  b0000f13  adrp     x19, #0x5e4000
00403380  f9400fe8  ldr      x8, [sp, #0x18]
00403384  f9444a73  ldr      x19, [x19, #0x890]
00403388  f100051f  cmp      x8, #1
0040338c  f9400273  ldr      x19, [x19]
00403390  5400012b  b.lt     #0x4033b4  ; => 4033b4
00403394  321f03e0  mov      w0, #2
00403398  940095c9  bl       #0x428abc  ; => 428abc
0040339c  14000006  b        #0x4033b4  ; => 4033b4
004033a0  320007e0  mov      w0, #3
004033a4  940095c6  bl       #0x428abc  ; => 428abc
004033a8  b0000f13  adrp     x19, #0x5e4000
004033ac  f9444a73  ldr      x19, [x19, #0x890]
004033b0  f9400273  ldr      x19, [x19]
004033b4  b0000f00  adrp     x0, #0x5e4000
004033b8  f9445000  ldr      x0, [x0, #0x8a0]
004033bc  94014444  bl       #0x4544cc  ; => 4544cc
004033c0  2a1f03e0  mov      w0, wzr
004033c4  1400001b  b        #0x403430  ; => 403430
004033c8  b0000960  adrp     x0, #0x530000
004033cc  b0000961  adrp     x1, #0x530000
004033d0  9104c800  add      x0, x0, #0x132  ; -> 530132 "%s,line=%d: not factory mode update, just return update failed
"
004033d4  9103e421  add      x1, x1, #0xf9  ; -> 5300f9 "update_sd_update"
004033d8  52810ba2  mov      w2, #0x85d
004033dc  94000aec  bl       #0x405f8c  ; => 405f8c
004033e0  b0000973  adrp     x19, #0x530000
004033e4  b0000960  adrp     x0, #0x530000
004033e8  9103e673  add      x19, x19, #0xf9  ; -> 5300f9 "update_sd_update"
004033ec  9108fc00  add      x0, x0, #0x23f  ; -> 53023f "%s,line=%d: there is no update package
"
004033f0  52810f62  mov      w2, #0x87b
004033f4  aa1303e1  mov      x1, x19
004033f8  94000ae5  bl       #0x405f8c  ; => 405f8c
004033fc  b0000960  adrp     x0, #0x530000
00403400  91099c00  add      x0, x0, #0x267  ; -> 530267 "%s,line=%d: push SD_EXIST_L3
"
00403404  52810f82  mov      w2, #0x87c
00403408  aa1303e1  mov      x1, x19
0040340c  94000ae0  bl       #0x405f8c  ; => 405f8c
00403410  b0000f00  adrp     x0, #0x5e4000
00403414  f9445000  ldr      x0, [x0, #0x8a0]
00403418  52800a61  mov      w1, #0x53
0040341c  94014438  bl       #0x4544fc  ; => 4544fc
00403420  b0000f13  adrp     x19, #0x5e4000
00403424  f9444a73  ldr      x19, [x19, #0x890]
00403428  320003e0  mov      w0, #1
0040342c  f9400273  ldr      x19, [x19]
00403430  f85a83a8  ldur     x8, [x29, #-0x58]
00403434  cb080268  sub      x8, x19, x8
00403438  b5000128  cbnz     x8, #0x40345c
0040343c  d10143bf  sub      sp, x29, #0x50
00403440  a9457bfd  ldp      x29, x30, [sp, #0x50]
00403444  a9444ff4  ldp      x20, x19, [sp, #0x40]
00403448  a94357f6  ldp      x22, x21, [sp, #0x30]
0040344c  a9425ff8  ldp      x24, x23, [sp, #0x20]
00403450  a94167fa  ldp      x26, x25, [sp, #0x10]
00403454  a8c66ffc  ldp      x28, x27, [sp], #0x60
00403458  d65f03c0  ret      
0040345c  9403d274  bl       #0x4f7e2c  ; => 4f7e2c
00403460  a9bb67fa  stp      x26, x25, [sp, #-0x50]!
00403464  a9015ff8  stp      x24, x23, [sp, #0x10]
00403468  a90257f6  stp      x22, x21, [sp, #0x20]
0040346c  a9034ff4  stp      x20, x19, [sp, #0x30]
00403470  a9047bfd  stp      x29, x30, [sp, #0x40]
00403474  910103fd  add      x29, sp, #0x40
00403478  d10243ff  sub      sp, sp, #0x90
0040347c  b0000f18  adrp     x24, #0x5e4000
00403480  f9444b18  ldr      x24, [x24, #0x890]
00403484  aa0003f3  mov      x19, x0
00403488  f9400318  ldr      x24, [x24]
0040348c  f81b83b8  stur     x24, [x29, #-0x48]
00403490  b4000213  cbz      x19, #0x4034d0
00403494  92800001  mov      x1, #-1
00403498  aa1303e0  mov      x0, x19
0040349c  9403e677  bl       #0x4fce78  ; => 4fce78
004034a0  f1001c1f  cmp      x0, #7
004034a4  540000e1  b.ne     #0x4034c0  ; => 4034c0
004034a8  90000960  adrp     x0, #0x52f000
004034ac  91309000  add      x0, x0, #0xc24  ; -> 52fc24 "/sdcard"
004034b0  32000be2  mov      w2, #7
004034b4  aa1303e1  mov      x1, x19
004034b8  94038da9  bl       #0x4e6b5c  ; => 4e6b5c
004034bc  340001a0  cbz      w0, #0x4034f0
004034c0  aa1f03e0  mov      x0, xzr
004034c4  940021d7  bl       #0x40bc20  ; => 40bc20
004034c8  2a1f03f7  mov      w23, wzr
004034cc  1400000a  b        #0x4034f4  ; => 4034f4
004034d0  b0000960  adrp     x0, #0x530000
004034d4  b0000961  adrp     x1, #0x530000
004034d8  910c0400  add      x0, x0, #0x301  ; -> 530301 "%s,line=%d: Error: package path is null!
"
004034dc  910cac21  add      x1, x1, #0x32b  ; -> 53032b "update_datapkg_list"
004034e0  52811342  mov      w2, #0x89a
004034e4  94000aaa  bl       #0x405f8c  ; => 405f8c
004034e8  aa1f03f5  mov      x21, xzr
004034ec  14000040  b        #0x4035ec  ; => 4035ec
004034f0  320003f7  mov      w23, #1
004034f4  aa1303e0  mov      x0, x19
004034f8  94008a13  bl       #0x425d44  ; => 425d44
004034fc  340002c0  cbz      w0, #0x403554
00403500  90000960  adrp     x0, #0x52f000
00403504  b0000961  adrp     x1, #0x530000
00403508  913d0c00  add      x0, x0, #0xf43  ; -> 52ff43 "%s,line=%d: mount %s fail
"
0040350c  910cac21  add      x1, x1, #0x32b  ; -> 53032b "update_datapkg_list"
00403510  52812502  mov      w2, #0x928
00403514  aa1303e3  mov      x3, x19
00403518  94000a9d  bl       #0x405f8c  ; => 405f8c
0040351c  f0000940  adrp     x0, #0x52e000
