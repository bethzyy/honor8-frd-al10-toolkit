13acb8  d10783ff  sub      sp, sp, #0x1e0
13acbc  a9ba7bfd  stp      x29, x30, [sp, #-0x60]!
13acc0  910003fd  mov      x29, sp
13acc4  a9046bf9  stp      x25, x26, [sp, #0x40]
13acc8  f0000259  adrp     x25, #0x185000
13accc  a90153f3  stp      x19, x20, [sp, #0x10]
13acd0  a9025bf5  stp      x21, x22, [sp, #0x20]
13acd4  a90363f7  stp      x23, x24, [sp, #0x30]
13acd8  a90573fb  stp      x27, x28, [sp, #0x50]
13acdc  910e633a  add      x26, x25, #0x398
13ace0  97ff5616  bl       #0x110538  ; => 110538 <get_boot_time>
13ace4  2a0003e1  mov      w1, w0
13ace8  aa1a03e0  mov      x0, x26
13acec  b00002fc  adrp     x28, #0x197000
13acf0  b00002f5  adrp     x21, #0x197000
13acf4  97ff7fbf  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13acf8  912b0398  add      x24, x28, #0xac0
13acfc  aa1803e0  mov      x0, x24
13ad00  911962b4  add      x20, x21, #0x658
13ad04  f00008b7  adrp     x23, #0x251000
13ad08  9105e3bb  add      x27, x29, #0x178
13ad0c  97ff7fb9  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13ad10  aa1403e0  mov      x0, x20
13ad14  97ff7fb7  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13ad18  b00003c0  adrp     x0, #0x1b3000
13ad1c  910da000  add      x0, x0, #0x368  ; -> 1b3368 "download_recovery_to_ram begin
"
13ad20  97ff7fb4  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13ad24  f94206f3  ldr      x19, [x23, #0x408]
13ad28  b00003c0  adrp     x0, #0x1b3000
13ad2c  aa1b03e1  mov      x1, x27
13ad30  910e2000  add      x0, x0, #0x388  ; -> 1b3388 "/dload/UPDATE.APP"
13ad34  f9400262  ldr      x2, [x19]
13ad38  f9400442  ldr      x2, [x2, #8]
13ad3c  d63f0040  blr      x2
13ad40  f9400262  ldr      x2, [x19]
13ad44  52800221  mov      w1, #0x11
13ad48  aa1b03e0  mov      x0, x27
13ad4c  f9400842  ldr      x2, [x2, #0x10]
13ad50  d63f0040  blr      x2
13ad54  2a0003f6  mov      w22, w0
13ad58  f9400261  ldr      x1, [x19]
13ad5c  f9401421  ldr      x1, [x1, #0x28]
13ad60  d63f0020  blr      x1
13ad64  35000220  cbnz     w0, #0x13ada8
13ad68  f9400262  ldr      x2, [x19]
13ad6c  b00003c0  adrp     x0, #0x1b3000
13ad70  910e8000  add      x0, x0, #0x3a0  ; -> 1b33a0 "/dload/update.app"
13ad74  aa1b03e1  mov      x1, x27
13ad78  f9400442  ldr      x2, [x2, #8]
13ad7c  d63f0040  blr      x2
13ad80  f9400262  ldr      x2, [x19]
13ad84  52800221  mov      w1, #0x11
13ad88  aa1b03e0  mov      x0, x27
13ad8c  f9400842  ldr      x2, [x2, #0x10]
13ad90  d63f0040  blr      x2
13ad94  2a0003f6  mov      w22, w0
13ad98  f9400261  ldr      x1, [x19]
13ad9c  f9401421  ldr      x1, [x1, #0x28]
13ada0  d63f0020  blr      x1
13ada4  34002d80  cbz      w0, #0x13b354
13ada8  52800c82  mov      w2, #0x64
13adac  52800001  mov      w1, #0
13adb0  9102a3a0  add      x0, x29, #0xa8
13adb4  f90037a0  str      x0, [x29, #0x68]
13adb8  910e6338  add      x24, x25, #0x398
13adbc  912b039b  add      x27, x28, #0xac0
13adc0  940027f7  bl       #0x144d9c  ; => 144d9c <memset>
13adc4  911962b4  add      x20, x21, #0x658
13adc8  97ff55dc  bl       #0x110538  ; => 110538 <get_boot_time>
13adcc  2a0003e1  mov      w1, w0
13add0  aa1803e0  mov      x0, x24
13add4  97ff7f87  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13add8  aa1b03e0  mov      x0, x27
13addc  97ff7f85  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13ade0  aa1403e0  mov      x0, x20
13ade4  97ff7f83  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13ade8  b00003c0  adrp     x0, #0x1b3000
13adec  910fa000  add      x0, x0, #0x3e8  ; -> 1b33e8 "prepare to update_partition_verify
"
13adf0  97ff7f80  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13adf4  f94206f3  ldr      x19, [x23, #0x408]
13adf8  52800b81  mov      w1, #0x5c
13adfc  2a1603e0  mov      w0, w22
13ae00  52800002  mov      w2, #0
13ae04  f9400263  ldr      x3, [x19]
13ae08  f9403463  ldr      x3, [x3, #0x68]
13ae0c  d63f0060  blr      x3
13ae10  f9400261  ldr      x1, [x19]
13ae14  f9401421  ldr      x1, [x1, #0x28]
13ae18  d63f0020  blr      x1
13ae1c  34002c80  cbz      w0, #0x13b3ac
13ae20  910443b3  add      x19, x29, #0x110
13ae24  528003c3  mov      w3, #0x1e
13ae28  52800001  mov      w1, #0
13ae2c  aa1303e0  mov      x0, x19
13ae30  52800c82  mov      w2, #0x64
13ae34  b90093a3  str      w3, [x29, #0x90]
13ae38  910293ba  add      x26, x29, #0xa4
13ae3c  940027d8  bl       #0x144d9c  ; => 144d9c <memset>
13ae40  f9003fbb  str      x27, [x29, #0x78]
13ae44  b00003c0  adrp     x0, #0x1b3000
13ae48  f90043b8  str      x24, [x29, #0x80]
13ae4c  9112a000  add      x0, x0, #0x4a8  ; -> 1b34a8 "image is %s
"
13ae50  f9003ba0  str      x0, [x29, #0x70]
13ae54  b00003c0  adrp     x0, #0x1b3000
13ae58  9112e01b  add      x27, x0, #0x4b8
13ae5c  f94206f4  ldr      x20, [x23, #0x408]
13ae60  aa1303e1  mov      x1, x19
13ae64  aa1a03e3  mov      x3, x26
13ae68  52800c42  mov      w2, #0x62
13ae6c  2a1603e0  mov      w0, w22
13ae70  f9400284  ldr      x4, [x20]
13ae74  f9402c84  ldr      x4, [x4, #0x58]
13ae78  d63f0080  blr      x4
13ae7c  f9400281  ldr      x1, [x20]
13ae80  f9401421  ldr      x1, [x1, #0x28]
13ae84  d63f0020  blr      x1
13ae88  34001060  cbz      w0, #0x13b094
13ae8c  b9400340  ldr      w0, [x26]
13ae90  7101881f  cmp      w0, #0x62
13ae94  34001180  cbz      w0, #0x13b0c4
13ae98  540007c0  b.eq     #0x13af90  ; => 13af90 <download_recovery_to_ram+0x2d8>
13ae9c  97ff55a7  bl       #0x110538  ; => 110538 <get_boot_time>
13aea0  2a0003e1  mov      w1, w0
13aea4  910e6320  add      x0, x25, #0x398
13aea8  97ff7f52  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13aeac  912b0380  add      x0, x28, #0xac0
13aeb0  97ff7f50  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13aeb4  911962a0  add      x0, x21, #0x658
13aeb8  97ff7f4e  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13aebc  b00003c0  adrp     x0, #0x1b3000
13aec0  b9400341  ldr      w1, [x26]
13aec4  9111c000  add      x0, x0, #0x470  ; -> 1b3470 "read module head no enough length,read length:%ld
"
13aec8  97ff7f4a  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13aecc  912b0398  add      x24, x28, #0xac0
13aed0  911962b4  add      x20, x21, #0x658
13aed4  aa1803e0  mov      x0, x24
13aed8  b00003d3  adrp     x19, #0x1b3000
13aedc  91158273  add      x19, x19, #0x560  ; -> 1b3560 "verify: get first module_head failed
"
13aee0  94002513  bl       #0x14432c  ; => 14432c <cprintf>
13aee4  aa1403e0  mov      x0, x20
13aee8  94002511  bl       #0x14432c  ; => 14432c <cprintf>
13aeec  aa1303e0  mov      x0, x19
13aef0  9400250f  bl       #0x14432c  ; => 14432c <cprintf>
13aef4  97ff5591  bl       #0x110538  ; => 110538 <get_boot_time>
13aef8  2a0003e1  mov      w1, w0
13aefc  910e6320  add      x0, x25, #0x398
13af00  97ff7f3c  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13af04  aa1803e0  mov      x0, x24
13af08  97ff7f3a  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13af0c  aa1403e0  mov      x0, x20
13af10  97ff7f38  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13af14  aa1303e0  mov      x0, x19
13af18  97ff7f36  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13af1c  912b0394  add      x20, x28, #0xac0
13af20  12800004  mov      w4, #-1
13af24  aa1403e0  mov      x0, x20
13af28  f9004fa4  str      x4, [x29, #0x98]
13af2c  911962b5  add      x21, x21, #0x658  ; -> 197658 ": "
13af30  b00003d3  adrp     x19, #0x1b3000
13af34  940024fe  bl       #0x14432c  ; => 14432c <cprintf>
13af38  9116a273  add      x19, x19, #0x5a8  ; -> 1b35a8 "error: partition verify is failed
"
13af3c  aa1503e0  mov      x0, x21
13af40  940024fb  bl       #0x14432c  ; => 14432c <cprintf>
13af44  aa1303e0  mov      x0, x19
13af48  940024f9  bl       #0x14432c  ; => 14432c <cprintf>
13af4c  97ff557b  bl       #0x110538  ; => 110538 <get_boot_time>
13af50  2a0003e1  mov      w1, w0
13af54  910e6320  add      x0, x25, #0x398
13af58  97ff7f26  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13af5c  aa1403e0  mov      x0, x20
13af60  97ff7f24  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13af64  aa1503e0  mov      x0, x21
13af68  97ff7f22  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13af6c  aa1303e0  mov      x0, x19
13af70  97ff7f20  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13af74  f94206f7  ldr      x23, [x23, #0x408]
13af78  2a1603e0  mov      w0, w22
13af7c  f94002e1  ldr      x1, [x23]
13af80  f9400c21  ldr      x1, [x1, #0x18]
13af84  d63f0020  blr      x1
13af88  f9404fa4  ldr      x4, [x29, #0x98]
13af8c  140000c1  b        #0x13b290  ; => 13b290 <download_recovery_to_ram+0x5d8>
13af90  b9401a62  ldr      w2, [x19, #0x18]
13af94  9100f263  add      x3, x19, #0x3c
13af98  7940be61  ldrh     w1, [x19, #0x5e]
13af9c  911962b8  add      x24, x21, #0x658
13afa0  51000442  sub      w2, w2, #1
13afa4  f90047a3  str      x3, [x29, #0x88]
13afa8  0b010042  add      w2, w2, w1
13afac  1ac10842  udiv     w2, w2, w1
13afb0  531f7840  lsl      w0, w2, #1
13afb4  b9009ba0  str      w0, [x29, #0x98]
13afb8  97ff5560  bl       #0x110538  ; => 110538 <get_boot_time>
13afbc  2a0003e1  mov      w1, w0
13afc0  f94043a0  ldr      x0, [x29, #0x80]
13afc4  97ff7f0b  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13afc8  f9403fa0  ldr      x0, [x29, #0x78]
13afcc  97ff7f09  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13afd0  aa1803e0  mov      x0, x24
13afd4  97ff7f07  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13afd8  f94047a3  ldr      x3, [x29, #0x88]
13afdc  f9403ba0  ldr      x0, [x29, #0x70]
13afe0  aa0303e1  mov      x1, x3
13afe4  97ff7f03  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13afe8  aa1b03e0  mov      x0, x27
13afec  94002a55  bl       #0x145940  ; => 145940 <strlen>
13aff0  2a0003e2  mov      w2, w0
13aff4  f94047a3  ldr      x3, [x29, #0x88]
13aff8  aa1b03e1  mov      x1, x27
13affc  aa0303e0  mov      x0, x3
13b000  94002a6b  bl       #0x1459ac  ; => 1459ac <strncmp>
13b004  2a0003e4  mov      w4, w0
13b008  52800022  mov      w2, #1
13b00c  2a1603e0  mov      w0, w22
13b010  34000724  cbz      w4, #0x13b0f4
13b014  f94206e3  ldr      x3, [x23, #0x408]
13b018  52800084  mov      w4, #4
13b01c  b9401a61  ldr      w1, [x19, #0x18]
13b020  52800005  mov      w5, #0
13b024  f9400066  ldr      x6, [x3]
13b028  b9409ba3  ldr      w3, [x29, #0x98]
13b02c  0b010061  add      w1, w3, w1
13b030  11018823  add      w3, w1, #0x62
13b034  72000463  ands     w3, w3, #3
13b038  4b030083  sub      w3, w4, w3
13b03c  54000040  b.eq     #0x13b044  ; => 13b044 <download_recovery_to_ram+0x38c>
13b040  53001c65  uxtb     w5, w3
13b044  f94034c3  ldr      x3, [x6, #0x68]
13b048  0b0100a1  add      w1, w5, w1
13b04c  d63f0060  blr      x3
13b050  aa1303e0  mov      x0, x19
13b054  52800001  mov      w1, #0
13b058  52800c82  mov      w2, #0x64
13b05c  94002750  bl       #0x144d9c  ; => 144d9c <memset>
13b060  b94093a0  ldr      w0, [x29, #0x90]
13b064  71000400  subs     w0, w0, #1
13b068  b90093a0  str      w0, [x29, #0x90]
13b06c  54ffef81  b.ne     #0x13ae5c  ; => 13ae5c <download_recovery_to_ram+0x1a4>
13b070  912b0398  add      x24, x28, #0xac0
13b074  911962b4  add      x20, x21, #0x658
13b078  aa1803e0  mov      x0, x24
13b07c  900003d3  adrp     x19, #0x1b3000
13b080  91162273  add      x19, x19, #0x588  ; -> 1b3588 "no recoveryimage in package
"
13b084  940024aa  bl       #0x14432c  ; => 14432c <cprintf>
13b088  aa1403e0  mov      x0, x20
13b08c  940024a8  bl       #0x14432c  ; => 14432c <cprintf>
13b090  17ffff97  b        #0x13aeec  ; => 13aeec <download_recovery_to_ram+0x234>
13b094  97ff5529  bl       #0x110538  ; => 110538 <get_boot_time>
13b098  2a0003e1  mov      w1, w0
13b09c  910e6320  add      x0, x25, #0x398
13b0a0  97ff7ed4  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b0a4  912b0380  add      x0, x28, #0xac0
13b0a8  97ff7ed2  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b0ac  911962a0  add      x0, x21, #0x658
13b0b0  97ff7ed0  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b0b4  900003c0  adrp     x0, #0x1b3000
13b0b8  9110e000  add      x0, x0, #0x438  ; -> 1b3438 "read module head failed
"
13b0bc  97ff7ecd  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b0c0  17ffff83  b        #0x13aecc  ; => 13aecc <download_recovery_to_ram+0x214>
13b0c4  97ff551d  bl       #0x110538  ; => 110538 <get_boot_time>
13b0c8  2a0003e1  mov      w1, w0
13b0cc  910e6320  add      x0, x25, #0x398
13b0d0  97ff7ec8  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b0d4  912b0380  add      x0, x28, #0xac0
13b0d8  97ff7ec6  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b0dc  911962a0  add      x0, x21, #0x658
13b0e0  97ff7ec4  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b0e4  900003c0  adrp     x0, #0x1b3000
13b0e8  91116000  add      x0, x0, #0x458  ; -> 1b3458 "next module not exist
"
13b0ec  97ff7ec1  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b0f0  17ffff77  b        #0x13aecc  ; => 13aecc <download_recovery_to_ram+0x214>
13b0f4  f9004ba4  str      x4, [x29, #0x90]
13b0f8  97ff5510  bl       #0x110538  ; => 110538 <get_boot_time>
13b0fc  2a0003e1  mov      w1, w0
13b100  f94043a0  ldr      x0, [x29, #0x80]
13b104  97ff7ebb  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b108  f9403fbb  ldr      x27, [x29, #0x78]
13b10c  aa1b03e0  mov      x0, x27
13b110  97ff7eb8  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b114  aa1803e0  mov      x0, x24
13b118  97ff7eb6  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b11c  900003c0  adrp     x0, #0x1b3000
13b120  91132000  add      x0, x0, #0x4c8  ; -> 1b34c8 "recovery image finded
"
13b124  97ff7eb3  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b128  f9400281  ldr      x1, [x20]
13b12c  2a1603e0  mov      w0, w22
13b130  f9403821  ldr      x1, [x1, #0x70]
13b134  d63f0020  blr      x1
13b138  2a0003fa  mov      w26, w0
13b13c  97ff54ff  bl       #0x110538  ; => 110538 <get_boot_time>
13b140  2a0003e1  mov      w1, w0
13b144  b9409ba2  ldr      w2, [x29, #0x98]
13b148  f94043a0  ldr      x0, [x29, #0x80]
13b14c  0b020342  add      w2, w26, w2
13b150  b9009ba2  str      w2, [x29, #0x98]
13b154  97ff7ea7  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b158  aa1b03e0  mov      x0, x27
13b15c  97ff7ea5  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b160  aa1803e0  mov      x0, x24
13b164  97ff7ea3  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b168  900003c0  adrp     x0, #0x1b3000
13b16c  2a1a03e1  mov      w1, w26
13b170  91138000  add      x0, x0, #0x4e0  ; -> 1b34e0 "recovery image  beg pos is %d
"
13b174  97ff7e9f  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b178  f94037ba  ldr      x26, [x29, #0x68]
13b17c  52800c82  mov      w2, #0x64
13b180  aa1303e1  mov      x1, x19
13b184  aa1a03e0  mov      x0, x26
13b188  9400260d  bl       #0x1449bc  ; => 1449bc <memcpy>
13b18c  b9401b5a  ldr      w26, [x26, #0x18]
13b190  d00008a0  adrp     x0, #0x251000
13b194  f9475400  ldr      x0, [x0, #0xea8]
13b198  b900001a  str      w26, [x0]
13b19c  97ff54e7  bl       #0x110538  ; => 110538 <get_boot_time>
13b1a0  2a0003e1  mov      w1, w0
13b1a4  f94043a0  ldr      x0, [x29, #0x80]
13b1a8  97ff7e92  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b1ac  aa1b03e0  mov      x0, x27
13b1b0  97ff7e90  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b1b4  aa1803e0  mov      x0, x24
13b1b8  97ff7e8e  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b1bc  b9409bbb  ldr      w27, [x29, #0x98]
13b1c0  900003c0  adrp     x0, #0x1b3000
13b1c4  2a1a03e2  mov      w2, w26
13b1c8  91140000  add      x0, x0, #0x500  ; -> 1b3500 "recovery_start = 0x%x, recovery_size = 0x%x
"
13b1cc  2a1b03e1  mov      w1, w27
13b1d0  97ff7e88  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b1d4  f9400283  ldr      x3, [x20]
13b1d8  2a1b03e1  mov      w1, w27
13b1dc  f9404ba4  ldr      x4, [x29, #0x90]
13b1e0  2a1603e0  mov      w0, w22
13b1e4  b9000264  str      w4, [x19]
13b1e8  f9403463  ldr      x3, [x3, #0x68]
13b1ec  2a0403e2  mov      w2, w4
13b1f0  f9004fa4  str      x4, [x29, #0x98]
13b1f4  d63f0060  blr      x3
13b1f8  f9400281  ldr      x1, [x20]
13b1fc  f9401421  ldr      x1, [x1, #0x28]
13b200  d63f0020  blr      x1
13b204  7100041f  cmp      w0, #1
13b208  f9404fa4  ldr      x4, [x29, #0x98]
13b20c  54000541  b.ne     #0x13b2b4  ; => 13b2b4 <download_recovery_to_ram+0x5fc>
13b210  d00008a1  adrp     x1, #0x251000
13b214  f9400285  ldr      x5, [x20]
13b218  2a1a03e2  mov      w2, w26
13b21c  aa1303e3  mov      x3, x19
13b220  2a1603e0  mov      w0, w22
13b224  f9004fa4  str      x4, [x29, #0x98]
13b228  f943e021  ldr      x1, [x1, #0x7c0]
13b22c  f9402ca5  ldr      x5, [x5, #0x58]
13b230  f9400021  ldr      x1, [x1]
13b234  d63f00a0  blr      x5
13b238  f9400281  ldr      x1, [x20]
13b23c  f9401421  ldr      x1, [x1, #0x28]
13b240  d63f0020  blr      x1
13b244  f9404fa4  ldr      x4, [x29, #0x98]
13b248  34000ca0  cbz      w0, #0x13b3dc
13b24c  f9400281  ldr      x1, [x20]
13b250  2a1603e0  mov      w0, w22
13b254  f9004fa4  str      x4, [x29, #0x98]
13b258  f9400c21  ldr      x1, [x1, #0x18]
13b25c  d63f0020  blr      x1
13b260  97ff54b6  bl       #0x110538  ; => 110538 <get_boot_time>
13b264  2a0003e1  mov      w1, w0
13b268  f94043a0  ldr      x0, [x29, #0x80]
13b26c  97ff7e61  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b270  f9403fa0  ldr      x0, [x29, #0x78]
13b274  97ff7e5f  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b278  aa1803e0  mov      x0, x24
13b27c  97ff7e5d  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b280  900003c0  adrp     x0, #0x1b3000
13b284  9117c000  add      x0, x0, #0x5f0  ; -> 1b35f0 "download_recovery_to_ram end
"
13b288  97ff7e5a  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b28c  f9404fa4  ldr      x4, [x29, #0x98]
13b290  a94153f3  ldp      x19, x20, [sp, #0x10]
13b294  a9425bf5  ldp      x21, x22, [sp, #0x20]
13b298  a94363f7  ldp      x23, x24, [sp, #0x30]
13b29c  a9446bf9  ldp      x25, x26, [sp, #0x40]
13b2a0  a94573fb  ldp      x27, x28, [sp, #0x50]
13b2a4  a8c67bfd  ldp      x29, x30, [sp], #0x60
13b2a8  2a0403e0  mov      w0, w4
13b2ac  910783ff  add      sp, sp, #0x1e0
13b2b0  d65f03c0  ret      
13b2b4  97ff54a1  bl       #0x110538  ; => 110538 <get_boot_time>
13b2b8  2a0003e1  mov      w1, w0
13b2bc  f94043a0  ldr      x0, [x29, #0x80]
13b2c0  97ff7e4c  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b2c4  f9403fa0  ldr      x0, [x29, #0x78]
13b2c8  97ff7e4a  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b2cc  aa1803e0  mov      x0, x24
13b2d0  97ff7e48  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b2d4  900003c0  adrp     x0, #0x1b3000
13b2d8  91152000  add      x0, x0, #0x548  ; -> 1b3548 "fat_file_seek Error
"
13b2dc  97ff7e45  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b2e0  912b0393  add      x19, x28, #0xac0
13b2e4  12800004  mov      w4, #-1
13b2e8  aa1303e0  mov      x0, x19
13b2ec  f9004fa4  str      x4, [x29, #0x98]
13b2f0  911962b5  add      x21, x21, #0x658
13b2f4  900003d4  adrp     x20, #0x1b3000
13b2f8  9400240d  bl       #0x14432c  ; => 14432c <cprintf>
13b2fc  91174294  add      x20, x20, #0x5d0  ; -> 1b35d0 "error: load recovery is failed
"
13b300  aa1503e0  mov      x0, x21
13b304  9400240a  bl       #0x14432c  ; => 14432c <cprintf>
13b308  aa1403e0  mov      x0, x20
13b30c  94002408  bl       #0x14432c  ; => 14432c <cprintf>
13b310  97ff548a  bl       #0x110538  ; => 110538 <get_boot_time>
13b314  2a0003e1  mov      w1, w0
13b318  910e6320  add      x0, x25, #0x398
13b31c  97ff7e35  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b320  aa1303e0  mov      x0, x19
13b324  97ff7e33  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b328  aa1503e0  mov      x0, x21
13b32c  97ff7e31  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b330  aa1403e0  mov      x0, x20
13b334  97ff7e2f  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b338  f94206f7  ldr      x23, [x23, #0x408]
13b33c  2a1603e0  mov      w0, w22
13b340  f94002e1  ldr      x1, [x23]
13b344  f9400c21  ldr      x1, [x1, #0x18]
13b348  d63f0020  blr      x1
13b34c  f9404fa4  ldr      x4, [x29, #0x98]
13b350  17ffffd0  b        #0x13b290  ; => 13b290 <download_recovery_to_ram+0x5d8>
13b354  12800004  mov      w4, #-1
13b358  aa1803e0  mov      x0, x24
13b35c  f9004fa4  str      x4, [x29, #0x98]
13b360  900003d3  adrp     x19, #0x1b3000
13b364  940023f2  bl       #0x14432c  ; => 14432c <cprintf>
13b368  910ee273  add      x19, x19, #0x3b8  ; -> 1b33b8 "error: open update.app in sdcard failed
"
13b36c  aa1403e0  mov      x0, x20
13b370  940023ef  bl       #0x14432c  ; => 14432c <cprintf>
13b374  aa1303e0  mov      x0, x19
13b378  940023ed  bl       #0x14432c  ; => 14432c <cprintf>
13b37c  97ff546f  bl       #0x110538  ; => 110538 <get_boot_time>
13b380  2a0003e1  mov      w1, w0
13b384  aa1a03e0  mov      x0, x26
13b388  97ff7e1a  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b38c  aa1803e0  mov      x0, x24
13b390  97ff7e18  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b394  aa1403e0  mov      x0, x20
13b398  97ff7e16  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b39c  aa1303e0  mov      x0, x19
13b3a0  97ff7e14  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b3a4  f9404fa4  ldr      x4, [x29, #0x98]
13b3a8  17ffffba  b        #0x13b290  ; => 13b290 <download_recovery_to_ram+0x5d8>
13b3ac  97ff5463  bl       #0x110538  ; => 110538 <get_boot_time>
13b3b0  2a0003e1  mov      w1, w0
13b3b4  aa1803e0  mov      x0, x24
13b3b8  97ff7e0e  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b3bc  aa1b03e0  mov      x0, x27
13b3c0  97ff7e0c  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b3c4  aa1403e0  mov      x0, x20
13b3c8  97ff7e0a  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b3cc  900003c0  adrp     x0, #0x1b3000
13b3d0  91104000  add      x0, x0, #0x410  ; -> 1b3410 "verify: seek error from file header
"
13b3d4  97ff7e07  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b3d8  17fffed1  b        #0x13af1c  ; => 13af1c <download_recovery_to_ram+0x264>
13b3dc  97ff5457  bl       #0x110538  ; => 110538 <get_boot_time>
13b3e0  2a0003e1  mov      w1, w0
13b3e4  f94043a0  ldr      x0, [x29, #0x80]
13b3e8  97ff7e02  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b3ec  f9403fa0  ldr      x0, [x29, #0x78]
13b3f0  97ff7e00  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b3f4  aa1803e0  mov      x0, x24
13b3f8  97ff7dfe  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b3fc  900003c0  adrp     x0, #0x1b3000
13b400  9114c000  add      x0, x0, #0x530  ; -> 1b3530 "fat_file_read Error
"
13b404  97ff7dfb  bl       #0x11abf0  ; => 11abf0 <log_buffer>
13b408  17ffffb6  b        #0x13b2e0  ; => 13b2e0 <download_recovery_to_ram+0x628>
