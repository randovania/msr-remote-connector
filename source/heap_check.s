.text
.align 4

/* Replaces `bl 0x00108f54` (allocate master heap). Vanilla ignores its result. */
MasterHeapAllocCheckAsm:
    push {r4, lr}
    bl   0x00108f54             /* r0 = result */
    cmp  r0, #0
    blt  .Lfail
    pop  {r4, pc}
.Lfail:
    bl   0x002fd1d4             /* SDK fatal result handler */
.Lhang:
    b    .Lhang                 /* in case the handler returns */
