0040a880  aa0103f4  mov      x20, x1
0040a884  aa0003f3  mov      x19, x0
0040a888  910023e0  add      x0, sp, #8
0040a88c  f94002b5  ldr      x21, [x21]
0040a890  321903e2  mov      w2, #0x80
0040a894  2a1f03e1  mov      w1, wzr
0040a898  f81d83b5  stur     x21, [x29, #-0x28]
0040a89c  94036fc9  bl       #0x4e67c0  ; => 4e67c0
0040a8a0  90000aa0  adrp     x0, #0x55e000
0040a8a4  91000000  add      x0, x0, #0  ; -> 55e000 "enter hisee_post_write_func"
0040a8a8  94039505  bl       #0x4efcbc  ; => 4efcbc
0040a8ac  b4000113  cbz      x19, #0x40a8cc
0040a8b0  b40000f4  cbz      x20, #0x40a8cc
0040a8b4  aa1303e0  mov      x0, x19
0040a8b8  97fffd77  bl       #0x409e94  ; => 409e94
0040a8bc  34000200  cbz      w0, #0x40a8fc
0040a8c0  90000aa0  adrp     x0, #0x55e000
0040a8c4  91034000  add      x0, x0, #0xd0  ; -> 55e0d0 "hisee : default_post_write_func Fail !!!"
0040a8c8  14000003  b        #0x40a8d4  ; => 40a8d4
0040a8cc  90000aa0  adrp     x0, #0x55e000
0040a8d0  91040000  add      x0, x0, #0x100  ; -> 55e100 "hisee_post_write_func: input arg is null"
0040a8d4  940394fa  bl       #0x4efcbc  ; => 4efcbc
0040a8d8  321e03e0  mov      w0, #4
0040a8dc  f85d83a8  ldur     x8, [x29, #-0x28]
0040a8e0  cb0802a8  sub      x8, x21, x8
0040a8e4  b5000ce8  cbnz     x8, #0x40aa80
0040a8e8  d10083bf  sub      sp, x29, #0x20
0040a8ec  a9427bfd  ldp      x29, x30, [sp, #0x20]
0040a8f0  a9414ff4  ldp      x20, x19, [sp, #0x10]
0040a8f4  a8c357f6  ldp      x22, x21, [sp], #0x30
0040a8f8  d65f03c0  ret      
0040a8fc  97fff8c3  bl       #0x408c08  ; => 408c08
0040a900  b40006e0  cbz      x0, #0x40a9dc
0040a904  52a12208  mov      w8, #0x9100000
0040a908  72810b08  movk     w8, #0x858
0040a90c  b8686808  ldr      w8, [x0, x8]
0040a910  340006c8  cbz      w8, #0x40a9e8
0040a914  52a000e0  mov      w0, #0x70000
0040a918  72942400  movk     w0, #0xa120
0040a91c  9403869e  bl       #0x4ec394  ; => 4ec394
0040a920  d0000940  adrp     x0, #0x534000
0040a924  911ad800  add      x0, x0, #0x6b6  ; -> 5346b6 "/sys/devices/platform/0.hisee/hisee_power"
0040a928  321f03e1  mov      w1, #2
0040a92c  94037bc0  bl       #0x4e982c  ; => 4e982c
0040a930  2a0003f3  mov      w19, w0
0040a934  37f807d3  tbnz     w19, #0x1f, #0x40aa2c
0040a938  d0000941  adrp     x1, #0x534000
0040a93c  911bc421  add      x1, x1, #0x6f1  ; -> 5346f1 "hisee_poweron_upgrade"
0040a940  528002c2  mov      w2, #0x16
0040a944  528002c3  mov      w3, #0x16
0040a948  2a1303e0  mov      w0, w19
0040a94c  9403ca62  bl       #0x4fd2d4  ; => 4fd2d4
0040a950  f100581f  cmp      x0, #0x16
0040a954  54000521  b.ne     #0x40a9f8  ; => 40a9f8
0040a958  d0000940  adrp     x0, #0x534000
0040a95c  911c7000  add      x0, x0, #0x71c  ; -> 53471c "write_length = %ld
"
0040a960  528002c1  mov      w1, #0x16
0040a964  94039461  bl       #0x4efae8  ; => 4efae8
0040a968  2a1303e0  mov      w0, w19
0040a96c  940373cf  bl       #0x4e78a8  ; => 4e78a8
0040a970  52a000e0  mov      w0, #0x70000
0040a974  72942400  movk     w0, #0xa120
0040a978  94038687  bl       #0x4ec394  ; => 4ec394
0040a97c  d0000940  adrp     x0, #0x534000
0040a980  911cc000  add      x0, x0, #0x730  ; -> 534730 "/sys/devices/platform/0.hisee/hisee_ioctl"
0040a984  321f03e1  mov      w1, #2
0040a988  94037ba9  bl       #0x4e982c  ; => 4e982c
0040a98c  2a0003f3  mov      w19, w0
0040a990  37f80633  tbnz     w19, #0x1f, #0x40aa54
0040a994  d0000941  adrp     x1, #0x534000
0040a998  911d6821  add      x1, x1, #0x75a  ; -> 53475a "cos_image_upgrade"
0040a99c  52800242  mov      w2, #0x12
0040a9a0  52800243  mov      w3, #0x12
0040a9a4  2a1303e0  mov      w0, w19
0040a9a8  9403ca4b  bl       #0x4fd2d4  ; => 4fd2d4
0040a9ac  aa0003f4  mov      x20, x0
0040a9b0  d0000940  adrp     x0, #0x534000
0040a9b4  911c7000  add      x0, x0, #0x71c  ; -> 53471c "write_length = %ld
"
0040a9b8  aa1403e1  mov      x1, x20
0040a9bc  9403944b  bl       #0x4efae8  ; => 4efae8
0040a9c0  f1004a9f  cmp      x20, #0x12
0040a9c4  540001a1  b.ne     #0x40a9f8  ; => 40a9f8
0040a9c8  2a1303e0  mov      w0, w19
0040a9cc  940373b7  bl       #0x4e78a8  ; => 4e78a8
0040a9d0  90000aa0  adrp     x0, #0x55e000
0040a9d4  91008000  add      x0, x0, #0x20  ; -> 55e020 "hisee update success!"
0040a9d8  14000006  b        #0x40a9f0  ; => 40a9f0
0040a9dc  90000aa0  adrp     x0, #0x55e000
0040a9e0  91024000  add      x0, x0, #0x90  ; -> 55e090 "hisee_post_write_func: cur_ptr_receiving_buf_property is null"
0040a9e4  17ffffbc  b        #0x40a8d4  ; => 40a8d4
0040a9e8  90000aa0  adrp     x0, #0x55e000
0040a9ec  91010000  add      x0, x0, #0x40  ; -> 55e040 "hisee_post_write_func: just check hisee.img, no need to cos update"
0040a9f0  940394b3  bl       #0x4efcbc  ; => 4efcbc
0040a9f4  14000021  b        #0x40aa78  ; => 40aa78
0040a9f8  910023e1  add      x1, sp, #8
0040a9fc  321903e2  mov      w2, #0x80
0040aa00  321903e3  mov      w3, #0x80
0040aa04  2a1303e0  mov      w0, w19
0040aa08  9403c8d0  bl       #0x4fcd48  ; => 4fcd48
0040aa0c  d0000940  adrp     x0, #0x534000
0040aa10  911c1c00  add      x0, x0, #0x707  ; -> 534707 "cos update err : %s
"
0040aa14  910023e1  add      x1, sp, #8
0040aa18  39021fff  strb     wzr, [sp, #0x87]
0040aa1c  94039433  bl       #0x4efae8  ; => 4efae8
0040aa20  2a1303e0  mov      w0, w19
0040aa24  940373a1  bl       #0x4e78a8  ; => 4e78a8
0040aa28  14000014  b        #0x40aa78  ; => 40aa78
0040aa2c  94037449  bl       #0x4e7b50  ; => 4e7b50
0040aa30  b9400000  ldr      w0, [x0]
0040aa34  94037d8a  bl       #0x4ea05c  ; => 4ea05c
0040aa38  aa0003e2  mov      x2, x0
0040aa3c  d0000940  adrp     x0, #0x534000
0040aa40  d0000941  adrp     x1, #0x534000
0040aa44  911b8000  add      x0, x0, #0x6e0  ; -> 5346e0 "open %s fail,%s
"
0040aa48  911ad821  add      x1, x1, #0x6b6  ; -> 5346b6 "/sys/devices/platform/0.hisee/hisee_power"
0040aa4c  94039427  bl       #0x4efae8  ; => 4efae8
0040aa50  1400000a  b        #0x40aa78  ; => 40aa78
0040aa54  9403743f  bl       #0x4e7b50  ; => 4e7b50
0040aa58  b9400000  ldr      w0, [x0]
0040aa5c  94037d80  bl       #0x4ea05c  ; => 4ea05c
0040aa60  aa0003e2  mov      x2, x0
0040aa64  d0000940  adrp     x0, #0x534000
0040aa68  d0000941  adrp     x1, #0x534000
0040aa6c  911b8000  add      x0, x0, #0x6e0  ; -> 5346e0 "open %s fail,%s
"
0040aa70  911cc021  add      x1, x1, #0x730  ; -> 534730 "/sys/devices/platform/0.hisee/hisee_ioctl"
0040aa74  9403941d  bl       #0x4efae8  ; => 4efae8
0040aa78  2a1f03e0  mov      w0, wzr
0040aa7c  17ffff98  b        #0x40a8dc  ; => 40a8dc
0040aa80  9403b4eb  bl       #0x4f7e2c  ; => 4f7e2c
0040aa84  a9bf7bfd  stp      x29, x30, [sp, #-0x10]!
0040aa88  910003fd  mov      x29, sp
0040aa8c  aa0103e0  mov      x0, x1
0040aa90  2a0203e1  mov      w1, w2
0040aa94  97ffee28  bl       #0x406334  ; => 406334
0040aa98  7100001f  cmp      w0, #0
0040aa9c  1a9f17e8  cset     w8, eq
0040aaa0  531e7500  lsl      w0, w8, #2
0040aaa4  a8c17bfd  ldp      x29, x30, [sp], #0x10
0040aaa8  d65f03c0  ret      
0040aaac  a9bf7bfd  stp      x29, x30, [sp, #-0x10]!
0040aab0  910003fd  mov      x29, sp
0040aab4  3822483f  strb     wzr, [x1, w2, uxtw]
0040aab8  aa0103e0  mov      x0, x1
0040aabc  2a0203e1  mov      w1, w2
0040aac0  97fff227  bl       #0x40735c  ; => 40735c
0040aac4  2a0003e8  mov      w8, w0
0040aac8  2a1f03e0  mov      w0, wzr
0040aacc  12001d08  and      w8, w8, #0xff
0040aad0  35000168  cbnz     w8, #0x40aafc
0040aad4  d0000940  adrp     x0, #0x534000
0040aad8  911db000  add      x0, x0, #0x76c  ; -> 53476c "error:oemsbl version write error!
"
0040aadc  97ffd629  bl       #0x400380  ; => 400380
0040aae0  d0000940  adrp     x0, #0x534000
0040aae4  d0000941  adrp     x1, #0x534000
0040aae8  911e3c00  add      x0, x0, #0x78f  ; -> 53478f "%s,line=%d: error:oemsbl version write error!"
0040aaec  911ef421  add      x1, x1, #0x7bd  ; -> 5347bd "oemsbl_version_write_func"
0040aaf0  5280daa2  mov      w2, #0x6d5
0040aaf4  97ffed26  bl       #0x405f8c  ; => 405f8c
0040aaf8  320007e0  mov      w0, #3
0040aafc  a8c17bfd  ldp      x29, x30, [sp], #0x10
0040ab00  d65f03c0  ret      
0040ab04  a9bf7bfd  stp      x29, x30, [sp, #-0x10]!
0040ab08  910003fd  mov      x29, sp
0040ab0c  3822483f  strb     wzr, [x1, w2, uxtw]
0040ab10  aa0103e0  mov      x0, x1
0040ab14  2a0203e1  mov      w1, w2
0040ab18  97fff217  bl       #0x407374  ; => 407374
0040ab1c  2a0003e8  mov      w8, w0
0040ab20  2a1f03e0  mov      w0, wzr
0040ab24  12001d08  and      w8, w8, #0xff
0040ab28  35000168  cbnz     w8, #0x40ab54
0040ab2c  d0000940  adrp     x0, #0x534000
0040ab30  911f5c00  add      x0, x0, #0x7d7  ; -> 5347d7 "error:amss version write error!
"
0040ab34  97ffd613  bl       #0x400380  ; => 400380
0040ab38  d0000940  adrp     x0, #0x534000
0040ab3c  d0000941  adrp     x1, #0x534000
0040ab40  911fe000  add      x0, x0, #0x7f8  ; -> 5347f8 "%s,line=%d: error:amss version write error!"
0040ab44  91209021  add      x1, x1, #0x824  ; -> 534824 "amss_version_write_func"
0040ab48  5280ddc2  mov      w2, #0x6ee
0040ab4c  97ffed10  bl       #0x405f8c  ; => 405f8c
0040ab50  320007e0  mov      w0, #3
0040ab54  a8c17bfd  ldp      x29, x30, [sp], #0x10
0040ab58  d65f03c0  ret      
0040ab5c  a9bd57f6  stp      x22, x21, [sp, #-0x30]!
0040ab60  a9014ff4  stp      x20, x19, [sp, #0x10]
0040ab64  a9027bfd  stp      x29, x30, [sp, #0x20]
0040ab68  910083fd  add      x29, sp, #0x20
0040ab6c  2a0203f4  mov      w20, w2
0040ab70  aa0103f5  mov      x21, x1
0040ab74  97fff825  bl       #0x408c08  ; => 408c08
0040ab78  aa0003f3  mov      x19, x0
0040ab7c  d0000940  adrp     x0, #0x534000
0040ab80  d0000941  adrp     x1, #0x534000
0040ab84  9120f000  add      x0, x0, #0x83c  ; -> 53483c "%s,line=%d: oemsbl version list check Begin!
"
0040ab88  9121a821  add      x1, x1, #0x86a  ; -> 53486a "oemsbl_version_list_write_func"
0040ab8c  5280e0e2  mov      w2, #0x707
0040ab90  97ffecff  bl       #0x405f8c  ; => 405f8c
0040ab94  b40001b3  cbz      x19, #0x40abc8
0040ab98  52a12208  mov      w8, #0x9100000
0040ab9c  72810c08  movk     w8, #0x860
0040aba0  b8686a68  ldr      w8, [x19, x8]
0040aba4  7100091f  cmp      w8, #2
0040aba8  540001c1  b.ne     #0x40abe0  ; => 40abe0
0040abac  d0000940  adrp     x0, #0x534000
0040abb0  d0000941  adrp     x1, #0x534000
0040abb4  9123f800  add      x0, x0, #0x8fe  ; -> 5348fe "%s,line=%d: This is OTA update!
"
0040abb8  9121a821  add      x1, x1, #0x86a  ; -> 53486a "oemsbl_version_list_write_func"
0040abbc  5280e302  mov      w2, #0x718
0040abc0  97ffecf3  bl       #0x405f8c  ; => 405f8c
0040abc4  14000015  b        #0x40ac18  ; => 40ac18
0040abc8  d0000920  adrp     x0, #0x530000
0040abcc  d0000941  adrp     x1, #0x534000
0040abd0  91239000  add      x0, x0, #0x8e4  ; -> 5308e4 "%s,line=%d: cur_ptr_receiving_buf_property = NULL
"
0040abd4  9121a821  add      x1, x1, #0x86a  ; -> 53486a "oemsbl_version_list_write_func"
0040abd8  5280e122  mov      w2, #0x709
0040abdc  14000024  b        #0x40ac6c  ; => 40ac6c
0040abe0  d0000940  adrp     x0, #0x534000
0040abe4  d0000941  adrp     x1, #0x534000
0040abe8  91222400  add      x0, x0, #0x889  ; -> 534889 "%s,line=%d: This is NOT OTA update!
"
0040abec  9121a821  add      x1, x1, #0x86a  ; -> 53486a "oemsbl_version_list_write_func"
0040abf0  5280e1c2  mov      w2, #0x70e
0040abf4  97ffece6  bl       #0x405f8c  ; => 405f8c
0040abf8  52a12208  mov      w8, #0x9100000
0040abfc  72810d08  movk     w8, #0x868
0040ac00  8b080262  add      x2, x19, x8
0040ac04  aa1503e0  mov      x0, x21
0040ac08  2a1403e1  mov      w1, w20
0040ac0c  94000c54  bl       #0x40dd5c  ; => 40dd5c
0040ac10  12001c08  and      w8, w0, #0xff
0040ac14  340001c8  cbz      w8, #0x40ac4c
0040ac18  d0000940  adrp     x0, #0x534000
0040ac1c  d0000941  adrp     x1, #0x534000
0040ac20  91247c00  add      x0, x0, #0x91f  ; -> 53491f "%s,line=%d: oemsbl version list check end!
"
0040ac24  9121a821  add      x1, x1, #0x86a  ; -> 53486a "oemsbl_version_list_write_func"
0040ac28  5280e342  mov      w2, #0x71a
0040ac2c  97ffecd8  bl       #0x405f8c  ; => 405f8c
0040ac30  52a12208  mov      w8, #0x9100000
0040ac34  72810c88  movk     w8, #0x864
0040ac38  b8686a69  ldr      w9, [x19, x8]
0040ac3c  2a1f03e0  mov      w0, wzr
0040ac40  321f0129  orr      w9, w9, #2
0040ac44  b8286a69  str      w9, [x19, x8]
0040ac48  1400000b  b        #0x40ac74  ; => 40ac74
0040ac4c  d0000940  adrp     x0, #0x534000
0040ac50  9122b800  add      x0, x0, #0x8ae  ; -> 5348ae "oemsbl version list check error!
"
0040ac54  97ffd5cb  bl       #0x400380  ; => 400380
0040ac58  d0000940  adrp     x0, #0x534000
0040ac5c  d0000941  adrp     x1, #0x534000
0040ac60  91234000  add      x0, x0, #0x8d0  ; -> 5348d0 "%s,line=%d: oemsbl version list check error!
"
0040ac64  9121a821  add      x1, x1, #0x86a  ; -> 53486a "oemsbl_version_list_write_func"
0040ac68  5280e242  mov      w2, #0x712
0040ac6c  97ffecc8  bl       #0x405f8c  ; => 405f8c
0040ac70  320007e0  mov      w0, #3
0040ac74  a9427bfd  ldp      x29, x30, [sp, #0x20]
0040ac78  a9414ff4  ldp      x20, x19, [sp, #0x10]
0040ac7c  a8c357f6  ldp      x22, x21, [sp], #0x30
0040ac80  d65f03c0  ret      
0040ac84  a9bd57f6  stp      x22, x21, [sp, #-0x30]!
0040ac88  a9014ff4  stp      x20, x19, [sp, #0x10]
0040ac8c  a9027bfd  stp      x29, x30, [sp, #0x20]
0040ac90  910083fd  add      x29, sp, #0x20
0040ac94  2a0203f4  mov      w20, w2
0040ac98  aa0103f5  mov      x21, x1
0040ac9c  97fff7db  bl       #0x408c08  ; => 408c08
0040aca0  aa0003f3  mov      x19, x0
0040aca4  b40003f3  cbz      x19, #0x40ad20
0040aca8  97ffd92b  bl       #0x401154  ; => 401154
0040acac  350000c0  cbnz     w0, #0x40acc4
0040acb0  52a12208  mov      w8, #0x9100000
0040acb4  72810c08  movk     w8, #0x860
0040acb8  b8686a68  ldr      w8, [x19, x8]
0040acbc  7100091f  cmp      w8, #2
0040acc0  54000781  b.ne     #0x40adb0  ; => 40adb0
0040acc4  d0000940  adrp     x0, #0x534000
0040acc8  d0000941  adrp     x1, #0x534000
0040accc  9128a800  add      x0, x0, #0xa2a  ; -> 534a2a "%s,line=%d: This is factory version or OTA update,not need check emui version
"
0040acd0  91252c21  add      x1, x1, #0x94b  ; -> 53494b "amss_version_list_write_func"
0040acd4  5280e862  mov      w2, #0x743
0040acd8  97ffecad  bl       #0x405f8c  ; => 405f8c
0040acdc  d0000940  adrp     x0, #0x534000
0040ace0  d0000941  adrp     x1, #0x534000
0040ace4  9129e400  add      x0, x0, #0xa79  ; -> 534a79 "%s,line=%d: amss version list check Begin!
"
0040ace8  91252c21  add      x1, x1, #0x94b  ; -> 53494b "amss_version_list_write_func"
0040acec  5280e8c2  mov      w2, #0x746
0040acf0  97ffeca7  bl       #0x405f8c  ; => 405f8c
0040acf4  3940be68  ldrb     w8, [x19, #0x2f]
0040acf8  7100051f  cmp      w8, #1
0040acfc  54000221  b.ne     #0x40ad40  ; => 40ad40
0040ad00  d0000940  adrp     x0, #0x534000
0040ad04  d0000941  adrp     x1, #0x534000
0040ad08  912a9400  add      x0, x0, #0xaa5  ; -> 534aa5 "%s,line=%d: version checked ok
"
0040ad0c  91252c21  add      x1, x1, #0x94b  ; -> 53494b "amss_version_list_write_func"
0040ad10  5280e942  mov      w2, #0x74a
0040ad14  97ffec9e  bl       #0x405f8c  ; => 405f8c
0040ad18  2a1f03e0  mov      w0, wzr
0040ad1c  14000065  b        #0x40aeb0  ; => 40aeb0
0040ad20  d0000940  adrp     x0, #0x534000
0040ad24  d0000941  adrp     x1, #0x534000
0040ad28  91171000  add      x0, x0, #0x5c4  ; -> 5345c4 "%s,line=%d: cur_ptr_receiving_buf_property == NULL
"
0040ad2c  91252c21  add      x1, x1, #0x94b  ; -> 53494b "amss_version_list_write_func"
0040ad30  5280e602  mov      w2, #0x730
0040ad34  97ffec96  bl       #0x405f8c  ; => 405f8c
0040ad38  321e03e0  mov      w0, #4
0040ad3c  1400005d  b        #0x40aeb0  ; => 40aeb0
0040ad40  97ffd905  bl       #0x401154  ; => 401154
0040ad44  350000c0  cbnz     w0, #0x40ad5c
0040ad48  52a12208  mov      w8, #0x9100000
0040ad4c  72810c08  movk     w8, #0x860
0040ad50  b8686a68  ldr      w8, [x19, x8]
0040ad54  7100091f  cmp      w8, #2
0040ad58  54000681  b.ne     #0x40ae28  ; => 40ae28
0040ad5c  d0000940  adrp     x0, #0x534000
0040ad60  d0000941  adrp     x1, #0x534000
0040ad64  912da400  add      x0, x0, #0xb69  ; -> 534b69 "%s,line=%d: This is factory version or OTA update!
"
0040ad68  91252c21  add      x1, x1, #0x94b  ; -> 53494b "amss_version_list_write_func"
0040ad6c  5280eb82  mov      w2, #0x75c
0040ad70  97ffec87  bl       #0x405f8c  ; => 405f8c
0040ad74  d0000940  adrp     x0, #0x534000
0040ad78  d0000941  adrp     x1, #0x534000
0040ad7c  912e7400  add      x0, x0, #0xb9d  ; -> 534b9d "%s,line=%d: amss version list check end!
"
0040ad80  91252c21  add      x1, x1, #0x94b  ; -> 53494b "amss_version_list_write_func"
0040ad84  5280ebc2  mov      w2, #0x75e
0040ad88  97ffec81  bl       #0x405f8c  ; => 405f8c
0040ad8c  52a12208  mov      w8, #0x9100000
0040ad90  72810c88  movk     w8, #0x864
0040ad94  b8686a69  ldr      w9, [x19, x8]
0040ad98  2a1f03e0  mov      w0, wzr
0040ad9c  320003ea  mov      w10, #1
0040ada0  321e0129  orr      w9, w9, #4
0040ada4  b8286a69  str      w9, [x19, x8]
0040ada8  3900be6a  strb     w10, [x19, #0x2f]
0040adac  14000041  b        #0x40aeb0  ; => 40aeb0
0040adb0  d0000940  adrp     x0, #0x534000
0040adb4  d0000941  adrp     x1, #0x534000
0040adb8  9125a000  add      x0, x0, #0x968  ; -> 534968 "%s,line=%d: This is normal version and NOT OTA update, need check emui version!
"
0040adbc  91252c21  add      x1, x1, #0x94b  ; -> 53494b "amss_version_list_write_func"
0040adc0  5280e6c2  mov      w2, #0x736
0040adc4  97ffec72  bl       #0x405f8c  ; => 405f8c
0040adc8  aa1503e0  mov      x0, x21
0040adcc  2a1403e1  mov      w1, w20
0040add0  94000c48  bl       #0x40def0  ; => 40def0
0040add4  12001c08  and      w8, w0, #0xff
0040add8  35fff828  cbnz     w8, #0x40acdc
0040addc  d0000940  adrp     x0, #0x534000
0040ade0  9126e400  add      x0, x0, #0x9b9  ; -> 5349b9 "emui version list check error!
"
0040ade4  97ffd567  bl       #0x400380  ; => 400380
0040ade8  d0000953  adrp     x19, #0x534000
0040adec  d0000940  adrp     x0, #0x534000
0040adf0  91252e73  add      x19, x19, #0x94b  ; -> 53494b "amss_version_list_write_func"
0040adf4  91276400  add      x0, x0, #0x9d9  ; -> 5349d9 "%s,line=%d: emui version list check error!
"
0040adf8  5280e762  mov      w2, #0x73b
0040adfc  aa1303e1  mov      x1, x19
0040ae00  97ffec63  bl       #0x405f8c  ; => 405f8c
0040ae04  d0000940  adrp     x0, #0x534000
0040ae08  91281400  add      x0, x0, #0xa05  ; -> 534a05 "%s,line=%d: push SD_EMUI_VER_CHK_L4
"
0040ae0c  5280e782  mov      w2, #0x73c
0040ae10  aa1303e1  mov      x1, x19
0040ae14  97ffec5e  bl       #0x405f8c  ; => 405f8c
0040ae18  d0000ec0  adrp     x0, #0x5e4000
0040ae1c  f9445000  ldr      x0, [x0, #0x8a0]
0040ae20  52800d81  mov      w1, #0x6c
0040ae24  14000021  b        #0x40aea8  ; => 40aea8
0040ae28  d0000940  adrp     x0, #0x534000
0040ae2c  d0000941  adrp     x1, #0x534000
0040ae30  912b1400  add      x0, x0, #0xac5  ; -> 534ac5 "%s,line=%d: This is normal version and NOT OTA update!
"
0040ae34  91252c21  add      x1, x1, #0x94b  ; -> 53494b "amss_version_list_write_func"
0040ae38  5280ea02  mov      w2, #0x750
0040ae3c  97ffec54  bl       #0x405f8c  ; => 405f8c
0040ae40  52a12208  mov      w8, #0x9100000
0040ae44  72811108  movk     w8, #0x888
0040ae48  8b080262  add      x2, x19, x8
0040ae4c  aa1503e0  mov      x0, x21
0040ae50  2a1403e1  mov      w1, w20
0040ae54  94000bc2  bl       #0x40dd5c  ; => 40dd5c
0040ae58  12001c08  and      w8, w0, #0xff
0040ae5c  35fff8c8  cbnz     w8, #0x40ad74
0040ae60  d0000940  adrp     x0, #0x534000
0040ae64  912bf400  add      x0, x0, #0xafd  ; -> 534afd "amss version list check error!
"
0040ae68  97ffd546  bl       #0x400380  ; => 400380
0040ae6c  d0000953  adrp     x19, #0x534000
0040ae70  d0000940  adrp     x0, #0x534000
0040ae74  91252e73  add      x19, x19, #0x94b  ; -> 53494b "amss_version_list_write_func"
0040ae78  912c7400  add      x0, x0, #0xb1d  ; -> 534b1d "%s,line=%d: amss version list check error!
"
0040ae7c  5280ea82  mov      w2, #0x754
0040ae80  aa1303e1  mov      x1, x19
0040ae84  97ffec42  bl       #0x405f8c  ; => 405f8c
0040ae88  d0000940  adrp     x0, #0x534000
0040ae8c  912d2400  add      x0, x0, #0xb49  ; -> 534b49 "%s,line=%d: push SD_VER_CHK_L4
"
0040ae90  5280eaa2  mov      w2, #0x755
0040ae94  aa1303e1  mov      x1, x19
0040ae98  97ffec3d  bl       #0x405f8c  ; => 405f8c
0040ae9c  d0000ec0  adrp     x0, #0x5e4000
0040aea0  f9445000  ldr      x0, [x0, #0x8a0]
0040aea4  52800d01  mov      w1, #0x68
0040aea8  94012595  bl       #0x4544fc  ; => 4544fc
0040aeac  320007e0  mov      w0, #3
0040aeb0  a9427bfd  ldp      x29, x30, [sp, #0x20]
0040aeb4  a9414ff4  ldp      x20, x19, [sp, #0x10]
0040aeb8  a8c357f6  ldp      x22, x21, [sp], #0x30
0040aebc  d65f03c0  ret      
0040aec0  a9bd57f6  stp      x22, x21, [sp, #-0x30]!
0040aec4  a9014ff4  stp      x20, x19, [sp, #0x10]
0040aec8  a9027bfd  stp      x29, x30, [sp, #0x20]
0040aecc  910083fd  add      x29, sp, #0x20
0040aed0  d101c3ff  sub      sp, sp, #0x70
0040aed4  d0000ed6  adrp     x22, #0x5e4000
0040aed8  f9444ad6  ldr      x22, [x22, #0x890]
0040aedc  2a0203f4  mov      w20, w2
0040aee0  aa0103f3  mov      x19, x1
0040aee4  f94002d6  ldr      x22, [x22]
0040aee8  f81d83b6  stur     x22, [x29, #-0x28]
0040aeec  a905ffff  stp      xzr, xzr, [sp, #0x58]
0040aef0  a904ffff  stp      xzr, xzr, [sp, #0x48]
0040aef4  a903ffff  stp      xzr, xzr, [sp, #0x38]
0040aef8  a902ffff  stp      xzr, xzr, [sp, #0x28]
0040aefc  a901ffff  stp      xzr, xzr, [sp, #0x18]
0040af00  a900ffff  stp      xzr, xzr, [sp, #8]
0040af04  97fff741  bl       #0x408c08  ; => 408c08
0040af08  aa0003f5  mov      x21, x0
0040af0c  b4000913  cbz      x19, #0x40b02c
0040af10  b40008f5  cbz      x21, #0x40b02c
0040af14  b94032a3  ldr      w3, [x21, #0x30]
0040af18  b9400aa4  ldr      w4, [x21, #8]
0040af1c  b0000940  adrp     x0, #0x533000
0040af20  b0000941  adrp     x1, #0x533000
0040af24  91171000  add      x0, x0, #0x5c4  ; -> 5335c4 "%s,line=%d: crc_mbn_offset = %d,crc0_length=%d
"
0040af28  9117d021  add      x1, x1, #0x5f4  ; -> 5335f4 "crc_mbn_check_32k"
0040af2c  528023c2  mov      w2, #0x11e
0040af30  97ffec17  bl       #0x405f8c  ; => 405f8c
0040af34  b94032a8  ldr      w8, [x21, #0x30]
0040af38  aa1303e0  mov      x0, x19
0040af3c  2a1403e2  mov      w2, w20
0040af40  8b0802a8  add      x8, x21, x8
0040af44  9110d101  add      x1, x8, #0x434
0040af48  97ffec91  bl       #0x40618c  ; => 40618c
0040af4c  12001c08  and      w8, w0, #0xff
0040af50  34000628  cbz      w8, #0x40b014
0040af54  32003be8  mov      w8, #0x7fff
0040af58  321f3be9  mov      w9, #0xfffe
0040af5c  0b080288  add      w8, w20, w8
0040af60  b94032aa  ldr      w10, [x21, #0x30]
0040af64  0b090289  add      w9, w20, w9
0040af68  7100011f  cmp      w8, #0
0040af6c  1a88b128  csel     w8, w9, w8, lt
0040af70  130f7d08  asr      w8, w8, #0xf
0040af74  0b080548  add      w8, w10, w8, lsl #1
0040af78  910123e0  add      x0, sp, #0x48
0040af7c  b90032a8  str      w8, [x21, #0x30]
0040af80  97ffdc09  bl       #0x401fa4  ; => 401fa4
0040af84  340000e0  cbz      w0, #0x40afa0
0040af88  d0000940  adrp     x0, #0x534000
0040af8c  d0000941  adrp     x1, #0x534000
0040af90  912f8400  add      x0, x0, #0xbe1  ; -> 534be1 "%s,line=%d: get vendor info failed.
"
0040af94  912f1c21  add      x1, x1, #0xbc7  ; -> 534bc7 "curver_check_pkg_validate"
0040af98  5280f0e2  mov      w2, #0x787
0040af9c  97ffebfc  bl       #0x405f8c  ; => 405f8c
0040afa0  d0000940  adrp     x0, #0x534000
0040afa4  d0000941  adrp     x1, #0x534000
0040afa8  2a1403f4  mov      w20, w20
0040afac  91301800  add      x0, x0, #0xc06  ; -> 534c06 "%s,line=%d: dataptr is:%s.
"
0040afb0  912f1c21  add      x1, x1, #0xbc7  ; -> 534bc7 "curver_check_pkg_validate"
0040afb4  5280f162  mov      w2, #0x78b
0040afb8  aa1303e3  mov      x3, x19
0040afbc  38346a7f  strb     wzr, [x19, x20]
0040afc0  97ffebf3  bl       #0x405f8c  ; => 405f8c
0040afc4  d0000943  adrp     x3, #0x534000
0040afc8  2a1f03e1  mov      w1, wzr
0040afcc  91308863  add      x3, x3, #0xc22  ; -> 534c22 "DATA_%s"
0040afd0  910023e0  add      x0, sp, #8
0040afd4  321a03e2  mov      w2, #0x40
0040afd8  910123e4  add      x4, sp, #0x48
0040afdc  9403c88c  bl       #0x4fd20c  ; => 4fd20c
0040afe0  910023e1  add      x1, sp, #8
0040afe4  aa1303e0  mov      x0, x19
0040afe8  aa1403e2  mov      x2, x20
0040afec  94036c75  bl       #0x4e61c0  ; => 4e61c0
0040aff0  2a0003e8  mov      w8, w0
0040aff4  2a1f03e0  mov      w0, wzr
0040aff8  34000288  cbz      w8, #0x40b048
0040affc  d0000940  adrp     x0, #0x534000
0040b000  9130a800  add      x0, x0, #0xc2a  ; -> 534c2a "tmp_str is:%s.
"
0040b004  910023e1  add      x1, sp, #8
0040b008  940392b8  bl       #0x4efae8  ; => 4efae8
0040b00c  2a1f03e0  mov      w0, wzr
0040b010  1400000e  b        #0x40b048  ; => 40b048
0040b014  90000940  adrp     x0, #0x533000
0040b018  90000941  adrp     x1, #0x533000
0040b01c  91181800  add      x0, x0, #0x606  ; -> 533606 "%s,line=%d: 32k CRC Check Fail
"
0040b020  9117d021  add      x1, x1, #0x5f4  ; -> 5335f4 "crc_mbn_check_32k"
0040b024  52802482  mov      w2, #0x124
0040b028  97ffebd9  bl       #0x405f8c  ; => 405f8c
0040b02c  b0000940  adrp     x0, #0x534000
0040b030  b0000941  adrp     x1, #0x534000
0040b034  91026800  add      x0, x0, #0x9a  ; -> 53409a "%s,line=%d: crc_mbn_check_32k() Fail
"
0040b038  912f1c21  add      x1, x1, #0xbc7  ; -> 534bc7 "curver_check_pkg_validate"
0040b03c  5280efa2  mov      w2, #0x77d
0040b040  97ffebd3  bl       #0x405f8c  ; => 405f8c
0040b044  321e03e0  mov      w0, #4
0040b048  f85d83a8  ldur     x8, [x29, #-0x28]
0040b04c  cb0802c8  sub      x8, x22, x8
0040b050  b50000c8  cbnz     x8, #0x40b068
0040b054  d10083bf  sub      sp, x29, #0x20
0040b058  a9427bfd  ldp      x29, x30, [sp, #0x20]
0040b05c  a9414ff4  ldp      x20, x19, [sp, #0x10]
0040b060  a8c357f6  ldp      x22, x21, [sp], #0x30
0040b064  d65f03c0  ret      
0040b068  9403b371  bl       #0x4f7e2c  ; => 4f7e2c
0040b06c  a9bd57f6  stp      x22, x21, [sp, #-0x30]!
0040b070  a9014ff4  stp      x20, x19, [sp, #0x10]
0040b074  a9027bfd  stp      x29, x30, [sp, #0x20]
0040b078  910083fd  add      x29, sp, #0x20
0040b07c  2a0203f3  mov      w19, w2
0040b080  aa0103f4  mov      x20, x1
0040b084  97fff6e1  bl       #0x408c08  ; => 408c08
0040b088  aa0003f5  mov      x21, x0
0040b08c  b50000f5  cbnz     x21, #0x40b0a8
0040b090  b0000940  adrp     x0, #0x534000
0040b094  b0000941  adrp     x1, #0x534000
0040b098  9130e800  add      x0, x0, #0xc3a  ; -> 534c3a "%s,line=%d: cur_ptr_receiving_buf_property is NULL, because get_receiving_property_buf ret"
0040b09c  91327c21  add      x1, x1, #0xc9f  ; -> 534c9f "curver_write_func"
0040b0a0  5280f562  mov      w2, #0x7ab
0040b0a4  97ffebba  bl       #0x405f8c  ; => 405f8c
0040b0a8  52a12208  mov      w8, #0x9100000
0040b0ac  72819708  movk     w8, #0xcb8
0040b0b0  b8686aa3  ldr      w3, [x21, x8]
0040b0b4  7110027f  cmp      w19, #0x400
0040b0b8  54000228  b.hi     #0x40b0fc  ; => 40b0fc
0040b0bc  7100047f  cmp      w3, #1
0040b0c0  540001e1  b.ne     #0x40b0fc  ; => 40b0fc
0040b0c4  52a12208  mov      w8, #0x9100000
0040b0c8  72811508  movk     w8, #0x8a8
0040b0cc  2a1303e2  mov      w2, w19
0040b0d0  8b0802a0  add      x0, x21, x8
0040b0d4  aa1403e1  mov      x1, x20
0040b0d8  94036c7c  bl       #0x4e62c8  ; => 4e62c8
0040b0dc  b0000940  adrp     x0, #0x534000
0040b0e0  b0000941  adrp     x1, #0x534000
0040b0e4  9133f800  add      x0, x0, #0xcfe  ; -> 534cfe "%s,line=%d: this image ok
"
0040b0e8  91327c21  add      x1, x1, #0xc9f  ; -> 534c9f "curver_write_func"
0040b0ec  5280f6e2  mov      w2, #0x7b7
0040b0f0  97ffeba7  bl       #0x405f8c  ; => 405f8c
0040b0f4  2a1f03e0  mov      w0, wzr
0040b0f8  14000009  b        #0x40b11c  ; => 40b11c
0040b0fc  b0000940  adrp     x0, #0x534000
0040b100  b0000941  adrp     x1, #0x534000
0040b104  9132c400  add      x0, x0, #0xcb1  ; -> 534cb1 "%s,line=%d: cur_ptr_receiving_buf_property->curr_platform:%d,dataptr_len:%d
"
0040b108  91327c21  add      x1, x1, #0xc9f  ; -> 534c9f "curver_write_func"
0040b10c  5280f662  mov      w2, #0x7b3
0040b110  2a1303e4  mov      w4, w19
0040b114  97ffeb9e  bl       #0x405f8c  ; => 405f8c
0040b118  320007e0  mov      w0, #3
0040b11c  a9427bfd  ldp      x29, x30, [sp, #0x20]
0040b120  a9414ff4  ldp      x20, x19, [sp, #0x10]
0040b124  a8c357f6  ldp      x22, x21, [sp], #0x30
0040b128  d65f03c0  ret      
0040b12c  a9be4ff4  stp      x20, x19, [sp, #-0x20]!
0040b130  a9017bfd  stp      x29, x30, [sp, #0x10]
0040b134  910043fd  add      x29, sp, #0x10
0040b138  97fff6b4  bl       #0x408c08  ; => 408c08
0040b13c  b4000420  cbz      x0, #0x40b1c0
0040b140  52a12208  mov      w8, #0x9100000
0040b144  72819708  movk     w8, #0xcb8
0040b148  b8686808  ldr      w8, [x0, x8]
0040b14c  7100051f  cmp      w8, #1
0040b150  54000281  b.ne     #0x40b1a0  ; => 40b1a0
0040b154  52a12208  mov      w8, #0x9100000
0040b158  72811508  movk     w8, #0x8a8
0040b15c  8b080013  add      x19, x0, x8
0040b160  92800001  mov      x1, #-1
0040b164  aa1303e0  mov      x0, x19
0040b168  9403c744  bl       #0x4fce78  ; => 4fce78
0040b16c  aa0003e8  mov      x8, x0
0040b170  b4000188  cbz      x8, #0x40b1a0
0040b174  aa1303e0  mov      x0, x19
0040b178  2a0803e1  mov      w1, w8
0040b17c  97fff07e  bl       #0x407374  ; => 407374
0040b180  12001c08  and      w8, w0, #0xff
0040b184  340002a8  cbz      w8, #0x40b1d8
0040b188  b0000940  adrp     x0, #0x534000
0040b18c  b0000941  adrp     x1, #0x534000
0040b190  91353800  add      x0, x0, #0xd4e  ; -> 534d4e "%s,line=%d: write version ok
"
0040b194  9134ec21  add      x1, x1, #0xd3b  ; -> 534d3b "version_write_func"
0040b198  5280fbe2  mov      w2, #0x7df
0040b19c  14000006  b        #0x40b1b4  ; => 40b1b4
0040b1a0  b0000940  adrp     x0, #0x534000
0040b1a4  b0000941  adrp     x1, #0x534000
0040b1a8  91353800  add      x0, x0, #0xd4e  ; -> 534d4e "%s,line=%d: write version ok
"
0040b1ac  9134ec21  add      x1, x1, #0xd3b  ; -> 534d3b "version_write_func"
0040b1b0  5280faa2  mov      w2, #0x7d5
0040b1b4  97ffeb76  bl       #0x405f8c  ; => 405f8c
0040b1b8  2a1f03e0  mov      w0, wzr
0040b1bc  1400000e  b        #0x40b1f4  ; => 40b1f4
0040b1c0  b0000940  adrp     x0, #0x534000
0040b1c4  b0000941  adrp     x1, #0x534000
0040b1c8  91346400  add      x0, x0, #0xd19  ; -> 534d19 "%s,line=%d:  version write error!"
0040b1cc  9134ec21  add      x1, x1, #0xd3b  ; -> 534d3b "version_write_func"
0040b1d0  5280f9c2  mov      w2, #0x7ce
0040b1d4  14000006  b        #0x40b1ec  ; => 40b1ec
0040b1d8  b0000940  adrp     x0, #0x534000
0040b1dc  b0000941  adrp     x1, #0x534000
0040b1e0  911fe000  add      x0, x0, #0x7f8  ; -> 5347f8 "%s,line=%d: error:amss version write error!"
0040b1e4  9134ec21  add      x1, x1, #0xd3b  ; -> 534d3b "version_write_func"
0040b1e8  5280fb82  mov      w2, #0x7dc
0040b1ec  97ffeb68  bl       #0x405f8c  ; => 405f8c
0040b1f0  320007e0  mov      w0, #3
0040b1f4  a9417bfd  ldp      x29, x30, [sp, #0x10]
0040b1f8  a8c24ff4  ldp      x20, x19, [sp], #0x20
0040b1fc  d65f03c0  ret      
