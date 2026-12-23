00402ff0  a9057bfd  stp      x29, x30, [sp, #0x50]
00402ff4  910143fd  add      x29, sp, #0x50
00402ff8  d11dc3ff  sub      sp, sp, #0x770
00402ffc  d0000f08  adrp     x8, #0x5e4000
00403000  f9444908  ldr      x8, [x8, #0x890]
00403004  9115a3e0  add      x0, sp, #0x568
00403008  321703e2  mov      w2, #0x200
0040300c  2a1f03e1  mov      w1, wzr
00403010  f9400108  ldr      x8, [x8]
00403014  9115a3f3  add      x19, sp, #0x568
00403018  f81a83a8  stur     x8, [x29, #-0x58]
0040301c  a9027fff  stp      xzr, xzr, [sp, #0x20]
00403020  a9017fff  stp      xzr, xzr, [sp, #0x10]
00403024  94038de7  bl       #0x4e67c0  ; => 4e67c0
00403028  90000968  adrp     x8, #0x52f000
0040302c  913d7908  add      x8, x8, #0xf5e  ; -> 52ff5e "/sdcard/dload/UPDATE.APP"
00403030  9e670100  fmov     d0, x8
00403034  90000968  adrp     x8, #0x52f000
00403038  913ddd08  add      x8, x8, #0xf77  ; -> 52ff77 "/sdcard/dload/update_cust.app"
0040303c  4e181d00  mov      v0.d[1], x8
00403040  90000968  adrp     x8, #0x52f000
00403044  913ed508  add      x8, x8, #0xfb5  ; -> 52ffb5 "/data/media/0/dload/UPDATE.APP"
00403048  3d8153e0  str      q0, [sp, #0x540]
0040304c  9e670100  fmov     d0, x8
00403050  90000968  adrp     x8, #0x52f000
00403054  913f5108  add      x8, x8, #0xfd4  ; -> 52ffd4 "/data/media/0/dload/update_cust.app"
00403058  4e181d00  mov      v0.d[1], x8
0040305c  b0000968  adrp     x8, #0x530000
00403060  91007908  add      x8, x8, #0x1e  ; -> 53001e "/data/update/dload/UPDATE.APP"
00403064  3d814be0  str      q0, [sp, #0x520]
00403068  9e670100  fmov     d0, x8
0040306c  b0000968  adrp     x8, #0x530000
00403070  9100f108  add      x8, x8, #0x3c  ; -> 53003c "/data/update/dload/update_cust.app"
00403074  4e181d00  mov      v0.d[1], x8
00403078  b0000968  adrp     x8, #0x530000
0040307c  91021108  add      x8, x8, #0x84  ; -> 530084 "/usb/dload/UPDATE.APP"
00403080  3d8143e0  str      q0, [sp, #0x500]
00403084  9e670100  fmov     d0, x8
00403088  b0000968  adrp     x8, #0x530000
0040308c  91026908  add      x8, x8, #0x9a  ; -> 53009a "/usb/dload/update_cust.app"
00403090  4e181d00  mov      v0.d[1], x8
00403094  90000968  adrp     x8, #0x52f000
00403098  913e5508  add      x8, x8, #0xf95  ; -> 52ff95 "/sdcard/dload/update_vendor.app"
0040309c  f902abe8  str      x8, [sp, #0x550]
004030a0  90000968  adrp     x8, #0x52f000
004030a4  913fe108  add      x8, x8, #0xff8  ; -> 52fff8 "/data/media/0/dload/update_vendor.app"
004030a8  f9029be8  str      x8, [sp, #0x530]
004030ac  b0000968  adrp     x8, #0x530000
004030b0  91017d08  add      x8, x8, #0x5f  ; -> 53005f "/data/update/dload/update_vendor.app"
004030b4  f9028be8  str      x8, [sp, #0x510]
004030b8  b0000968  adrp     x8, #0x530000
004030bc  b0000960  adrp     x0, #0x530000
004030c0  b0000961  adrp     x1, #0x530000
004030c4  9102d508  add      x8, x8, #0xb5  ; -> 5300b5 "/usb/dload/update_vendor.app"
004030c8  91034800  add      x0, x0, #0xd2  ; -> 5300d2 "%s,line=%d: push SD_UPDATE_PROCESS_L2
"
004030cc  9103e421  add      x1, x1, #0xf9  ; -> 5300f9 "update_sd_update"
004030d0  52810662  mov      w2, #0x833
004030d4  f902aff3  str      x19, [sp, #0x558]
004030d8  f9029ff3  str      x19, [sp, #0x538]
004030dc  f9028ff3  str      x19, [sp, #0x518]
004030e0  3d813be0  str      q0, [sp, #0x4e0]
004030e4  f9027be8  str      x8, [sp, #0x4f0]
004030e8  f9027ff3  str      x19, [sp, #0x4f8]
004030ec  94000ba8  bl       #0x405f8c  ; => 405f8c
004030f0  b0000f00  adrp     x0, #0x5e4000
004030f4  f9445000  ldr      x0, [x0, #0x8a0]
004030f8  528009a1  mov      w1, #0x4d
004030fc  94014500  bl       #0x4544fc  ; => 4544fc
00403100  b0000960  adrp     x0, #0x530000
00403104  91042800  add      x0, x0, #0x10a  ; -> 53010a "/data/"
00403108  94008b0f  bl       #0x425d44  ; => 425d44
0040310c  34000080  cbz      w0, #0x40311c
00403110  d0000ac0  adrp     x0, #0x55d000
00403114  9130c000  add      x0, x0, #0xc30  ; -> 55dc30 "try mount /data failed!"
00403118  14000003  b        #0x403124  ; => 403124
0040311c  d0000ac0  adrp     x0, #0x55d000
00403120  91314000  add      x0, x0, #0xc50  ; -> 55dc50 "mount /data success!"
00403124  9403b2e6  bl       #0x4efcbc  ; => 4efcbc
00403128  9100a3e8  add      x8, sp, #0x28
0040312c  f90243e8  str      x8, [sp, #0x480]
00403130  910083e8  add      x8, sp, #0x20
00403134  f9024fe8  str      x8, [sp, #0x498]
00403138  911503e8  add      x8, sp, #0x540
0040313c  f90253e8  str      x8, [sp, #0x4a0]
00403140  90000968  adrp     x8, #0x52f000
00403144  91309108  add      x8, x8, #0xc24  ; -> 52fc24 "/sdcard"
00403148  f90257e8  str      x8, [sp, #0x4a8]
0040314c  910063e8  add      x8, sp, #0x18
00403150  f9025be8  str      x8, [sp, #0x4b0]
00403154  911483e8  add      x8, sp, #0x520
00403158  f9025fe8  str      x8, [sp, #0x4b8]
0040315c  90000968  adrp     x8, #0x52f000
00403160  9130fd08  add      x8, x8, #0xc3f  ; -> 52fc3f "/data/media/0"
00403164  f90263e8  str      x8, [sp, #0x4c0]
00403168  910043e8  add      x8, sp, #0x10
0040316c  f90267e8  str      x8, [sp, #0x4c8]
00403170  911403e8  add      x8, sp, #0x500
00403174  9000097b  adrp     x27, #0x52f000
00403178  f9026be8  str      x8, [sp, #0x4d0]
0040317c  90000968  adrp     x8, #0x52f000
00403180  911383e9  add      x9, sp, #0x4e0
00403184  91316b7b  add      x27, x27, #0xc5a  ; -> 52fc5a "/usb"
00403188  91313508  add      x8, x8, #0xc4d  ; -> 52fc4d "/data/update"
0040318c  9100e3e0  add      x0, sp, #0x38
00403190  f90247e9  str      x9, [sp, #0x488]
00403194  f9024bfb  str      x27, [sp, #0x490]
00403198  f9026fe8  str      x8, [sp, #0x4d8]
0040319c  9403ae5d  bl       #0x4eeb10  ; => 4eeb10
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
