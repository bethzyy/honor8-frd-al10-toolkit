13682c  a9bc7bfd  stp      x29, x30, [sp, #-0x40]!
136830  52800001  mov      w1, #0
136834  5284f682  mov      w2, #0x27b4
136838  910003fd  mov      x29, sp
13683c  a90153f3  stp      x19, x20, [sp, #0x10]
136840  f00008d3  adrp     x19, #0x251000
136844  f00008d4  adrp     x20, #0x251000
136848  a9025bf5  stp      x21, x22, [sp, #0x20]
13684c  f947a660  ldr      x0, [x19, #0xf48]
136850  94003953  bl       #0x144d9c  ; => 144d9c <memset>
136854  900008e0  adrp     x0, #0x252000
136858  52800001  mov      w1, #0
13685c  52827902  mov      w2, #0x13c8
136860  f9400000  ldr      x0, [x0]
136864  9400394e  bl       #0x144d9c  ; => 144d9c <memset>
136868  f945ba94  ldr      x20, [x20, #0xb70]
13686c  aa1403e0  mov      x0, x20
136870  97ffff7c  bl       #0x136660  ; => 136660 <Fat_Get_DBT_Start_Sector>
136874  35001640  cbnz     w0, #0x136b3c
136878  f00008d6  adrp     x22, #0x251000
13687c  52800021  mov      w1, #1
136880  f94466d5  ldr      x21, [x22, #0x8c8]
136884  aa1503e2  mov      x2, x21
136888  97fffce2  bl       #0x135c10  ; => 135c10 <SDLoad_SD_ReadSectors>
13688c  34001620  cbz      w0, #0x136b50
136890  97ff672a  bl       #0x110538  ; => 110538 <get_boot_time>
136894  2a0003e1  mov      w1, w0
136898  f0000260  adrp     x0, #0x185000
13689c  910e6000  add      x0, x0, #0x398  ; -> 185398 "[%d ms]"
1368a0  97ff90d4  bl       #0x11abf0  ; => 11abf0 <log_buffer>
1368a4  d00003c0  adrp     x0, #0x1b0000
1368a8  913be000  add      x0, x0, #0xef8  ; -> 1b0ef8 "FS"
1368ac  97ff90d1  bl       #0x11abf0  ; => 11abf0 <log_buffer>
1368b0  b0000300  adrp     x0, #0x197000
1368b4  91196000  add      x0, x0, #0x658  ; -> 197658 ": "
1368b8  97ff90ce  bl       #0x11abf0  ; => 11abf0 <log_buffer>
1368bc  b9400281  ldr      w1, [x20]
1368c0  f00003c0  adrp     x0, #0x1b1000
1368c4  911f4000  add      x0, x0, #0x7d0  ; -> 1b17d0 " gl_Fat_Start_Sector %d 

"
1368c8  97ff90ca  bl       #0x11abf0  ; => 11abf0 <log_buffer>
1368cc  394002a1  ldrb     w1, [x21]
1368d0  121e7821  and      w1, w1, #0xfffffffd
1368d4  53001c21  uxtb     w1, w1
1368d8  7103a43f  cmp      w1, #0xe9
1368dc  540001e0  b.eq     #0x136918  ; => 136918 <SDLoad_FS_Init+0xec>
1368e0  f00003c0  adrp     x0, #0x1b1000
1368e4  911fc000  add      x0, x0, #0x7f0  ; -> 1b17f0 "_______SDLoad_determine_fat_type____Error__0xE9_0xEB________"
1368e8  97fffce4  bl       #0x135c78  ; => 135c78 <SDLoad_Trace>
1368ec  52800101  mov      w1, #8
1368f0  f947a673  ldr      x19, [x19, #0xf48]
1368f4  f00003c0  adrp     x0, #0x1b1000
1368f8  912e4000  add      x0, x0, #0xb90  ; -> 1b1b90 "------SDLoad_FS_Init:FS Type Error------"
1368fc  b927b261  str      w1, [x19, #0x27b0]
136900  97fffcde  bl       #0x135c78  ; => 135c78 <SDLoad_Trace>
136904  12800000  mov      w0, #-1
136908  a94153f3  ldp      x19, x20, [sp, #0x10]
13690c  a9425bf5  ldp      x21, x22, [sp, #0x20]
136910  a8c47bfd  ldp      x29, x30, [sp], #0x40
136914  d65f03c0  ret      
136918  9107faa1  add      x1, x21, #0x1fe
13691c  9100fba0  add      x0, x29, #0x3e
136920  52800042  mov      w2, #2
136924  94003826  bl       #0x1449bc  ; => 1449bc <memcpy>
136928  79407fa1  ldrh     w1, [x29, #0x3e]
13692c  52954aa0  mov      w0, #0xaa55
136930  6b00003f  cmp      w1, w0
136934  540000c0  b.eq     #0x13694c  ; => 13694c <SDLoad_FS_Init+0x120>
136938  f00003c0  adrp     x0, #0x1b1000
13693c  9120c000  add      x0, x0, #0x830  ; -> 1b1830 "_______SDLoad_determine_fat_type____Error__0xAA55________"
136940  97fffd34  bl       #0x135e10  ; => 135e10 <SDLoad_Trace_Param>
136944  52800101  mov      w1, #8
136948  17ffffea  b        #0x1368f0  ; => 1368f0 <SDLoad_FS_Init+0xc4>
13694c  394032a1  ldrb     w1, [x21, #0xc]
136950  39402ea0  ldrb     w0, [x21, #0xb]
136954  53185c21  lsl      w1, w1, #8
136958  39404aa4  ldrb     w4, [x21, #0x12]
13695c  39405ea2  ldrb     w2, [x21, #0x17]
136960  0b000021  add      w1, w1, w0
136964  394046a3  ldrb     w3, [x21, #0x11]
136968  53185c84  lsl      w4, w4, #8
13696c  39405aa0  ldrb     w0, [x21, #0x16]
136970  53185c42  lsl      w2, w2, #8
136974  53003c21  uxth     w1, w1
136978  0b030084  add      w4, w4, w3
13697c  0b000042  add      w2, w2, w0
136980  531b3c80  ubfiz    w0, w4, #5, #0x10
136984  51000424  sub      w4, w1, #1
136988  0b040004  add      w4, w0, w4
13698c  53003c42  uxth     w2, w2
136990  1ac10c84  sdiv     w4, w4, w1
136994  34000c82  cbz      w2, #0x136b24
136998  f94466c3  ldr      x3, [x22, #0x8c8]
13699c  39405061  ldrb     w1, [x3, #0x14]
1369a0  39404c60  ldrb     w0, [x3, #0x13]
1369a4  53185c21  lsl      w1, w1, #8
1369a8  0b000021  add      w1, w1, w0
1369ac  53003c21  uxth     w1, w1
1369b0  34000aa1  cbz      w1, #0x136b04
1369b4  f94466d6  ldr      x22, [x22, #0x8c8]
1369b8  f947a674  ldr      x20, [x19, #0xf48]
1369bc  39403ec0  ldrb     w0, [x22, #0xf]
1369c0  394042c5  ldrb     w5, [x22, #0x10]
1369c4  39403ac3  ldrb     w3, [x22, #0xe]
1369c8  53185c00  lsl      w0, w0, #8
1369cc  394036c6  ldrb     w6, [x22, #0xd]
1369d0  0b030000  add      w0, w0, w3
1369d4  1b027ca2  mul      w2, w5, w2
1369d8  0b202042  add      w2, w2, w0, uxth
1369dc  0b020082  add      w2, w4, w2
1369e0  4b020021  sub      w1, w1, w2
1369e4  1ac60821  udiv     w1, w1, w6
1369e8  b9000281  str      w1, [x20]
1369ec  713fd03f  cmp      w1, #0xff4
1369f0  54000ba9  b.ls     #0x136b64  ; => 136b64 <SDLoad_FS_Init+0x338>
1369f4  529ffe80  mov      w0, #0xfff4
1369f8  6b00003f  cmp      w1, w0
1369fc  540006a9  b.ls     #0x136ad0  ; => 136ad0 <SDLoad_FS_Init+0x2a4>
136a00  f00003c0  adrp     x0, #0x1b1000
136a04  52800095  mov      w21, #4
136a08  91234000  add      x0, x0, #0x8d0  ; -> 1b18d0 "_______SDLoad_determine_fat_type____FAT32_____"
136a0c  97fffc9b  bl       #0x135c78  ; => 135c78 <SDLoad_Trace>
136a10  b927b295  str      w21, [x20, #0x27b0]
136a14  aa1603e0  mov      x0, x22
136a18  97fffe37  bl       #0x1362f4  ; => 1362f4 <SDLoade_GetBootSectorFat32>
136a1c  35000ae0  cbnz     w0, #0x136b78
136a20  39007e95  strb     w21, [x20, #0x1f]
136a24  52800020  mov      w0, #1
136a28  b927aa80  str      w0, [x20, #0x27a8]
136a2c  f00003c0  adrp     x0, #0x1b1000
136a30  91258000  add      x0, x0, #0x960  ; -> 1b1960 "_______SDLoad_FS_Init____SDLOAD_VAR_FS_FS_NUMBERS_OF_FAT_____"
136a34  f947a673  ldr      x19, [x19, #0xf48]
136a38  39407661  ldrb     w1, [x19, #0x1d]
136a3c  97fffcf5  bl       #0x135e10  ; => 135e10 <SDLoad_Trace_Param>
136a40  b9400661  ldr      w1, [x19, #4]
136a44  f00003c0  adrp     x0, #0x1b1000
136a48  91268000  add      x0, x0, #0x9a0  ; -> 1b19a0 "_______SDLoad_FS_Init____SDLOAD_VAR_FS_FS_SECTORS_PER_FAT_____"
136a4c  97fffcf1  bl       #0x135e10  ; => 135e10 <SDLoad_Trace_Param>
136a50  79402e61  ldrh     w1, [x19, #0x16]
136a54  f00003c0  adrp     x0, #0x1b1000
136a58  91278000  add      x0, x0, #0x9e0  ; -> 1b19e0 "_______SDLoad_FS_Init____SDLOAD_VAR_FS_FS_RESERVE_SECTORS_____"
136a5c  97fffced  bl       #0x135e10  ; => 135e10 <SDLoad_Trace_Param>
136a60  79403261  ldrh     w1, [x19, #0x18]
136a64  f00003c0  adrp     x0, #0x1b1000
136a68  91288000  add      x0, x0, #0xa20  ; -> 1b1a20 "_______SDLoad_FS_Init____SDLOAD_VAR_FS_FS_MAX_ROOT_ENTRIES_____"
136a6c  97fffce9  bl       #0x135e10  ; => 135e10 <SDLoad_Trace_Param>
136a70  79402a61  ldrh     w1, [x19, #0x14]
136a74  f00003c0  adrp     x0, #0x1b1000
136a78  91298000  add      x0, x0, #0xa60  ; -> 1b1a60 "_______SDLoad_FS_Init____SDLOAD_VAR_FS_FS_BYTES_PER_SECTOR_____"
136a7c  97fffce5  bl       #0x135e10  ; => 135e10 <SDLoad_Trace_Param>
136a80  39407261  ldrb     w1, [x19, #0x1c]
136a84  f00003c0  adrp     x0, #0x1b1000
136a88  912a8000  add      x0, x0, #0xaa0  ; -> 1b1aa0 "_______SDLoad_FS_Init____SDLOAD_VAR_FS_FS_SECTORS_PER_CLUSTER_____"
136a8c  97fffce1  bl       #0x135e10  ; => 135e10 <SDLoad_Trace_Param>
136a90  39407e61  ldrb     w1, [x19, #0x1f]
136a94  f00003c0  adrp     x0, #0x1b1000
136a98  912ba000  add      x0, x0, #0xae8  ; -> 1b1ae8 "_______SDLoad_FS_Init____SDLOAD_VAR_FS_FS_FATENTRYSIZE_____"
136a9c  97fffcdd  bl       #0x135e10  ; => 135e10 <SDLoad_Trace_Param>
136aa0  b9400261  ldr      w1, [x19]
136aa4  f00003c0  adrp     x0, #0x1b1000
136aa8  912ca000  add      x0, x0, #0xb28  ; -> 1b1b28 "_______SDLoad_FS_Init____SDLOAD_VAR_FS_FS_CLUSTER_COUNT_____"
136aac  97fffcd9  bl       #0x135e10  ; => 135e10 <SDLoad_Trace_Param>
136ab0  f00003c0  adrp     x0, #0x1b1000
136ab4  912da000  add      x0, x0, #0xb68  ; -> 1b1b68 "_______SDLoad_FS_Init____End_____"
136ab8  97fffc70  bl       #0x135c78  ; => 135c78 <SDLoad_Trace>
136abc  52800000  mov      w0, #0
136ac0  a94153f3  ldp      x19, x20, [sp, #0x10]
136ac4  a9425bf5  ldp      x21, x22, [sp, #0x20]
136ac8  a8c47bfd  ldp      x29, x30, [sp], #0x40
136acc  d65f03c0  ret      
136ad0  f00003c0  adrp     x0, #0x1b1000
136ad4  52800055  mov      w21, #2
136ad8  91228000  add      x0, x0, #0x8a0  ; -> 1b18a0 "_______SDLoad_determine_fat_type____FAT16_____"
136adc  97fffc67  bl       #0x135c78  ; => 135c78 <SDLoad_Trace>
136ae0  b927b295  str      w21, [x20, #0x27b0]
136ae4  aa1603e0  mov      x0, x22
136ae8  97fffd9b  bl       #0x136154  ; => 136154 <SDLoade_GetBootSectorFat1216>
136aec  34fff9a0  cbz      w0, #0x136a20
136af0  f00003c0  adrp     x0, #0x1b1000
136af4  91240000  add      x0, x0, #0x900  ; -> 1b1900 "-----SDLoad_FS_Init:FS Type Error  1216------"
136af8  97fffc60  bl       #0x135c78  ; => 135c78 <SDLoad_Trace>
136afc  12800000  mov      w0, #-1
136b00  17ffff82  b        #0x136908  ; => 136908 <SDLoad_FS_Init+0xdc>
136b04  39408461  ldrb     w1, [x3, #0x21]
136b08  39408066  ldrb     w6, [x3, #0x20]
136b0c  39408865  ldrb     w5, [x3, #0x22]
136b10  39408c60  ldrb     w0, [x3, #0x23]
136b14  0b0120c1  add      w1, w6, w1, lsl #8
136b18  0b054021  add      w1, w1, w5, lsl #16
136b1c  0b006021  add      w1, w1, w0, lsl #24
136b20  17ffffa5  b        #0x1369b4  ; => 1369b4 <SDLoad_FS_Init+0x188>
136b24  394096a2  ldrb     w2, [x21, #0x25]
136b28  394092a0  ldrb     w0, [x21, #0x24]
136b2c  53185c42  lsl      w2, w2, #8
136b30  0b000042  add      w2, w2, w0
136b34  53003c42  uxth     w2, w2
136b38  17ffff98  b        #0x136998  ; => 136998 <SDLoad_FS_Init+0x16c>
136b3c  f00003c0  adrp     x0, #0x1b1000
136b40  911d4000  add      x0, x0, #0x750  ; -> 1b1750 "--------SDLoad_FS_Init:Fat_Get_DBT_Start_Sector-----Fail------"
136b44  97fffc4d  bl       #0x135c78  ; => 135c78 <SDLoad_Trace>
136b48  12800000  mov      w0, #-1
136b4c  17ffff6f  b        #0x136908  ; => 136908 <SDLoad_FS_Init+0xdc>
136b50  f00003c0  adrp     x0, #0x1b1000
136b54  911e4000  add      x0, x0, #0x790  ; -> 1b1790 "--------SDLoad_FS_Init:SDLoad_SD_ReadSectorst-----Fail------"
136b58  97fffc48  bl       #0x135c78  ; => 135c78 <SDLoad_Trace>
136b5c  12800000  mov      w0, #-1
136b60  17ffff6a  b        #0x136908  ; => 136908 <SDLoad_FS_Init+0xdc>
136b64  f00003c0  adrp     x0, #0x1b1000
136b68  9121c000  add      x0, x0, #0x870  ; -> 1b1870 "_______SDLoad_determine_fat_type____FAT12_____"
136b6c  97fffc43  bl       #0x135c78  ; => 135c78 <SDLoad_Trace>
136b70  52800021  mov      w1, #1
136b74  17ffff5f  b        #0x1368f0  ; => 1368f0 <SDLoad_FS_Init+0xc4>
136b78  f00003c0  adrp     x0, #0x1b1000
136b7c  9124c000  add      x0, x0, #0x930  ; -> 1b1930 "-----SDLoad_FS_Init:FS Type Error  32------"
136b80  97fffc3e  bl       #0x135c78  ; => 135c78 <SDLoad_Trace>
136b84  12800000  mov      w0, #-1
136b88  17ffff60  b        #0x136908  ; => 136908 <SDLoad_FS_Init+0xdc>
