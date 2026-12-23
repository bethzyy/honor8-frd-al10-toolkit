06d6bc  a9ba7bfd  stp      x29, x30, [sp, #-0x60]!
06d6c0  910003fd  mov      x29, sp
06d6c4  a90153f3  stp      x19, x20, [sp, #0x10]
06d6c8  aa0003f3  mov      x19, x0
06d6cc  b9400400  ldr      w0, [x0, #4]
06d6d0  a9025bf5  stp      x21, x22, [sp, #0x20]
06d6d4  a90363f7  stp      x23, x24, [sp, #0x30]
06d6d8  a9046bf9  stp      x25, x26, [sp, #0x40]
06d6dc  a90573fb  stp      x27, x28, [sp, #0x50]
06d6e0  7100081f  cmp      w0, #2
06d6e4  540011e0  b.eq     #0x6d920  ; => 06d920 <recovery_init+0x264>
06d6e8  71000c1f  cmp      w0, #3
06d6ec  54000300  b.eq     #0x6d74c  ; => 06d74c <recovery_init+0x90>
06d6f0  94028b92  bl       #0x110538  ; => 110538 <get_boot_time>
06d6f4  2a0003e1  mov      w1, w0
06d6f8  900008c0  adrp     x0, #0x185000
06d6fc  910e6000  add      x0, x0, #0x398  ; -> 185398 "[%d ms]"
06d700  9402b53c  bl       #0x11abf0  ; => 11abf0 <log_buffer>
06d704  f0000920  adrp     x0, #0x194000
06d708  9105c000  add      x0, x0, #0x170  ; -> 194170 "recovery"
06d70c  9402b539  bl       #0x11abf0  ; => 11abf0 <log_buffer>
06d710  d0000940  adrp     x0, #0x197000
06d714  91196000  add      x0, x0, #0x658  ; -> 197658 ": "
06d718  9402b536  bl       #0x11abf0  ; => 11abf0 <log_buffer>
06d71c  b9400661  ldr      w1, [x19, #4]
06d720  f0000920  adrp     x0, #0x194000
06d724  9106a000  add      x0, x0, #0x1a8  ; -> 1941a8 "bootmode is %d!
"
06d728  9402b532  bl       #0x11abf0  ; => 11abf0 <log_buffer>
06d72c  52800000  mov      w0, #0
06d730  a94153f3  ldp      x19, x20, [sp, #0x10]
06d734  a9425bf5  ldp      x21, x22, [sp, #0x20]
06d738  a94363f7  ldp      x23, x24, [sp, #0x30]
06d73c  a9446bf9  ldp      x25, x26, [sp, #0x40]
06d740  a94573fb  ldp      x27, x28, [sp, #0x50]
06d744  a8c67bfd  ldp      x29, x30, [sp], #0x60
06d748  d65f03c0  ret      
06d74c  94028b7b  bl       #0x110538  ; => 110538 <get_boot_time>
06d750  900008d6  adrp     x22, #0x185000
06d754  2a0003e1  mov      w1, w0
06d758  910e62c0  add      x0, x22, #0x398
06d75c  f0000935  adrp     x21, #0x194000
06d760  d0000954  adrp     x20, #0x197000
06d764  9402b523  bl       #0x11abf0  ; => 11abf0 <log_buffer>
06d768  9105c2a0  add      x0, x21, #0x170
06d76c  9402b521  bl       #0x11abf0  ; => 11abf0 <log_buffer>
06d770  91196280  add      x0, x20, #0x658
06d774  9402b51f  bl       #0x11abf0  ; => 11abf0 <log_buffer>
06d778  f0000920  adrp     x0, #0x194000
06d77c  b9400661  ldr      w1, [x19, #4]
06d780  91064000  add      x0, x0, #0x190  ; -> 194190 "bootmode is: %d!
"
06d784  9402b51b  bl       #0x11abf0  ; => 11abf0 <log_buffer>
06d788  b0000920  adrp     x0, #0x192000
06d78c  91082000  add      x0, x0, #0x208  ; -> 192208 "kernel"
06d790  94035930  bl       #0x143c50  ; => 143c50 <get_operators>
06d794  aa0003f3  mov      x19, x0
06d798  b4001200  cbz      x0, #0x6d9d8
06d79c  b0000f21  adrp     x1, #0x252000
06d7a0  f9405021  ldr      x1, [x1, #0xa0]
06d7a4  b9400020  ldr      w0, [x1]
06d7a8  35000260  cbnz     w0, #0x6d7f4
06d7ac  f9400260  ldr      x0, [x19]
06d7b0  d63f0000  blr      x0
06d7b4  350007c0  cbnz     w0, #0x6d8ac
06d7b8  f9400660  ldr      x0, [x19, #8]
06d7bc  d63f0000  blr      x0
06d7c0  34fffb80  cbz      w0, #0x6d730
06d7c4  528001a0  mov      w0, #0xd
06d7c8  52800042  mov      w2, #2
06d7cc  2a0003e1  mov      w1, w0
06d7d0  94024ae0  bl       #0x100350  ; => 100350 <hw_error_print>
06d7d4  52800000  mov      w0, #0
06d7d8  a94153f3  ldp      x19, x20, [sp, #0x10]
06d7dc  a9425bf5  ldp      x21, x22, [sp, #0x20]
06d7e0  a94363f7  ldp      x23, x24, [sp, #0x30]
06d7e4  a9446bf9  ldp      x25, x26, [sp, #0x40]
06d7e8  a94573fb  ldp      x27, x28, [sp, #0x50]
06d7ec  a8c67bfd  ldp      x29, x30, [sp], #0x60
06d7f0  d65f03c0  ret      
06d7f4  9105c2ba  add      x26, x21, #0x170
06d7f8  91196299  add      x25, x20, #0x658
06d7fc  aa1a03e0  mov      x0, x26
06d800  f0000938  adrp     x24, #0x194000
06d804  d0000737  adrp     x23, #0x153000
06d808  91070318  add      x24, x24, #0x1c0  ; -> 1941c0 "%s this is rescue mode, load kernel from ram.!
"
06d80c  94035ac8  bl       #0x14432c  ; => 14432c <cprintf>
06d810  9126e2f7  add      x23, x23, #0x9b8  ; -> 1539b8 "recovery_init"
06d814  aa1903e0  mov      x0, x25
06d818  910e62dc  add      x28, x22, #0x398
06d81c  90000f3b  adrp     x27, #0x251000
06d820  94035ac3  bl       #0x14432c  ; => 14432c <cprintf>
06d824  aa1803e0  mov      x0, x24
06d828  aa1703e1  mov      x1, x23
06d82c  94035ac0  bl       #0x14432c  ; => 14432c <cprintf>
06d830  94028b42  bl       #0x110538  ; => 110538 <get_boot_time>
06d834  2a0003e1  mov      w1, w0
06d838  aa1c03e0  mov      x0, x28
06d83c  9402b4ed  bl       #0x11abf0  ; => 11abf0 <log_buffer>
06d840  aa1a03e0  mov      x0, x26
06d844  9402b4eb  bl       #0x11abf0  ; => 11abf0 <log_buffer>
06d848  aa1903e0  mov      x0, x25
06d84c  9402b4e9  bl       #0x11abf0  ; => 11abf0 <log_buffer>
06d850  aa1803e0  mov      x0, x24
06d854  aa1703e1  mov      x1, x23
06d858  9402b4e6  bl       #0x11abf0  ; => 11abf0 <log_buffer>
06d85c  f9447778  ldr      x24, [x27, #0x8e8]
06d860  f9400300  ldr      x0, [x24]
06d864  b40007c0  cbz      x0, #0x6d95c
06d868  97fffa88  bl       #0x6c288  ; => 06c288 <get_erecovery_damage_flag>
06d86c  7100041f  cmp      w0, #1
06d870  540002e0  b.eq     #0x6d8cc  ; => 06d8cc <recovery_init+0x210>
06d874  94028b31  bl       #0x110538  ; => 110538 <get_boot_time>
06d878  2a0003e1  mov      w1, w0
06d87c  910e62c0  add      x0, x22, #0x398
06d880  9402b4dc  bl       #0x11abf0  ; => 11abf0 <log_buffer>
06d884  9105c2a0  add      x0, x21, #0x170
06d888  9402b4da  bl       #0x11abf0  ; => 11abf0 <log_buffer>
06d88c  91196280  add      x0, x20, #0x658
06d890  9402b4d8  bl       #0x11abf0  ; => 11abf0 <log_buffer>
06d894  f0000920  adrp     x0, #0x194000
06d898  91086000  add      x0, x0, #0x218  ; -> 194218 "recovery_init load_kernel
"
06d89c  9402b4d5  bl       #0x11abf0  ; => 11abf0 <log_buffer>
06d8a0  f9400260  ldr      x0, [x19]
06d8a4  d63f0000  blr      x0
06d8a8  34fff880  cbz      w0, #0x6d7b8
06d8ac  528001a0  mov      w0, #0xd
06d8b0  52800161  mov      w1, #0xb
06d8b4  52800042  mov      w2, #2
06d8b8  94024aa6  bl       #0x100350  ; => 100350 <hw_error_print>
06d8bc  f9400660  ldr      x0, [x19, #8]
06d8c0  d63f0000  blr      x0
06d8c4  34fff360  cbz      w0, #0x6d730
06d8c8  17ffffbf  b        #0x6d7c4  ; => 06d7c4 <recovery_init+0x108>
06d8cc  94028b1b  bl       #0x110538  ; => 110538 <get_boot_time>
06d8d0  2a0003e1  mov      w1, w0
06d8d4  910e62c0  add      x0, x22, #0x398
06d8d8  9402b4c6  bl       #0x11abf0  ; => 11abf0 <log_buffer>
06d8dc  9105c2a0  add      x0, x21, #0x170
06d8e0  9402b4c4  bl       #0x11abf0  ; => 11abf0 <log_buffer>
06d8e4  91196280  add      x0, x20, #0x658
06d8e8  9402b4c2  bl       #0x11abf0  ; => 11abf0 <log_buffer>
06d8ec  f0000920  adrp     x0, #0x194000
06d8f0  9108e000  add      x0, x0, #0x238  ; -> 194238 "recovery_init load_kernel_from_ram
"
06d8f4  9402b4bf  bl       #0x11abf0  ; => 11abf0 <log_buffer>
06d8f8  f944777b  ldr      x27, [x27, #0x8e8]
06d8fc  f9400360  ldr      x0, [x27]
06d900  f9401000  ldr      x0, [x0, #0x20]
06d904  d63f0000  blr      x0
06d908  34fff580  cbz      w0, #0x6d7b8
06d90c  528001a0  mov      w0, #0xd
06d910  52800161  mov      w1, #0xb
06d914  52800082  mov      w2, #4
06d918  94024a8e  bl       #0x100350  ; => 100350 <hw_error_print>
06d91c  17ffffa7  b        #0x6d7b8  ; => 06d7b8 <recovery_init+0xfc>
06d920  94028b06  bl       #0x110538  ; => 110538 <get_boot_time>
06d924  900008d6  adrp     x22, #0x185000
06d928  2a0003e1  mov      w1, w0
06d92c  910e62c0  add      x0, x22, #0x398
06d930  f0000935  adrp     x21, #0x194000
06d934  d0000954  adrp     x20, #0x197000
06d938  9402b4ae  bl       #0x11abf0  ; => 11abf0 <log_buffer>
06d93c  9105c2a0  add      x0, x21, #0x170
06d940  9402b4ac  bl       #0x11abf0  ; => 11abf0 <log_buffer>
06d944  91196280  add      x0, x20, #0x658
06d948  9402b4aa  bl       #0x11abf0  ; => 11abf0 <log_buffer>
06d94c  f0000920  adrp     x0, #0x194000
06d950  91060000  add      x0, x0, #0x180  ; -> 194180 "recovery mode!
"
06d954  9402b4a7  bl       #0x11abf0  ; => 11abf0 <log_buffer>
06d958  17ffff8c  b        #0x6d788  ; => 06d788 <recovery_init+0xcc>
06d95c  f0000920  adrp     x0, #0x194000
06d960  9107c000  add      x0, x0, #0x1f0  ; -> 1941f0 "rescue"
06d964  940358bb  bl       #0x143c50  ; => 143c50 <get_operators>
06d968  f9000300  str      x0, [x24]
06d96c  b5fff7e0  cbnz     x0, #0x6d868
06d970  aa1a03e0  mov      x0, x26
06d974  f0000933  adrp     x19, #0x194000
06d978  9107e273  add      x19, x19, #0x1f8  ; -> 1941f8 "%s: get rescue operator FAIL!
"
06d97c  94035a6c  bl       #0x14432c  ; => 14432c <cprintf>
06d980  aa1903e0  mov      x0, x25
06d984  94035a6a  bl       #0x14432c  ; => 14432c <cprintf>
06d988  aa1703e1  mov      x1, x23
06d98c  aa1303e0  mov      x0, x19
06d990  94035a67  bl       #0x14432c  ; => 14432c <cprintf>
06d994  94028ae9  bl       #0x110538  ; => 110538 <get_boot_time>
06d998  2a0003e1  mov      w1, w0
06d99c  aa1c03e0  mov      x0, x28
06d9a0  9402b494  bl       #0x11abf0  ; => 11abf0 <log_buffer>
06d9a4  aa1a03e0  mov      x0, x26
06d9a8  9402b492  bl       #0x11abf0  ; => 11abf0 <log_buffer>
06d9ac  aa1903e0  mov      x0, x25
06d9b0  9402b490  bl       #0x11abf0  ; => 11abf0 <log_buffer>
06d9b4  aa1303e0  mov      x0, x19
06d9b8  aa1703e1  mov      x1, x23
06d9bc  9402b48d  bl       #0x11abf0  ; => 11abf0 <log_buffer>
06d9c0  528001a0  mov      w0, #0xd
06d9c4  52800161  mov      w1, #0xb
06d9c8  52800062  mov      w2, #3
06d9cc  94024a61  bl       #0x100350  ; => 100350 <hw_error_print>
06d9d0  12800000  mov      w0, #-1
06d9d4  17ffff57  b        #0x6d730  ; => 06d730 <recovery_init+0x74>
06d9d8  9105c2b5  add      x21, x21, #0x170  ; -> 194170 "recovery"
06d9dc  91196294  add      x20, x20, #0x658  ; -> 197658 ": "
06d9e0  aa1503e0  mov      x0, x21
06d9e4  b0000937  adrp     x23, #0x192000
06d9e8  d0000733  adrp     x19, #0x153000
06d9ec  910842f7  add      x23, x23, #0x210  ; -> 192210 "%s can not get loadkernel_ops!
"
06d9f0  94035a4f  bl       #0x14432c  ; => 14432c <cprintf>
06d9f4  9126e273  add      x19, x19, #0x9b8  ; -> 1539b8 "recovery_init"
06d9f8  aa1403e0  mov      x0, x20
06d9fc  94035a4c  bl       #0x14432c  ; => 14432c <cprintf>
06da00  aa1303e1  mov      x1, x19
06da04  aa1703e0  mov      x0, x23
06da08  94035a49  bl       #0x14432c  ; => 14432c <cprintf>
06da0c  94028acb  bl       #0x110538  ; => 110538 <get_boot_time>
06da10  2a0003e1  mov      w1, w0
06da14  910e62c0  add      x0, x22, #0x398
06da18  9402b476  bl       #0x11abf0  ; => 11abf0 <log_buffer>
06da1c  aa1503e0  mov      x0, x21
06da20  9402b474  bl       #0x11abf0  ; => 11abf0 <log_buffer>
06da24  aa1403e0  mov      x0, x20
06da28  9402b472  bl       #0x11abf0  ; => 11abf0 <log_buffer>
06da2c  aa1703e0  mov      x0, x23
06da30  aa1303e1  mov      x1, x19
06da34  9402b46f  bl       #0x11abf0  ; => 11abf0 <log_buffer>
06da38  12800000  mov      w0, #-1
06da3c  17ffff3d  b        #0x6d730  ; => 06d730 <recovery_init+0x74>
