0f2f00  a9ba7bfd  stp      x29, x30, [sp, #-0x60]!
0f2f04  528003e0  mov      w0, #0x1f
0f2f08  910003fd  mov      x29, sp
0f2f0c  a90153f3  stp      x19, x20, [sp, #0x10]
0f2f10  a9025bf5  stp      x21, x22, [sp, #0x20]
0f2f14  390163a0  strb     w0, [x29, #0x58]
0f2f18  12800e80  mov      w0, #-0x75
0f2f1c  390167a0  strb     w0, [x29, #0x59]
0f2f20  f0000ae0  adrp     x0, #0x251000
0f2f24  a90363f7  stp      x23, x24, [sp, #0x30]
0f2f28  f90023f9  str      x25, [sp, #0x40]
0f2f2c  f944a800  ldr      x0, [x0, #0x950]
0f2f30  f9400000  ldr      x0, [x0]
0f2f34  b9400400  ldr      w0, [x0, #4]
0f2f38  51000800  sub      w0, w0, #2
0f2f3c  7100041f  cmp      w0, #1
0f2f40  54001fe8  b.hi     #0xf333c  ; => 0f333c <load_kernel_from_ram+0x43c>
0f2f44  f0000ae0  adrp     x0, #0x251000
0f2f48  f946f000  ldr      x0, [x0, #0xde0]
0f2f4c  b9400000  ldr      w0, [x0]
0f2f50  7100041f  cmp      w0, #1
0f2f54  54001300  b.eq     #0xf31b4  ; => 0f31b4 <load_kernel_from_ram+0x2b4>
0f2f58  94007578  bl       #0x110538  ; => 110538 <get_boot_time>
0f2f5c  f0000496  adrp     x22, #0x185000
0f2f60  2a0003e1  mov      w1, w0
0f2f64  910e62c0  add      x0, x22, #0x398
0f2f68  d0000515  adrp     x21, #0x194000
0f2f6c  b0000537  adrp     x23, #0x197000
0f2f70  94009f20  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f2f74  9107c2a0  add      x0, x21, #0x1f0
0f2f78  94009f1e  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f2f7c  911962e0  add      x0, x23, #0x658
0f2f80  94009f1c  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f2f84  f0000461  adrp     x1, #0x181000
0f2f88  f0000580  adrp     x0, #0x1a5000
0f2f8c  911a4021  add      x1, x1, #0x690  ; -> 181690 "rescue_init"
0f2f90  9133a000  add      x0, x0, #0xce8  ; -> 1a5ce8 "%s: This rescue mode!
"
0f2f94  91012021  add      x1, x1, #0x48  ; -> 1816d8 "load_kernel_from_ram"
0f2f98  94009f16  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f2f9c  f0000580  adrp     x0, #0x1a5000
0f2fa0  91340000  add      x0, x0, #0xd00  ; -> 1a5d00 "trustfirmware"
0f2fa4  9401432b  bl       #0x143c50  ; => 143c50 <get_operators>
0f2fa8  b40013c0  cbz      x0, #0xf3220
0f2fac  f9400000  ldr      x0, [x0]
0f2fb0  d63f0000  blr      x0
0f2fb4  35001ba0  cbnz     w0, #0xf3328
0f2fb8  f0000500  adrp     x0, #0x195000
0f2fbc  911e6000  add      x0, x0, #0x798  ; -> 195798 "teeos"
0f2fc0  94014324  bl       #0x143c50  ; => 143c50 <get_operators>
0f2fc4  b40015e0  cbz      x0, #0xf3280
0f2fc8  f9400000  ldr      x0, [x0]
0f2fcc  f0000af3  adrp     x19, #0x251000
0f2fd0  d63f0000  blr      x0
0f2fd4  f9439a61  ldr      x1, [x19, #0x730]
0f2fd8  f9000020  str      x0, [x1]
0f2fdc  b40017c0  cbz      x0, #0xf32d4
0f2fe0  94007556  bl       #0x110538  ; => 110538 <get_boot_time>
0f2fe4  2a0003e1  mov      w1, w0
0f2fe8  910e62c0  add      x0, x22, #0x398
0f2fec  94009f01  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f2ff0  9107c2a0  add      x0, x21, #0x1f0
0f2ff4  94009eff  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f2ff8  911962e0  add      x0, x23, #0x658
0f2ffc  94009efd  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f3000  f9439a73  ldr      x19, [x19, #0x730]
0f3004  d0000580  adrp     x0, #0x1a5000
0f3008  9135a000  add      x0, x0, #0xd68  ; -> 1a5d68 "teeos load addr is %x
"
0f300c  f9400261  ldr      x1, [x19]
0f3010  94009ef8  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f3014  97ffff3c  bl       #0xf2d04  ; => 0f2d04 <save_verify_boot_state>
0f3018  97fffee9  bl       #0xf2bbc  ; => 0f2bbc <load_kernel_head_from_ram>
0f301c  aa0003f3  mov      x19, x0
0f3020  b4001c40  cbz      x0, #0xf33a8
0f3024  b9400819  ldr      w25, [x0, #8]
0f3028  94007544  bl       #0x110538  ; => 110538 <get_boot_time>
0f302c  2a0003e1  mov      w1, w0
0f3030  910e62c0  add      x0, x22, #0x398
0f3034  d0000af8  adrp     x24, #0x251000
0f3038  94009eee  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f303c  9107c2a0  add      x0, x21, #0x1f0
0f3040  94009eec  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f3044  911962e0  add      x0, x23, #0x658
0f3048  94009eea  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f304c  b9400e61  ldr      w1, [x19, #0xc]
0f3050  d0000580  adrp     x0, #0x1a5000
0f3054  b9400a62  ldr      w2, [x19, #8]
0f3058  9136a000  add      x0, x0, #0xda8  ; -> 1a5da8 "
kernel @ 0x%x (0x%x bytes), read from memory @ 0x%x
"
0f305c  52810003  mov      w3, #0x800
0f3060  94009ee4  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f3064  f9444714  ldr      x20, [x24, #0x888]
0f3068  910163a1  add      x1, x29, #0x58
0f306c  52800042  mov      w2, #2
0f3070  f9400280  ldr      x0, [x20]
0f3074  91200000  add      x0, x0, #0x800  ; -> 1a65a8 "t ERR flag addr=[0x%x] value=[0x%x]
"
0f3078  940145c5  bl       #0x14478c  ; => 14478c <memcmp>
0f307c  34000860  cbz      w0, #0xf3188
0f3080  f9400281  ldr      x1, [x20]
0f3084  2a1903e2  mov      w2, w25
0f3088  b9400e60  ldr      w0, [x19, #0xc]
0f308c  91200021  add      x1, x1, #0x800  ; -> 181ed8 "og"
0f3090  9401464b  bl       #0x1449bc  ; => 1449bc <memcpy>
0f3094  b9400a74  ldr      w20, [x19, #8]
0f3098  910e62d6  add      x22, x22, #0x398  ; -> 185398 "[%d ms]"
0f309c  b9401279  ldr      w25, [x19, #0x10]
0f30a0  94007526  bl       #0x110538  ; => 110538 <get_boot_time>
0f30a4  2a0003e1  mov      w1, w0
0f30a8  aa1603e0  mov      x0, x22
0f30ac  9107c2b5  add      x21, x21, #0x1f0  ; -> 1941f0 "rescue"
0f30b0  911962f7  add      x23, x23, #0x658  ; -> 197658 ": "
0f30b4  94009ecf  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f30b8  111ffe94  add      w20, w20, #0x7ff
0f30bc  aa1503e0  mov      x0, x21
0f30c0  12155294  and      w20, w20, #0xfffff800
0f30c4  11200294  add      w20, w20, #0x800
0f30c8  94009eca  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f30cc  aa1703e0  mov      x0, x23
0f30d0  94009ec8  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f30d4  b9401661  ldr      w1, [x19, #0x14]
0f30d8  d0000580  adrp     x0, #0x1a5000
0f30dc  b9401262  ldr      w2, [x19, #0x10]
0f30e0  2a1403e3  mov      w3, w20
0f30e4  91378000  add      x0, x0, #0xde0  ; -> 1a5de0 "ramdisk @ 0x%x (0x%x bytes), read from memory @ 0x%x
"
0f30e8  94009ec2  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f30ec  f9444718  ldr      x24, [x24, #0x888]
0f30f0  b9401660  ldr      w0, [x19, #0x14]
0f30f4  2a1903e2  mov      w2, w25
0f30f8  f9400301  ldr      x1, [x24]
0f30fc  8b010281  add      x1, x20, x1
0f3100  9401462f  bl       #0x1449bc  ; => 1449bc <memcpy>
0f3104  d0000580  adrp     x0, #0x1a5000
0f3108  91386000  add      x0, x0, #0xe18  ; -> 1a5e18 "seccfg"
0f310c  940142d1  bl       #0x143c50  ; => 143c50 <get_operators>
0f3110  aa0003f3  mov      x19, x0
0f3114  b4001220  cbz      x0, #0xf3358
0f3118  f9400000  ldr      x0, [x0]
0f311c  d63f0000  blr      x0
0f3120  34000280  cbz      w0, #0xf3170
0f3124  aa1503e0  mov      x0, x21
0f3128  d0000593  adrp     x19, #0x1a5000
0f312c  91390273  add      x19, x19, #0xe40  ; -> 1a5e40 "do security prepare cfg failed
"
0f3130  9401447f  bl       #0x14432c  ; => 14432c <cprintf>
0f3134  aa1703e0  mov      x0, x23
0f3138  9401447d  bl       #0x14432c  ; => 14432c <cprintf>
0f313c  aa1303e0  mov      x0, x19
0f3140  9401447b  bl       #0x14432c  ; => 14432c <cprintf>
0f3144  940074fd  bl       #0x110538  ; => 110538 <get_boot_time>
0f3148  2a0003e1  mov      w1, w0
0f314c  aa1603e0  mov      x0, x22
0f3150  94009ea8  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f3154  aa1503e0  mov      x0, x21
0f3158  94009ea6  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f315c  aa1703e0  mov      x0, x23
0f3160  94009ea4  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f3164  aa1303e0  mov      x0, x19
0f3168  94009ea2  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f316c  52800000  mov      w0, #0
0f3170  a94153f3  ldp      x19, x20, [sp, #0x10]
0f3174  a9425bf5  ldp      x21, x22, [sp, #0x20]
0f3178  a94363f7  ldp      x23, x24, [sp, #0x30]
0f317c  f94023f9  ldr      x25, [sp, #0x40]
0f3180  a8c67bfd  ldp      x29, x30, [sp], #0x60
0f3184  d65f03c0  ret      
0f3188  f9400280  ldr      x0, [x20]
0f318c  d2800002  mov      x2, #0
0f3190  b9400e64  ldr      w4, [x19, #0xc]
0f3194  d0ffffe6  adrp     x6, #0xf1000
0f3198  2a1903e1  mov      w1, w25
0f319c  aa0203e3  mov      x3, x2
0f31a0  aa0203e5  mov      x5, x2
0f31a4  913b00c6  add      x6, x6, #0xec0  ; -> 0f1ec0
0f31a8  91200000  add      x0, x0, #0x800
0f31ac  94015aaa  bl       #0x149c54  ; => 149c54 <gunzip>
0f31b0  17ffffb9  b        #0xf3094  ; => 0f3094 <load_kernel_from_ram+0x194>
0f31b4  940074e1  bl       #0x110538  ; => 110538 <get_boot_time>
0f31b8  d0000496  adrp     x22, #0x185000
0f31bc  2a0003e1  mov      w1, w0
0f31c0  910e62c0  add      x0, x22, #0x398
0f31c4  b0000515  adrp     x21, #0x194000
0f31c8  90000537  adrp     x23, #0x197000
0f31cc  94009e89  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f31d0  9107c2a0  add      x0, x21, #0x1f0
0f31d4  94009e87  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f31d8  911962e0  add      x0, x23, #0x658
0f31dc  94009e85  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f31e0  d0000461  adrp     x1, #0x181000
0f31e4  d0000580  adrp     x0, #0x1a5000
0f31e8  911a4021  add      x1, x1, #0x690  ; -> 181690 "rescue_init"
0f31ec  91334000  add      x0, x0, #0xcd0  ; -> 1a5cd0 "%s: Update form sd
"
0f31f0  91012021  add      x1, x1, #0x48  ; -> 1816d8 "load_kernel_from_ram"
0f31f4  94009e7f  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f31f8  d0000ae1  adrp     x1, #0x251000
0f31fc  d0000ae0  adrp     x0, #0x251000
0f3200  f943e021  ldr      x1, [x1, #0x7c0]
0f3204  f9444400  ldr      x0, [x0, #0x888]
0f3208  f9400021  ldr      x1, [x1]
0f320c  f9000001  str      x1, [x0]
0f3210  d0000580  adrp     x0, #0x1a5000
0f3214  91340000  add      x0, x0, #0xd00  ; -> 1a5d00 "trustfirmware"
0f3218  9401428e  bl       #0x143c50  ; => 143c50 <get_operators>
0f321c  b5ffec80  cbnz     x0, #0xf2fac
0f3220  9107c2b8  add      x24, x21, #0x1f0
0f3224  911962f4  add      x20, x23, #0x658
0f3228  aa1803e0  mov      x0, x24
0f322c  d0000593  adrp     x19, #0x1a5000
0f3230  91344273  add      x19, x19, #0xd10  ; -> 1a5d10 "can not get loadbl31_ops
"
0f3234  9401443e  bl       #0x14432c  ; => 14432c <cprintf>
0f3238  aa1403e0  mov      x0, x20
0f323c  9401443c  bl       #0x14432c  ; => 14432c <cprintf>
0f3240  aa1303e0  mov      x0, x19
0f3244  9401443a  bl       #0x14432c  ; => 14432c <cprintf>
0f3248  940074bc  bl       #0x110538  ; => 110538 <get_boot_time>
0f324c  2a0003e1  mov      w1, w0
0f3250  910e62c0  add      x0, x22, #0x398
0f3254  94009e67  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f3258  aa1803e0  mov      x0, x24
0f325c  94009e65  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f3260  aa1403e0  mov      x0, x20
0f3264  94009e63  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f3268  aa1303e0  mov      x0, x19
0f326c  94009e61  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f3270  d0000500  adrp     x0, #0x195000
0f3274  911e6000  add      x0, x0, #0x798  ; -> 195798 "teeos"
0f3278  94014276  bl       #0x143c50  ; => 143c50 <get_operators>
0f327c  b5ffea60  cbnz     x0, #0xf2fc8
0f3280  9107c2b8  add      x24, x21, #0x1f0
0f3284  911962f4  add      x20, x23, #0x658
0f3288  aa1803e0  mov      x0, x24
0f328c  d0000593  adrp     x19, #0x1a5000
0f3290  9134c273  add      x19, x19, #0xd30  ; -> 1a5d30 "can not get loadteeos_ops
"
0f3294  94014426  bl       #0x14432c  ; => 14432c <cprintf>
0f3298  aa1403e0  mov      x0, x20
0f329c  94014424  bl       #0x14432c  ; => 14432c <cprintf>
0f32a0  aa1303e0  mov      x0, x19
0f32a4  94014422  bl       #0x14432c  ; => 14432c <cprintf>
0f32a8  940074a4  bl       #0x110538  ; => 110538 <get_boot_time>
0f32ac  2a0003e1  mov      w1, w0
0f32b0  910e62c0  add      x0, x22, #0x398
0f32b4  94009e4f  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f32b8  aa1803e0  mov      x0, x24
0f32bc  94009e4d  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f32c0  aa1403e0  mov      x0, x20
0f32c4  94009e4b  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f32c8  aa1303e0  mov      x0, x19
0f32cc  94009e49  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f32d0  17ffff51  b        #0xf3014  ; => 0f3014 <load_kernel_from_ram+0x114>
0f32d4  9107c2b9  add      x25, x21, #0x1f0
0f32d8  911962f8  add      x24, x23, #0x658
0f32dc  aa1903e0  mov      x0, x25
0f32e0  d0000594  adrp     x20, #0x1a5000
0f32e4  91354294  add      x20, x20, #0xd50  ; -> 1a5d50 "load teeosimage failed
"
0f32e8  94014411  bl       #0x14432c  ; => 14432c <cprintf>
0f32ec  aa1803e0  mov      x0, x24
0f32f0  9401440f  bl       #0x14432c  ; => 14432c <cprintf>
0f32f4  aa1403e0  mov      x0, x20
0f32f8  9401440d  bl       #0x14432c  ; => 14432c <cprintf>
0f32fc  9400748f  bl       #0x110538  ; => 110538 <get_boot_time>
0f3300  2a0003e1  mov      w1, w0
0f3304  910e62c0  add      x0, x22, #0x398
0f3308  94009e3a  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f330c  aa1903e0  mov      x0, x25
0f3310  94009e38  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f3314  aa1803e0  mov      x0, x24
0f3318  94009e36  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f331c  aa1403e0  mov      x0, x20
0f3320  94009e34  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f3324  17ffff2f  b        #0xf2fe0  ; => 0f2fe0 <load_kernel_from_ram+0xe0>
0f3328  528001a0  mov      w0, #0xd
0f332c  528001e1  mov      w1, #0xf
0f3330  52800042  mov      w2, #2
0f3334  94003407  bl       #0x100350  ; => 100350 <hw_error_print>
0f3338  17ffff20  b        #0xf2fb8  ; => 0f2fb8 <load_kernel_from_ram+0xb8>
0f333c  12800000  mov      w0, #-1
0f3340  f94023f9  ldr      x25, [sp, #0x40]
0f3344  a94153f3  ldp      x19, x20, [sp, #0x10]
0f3348  a9425bf5  ldp      x21, x22, [sp, #0x20]
0f334c  a94363f7  ldp      x23, x24, [sp, #0x30]
0f3350  a8c67bfd  ldp      x29, x30, [sp], #0x60
0f3354  d65f03c0  ret      
0f3358  aa1503e0  mov      x0, x21
0f335c  d0000594  adrp     x20, #0x1a5000
0f3360  91388294  add      x20, x20, #0xe20  ; -> 1a5e20 "can not get sec_cfg_ops!
"
0f3364  940143f2  bl       #0x14432c  ; => 14432c <cprintf>
0f3368  aa1703e0  mov      x0, x23
0f336c  940143f0  bl       #0x14432c  ; => 14432c <cprintf>
0f3370  aa1403e0  mov      x0, x20
0f3374  940143ee  bl       #0x14432c  ; => 14432c <cprintf>
0f3378  94007470  bl       #0x110538  ; => 110538 <get_boot_time>
0f337c  2a0003e1  mov      w1, w0
0f3380  aa1603e0  mov      x0, x22
0f3384  94009e1b  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f3388  aa1503e0  mov      x0, x21
0f338c  94009e19  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f3390  aa1703e0  mov      x0, x23
0f3394  94009e17  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f3398  aa1403e0  mov      x0, x20
0f339c  94009e15  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f33a0  2a1303e0  mov      w0, w19
0f33a4  17ffff73  b        #0xf3170  ; => 0f3170 <load_kernel_from_ram+0x270>
0f33a8  9107c2b5  add      x21, x21, #0x1f0
0f33ac  911962f7  add      x23, x23, #0x658
0f33b0  aa1503e0  mov      x0, x21
0f33b4  d0000593  adrp     x19, #0x1a5000
0f33b8  91360273  add      x19, x19, #0xd80  ; -> 1a5d80 "get kernel head from ram  fail!
"
0f33bc  940143dc  bl       #0x14432c  ; => 14432c <cprintf>
0f33c0  aa1703e0  mov      x0, x23
0f33c4  940143da  bl       #0x14432c  ; => 14432c <cprintf>
0f33c8  aa1303e0  mov      x0, x19
0f33cc  940143d8  bl       #0x14432c  ; => 14432c <cprintf>
0f33d0  9400745a  bl       #0x110538  ; => 110538 <get_boot_time>
0f33d4  2a0003e1  mov      w1, w0
0f33d8  910e62c0  add      x0, x22, #0x398
0f33dc  94009e05  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f33e0  aa1503e0  mov      x0, x21
0f33e4  94009e03  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f33e8  aa1703e0  mov      x0, x23
0f33ec  94009e01  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f33f0  aa1303e0  mov      x0, x19
0f33f4  94009dff  bl       #0x11abf0  ; => 11abf0 <log_buffer>
0f33f8  12800000  mov      w0, #-1
0f33fc  17ffff5d  b        #0xf3170  ; => 0f3170 <load_kernel_from_ram+0x270>
