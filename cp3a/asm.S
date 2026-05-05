.file   "cp.cc"
# GNU C++20 (GCC) version 15.2.0 (x86_64-unknown-linux-gnu)
#       compiled by GNU C version 15.2.0, GMP version 6.3.0, MPFR version 4.2.2, MPC version 1.3.1, isl version isl-0.20-GMP

# GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
# options passed: -march=znver4 -mmmx -mpopcnt -msse -msse2 -msse3 -mssse3 -msse4.1 -msse4.2 -mavx -mavx2 -msse4a -mno-fma4 -mno-xop -mfma -mavx512f -mbmi -mbmi2 -maes -mpclmul -mavx512vl -mavx512bw -mavx512dq -mavx512cd -mavx512vbmi -mavx512ifma -mavx512vpopcntdq -mavx512vbmi2 -mgfni -mvpclmulqdq -mavx512vnni -mavx512bitalg -mavx512bf16 -mno-avx512vp2intersect -mno-3dnow -madx -mabm -mno-cldemote -mclflushopt -mclwb -mclzero -mcx16 -mno-enqcmd -mf16c -mfsgsbase -mfxsr -mno-hle -msahf -mno-lwp -mlzcnt -mmovbe -mno-movdir64b -mno-movdiri -mmwaitx -mno-pconfig -mpku -mprfchw -mno-ptwrite -mrdpid -mrdrnd -mrdseed -mno-rtm -mno-serialize -mno-sgx -msha -mshstk -mno-tbm -mno-tsxldtrk -mvaes -mno-waitpkg -mwbnoinvd -mxsave -mxsavec -mxsaveopt -mxsaves -mno-amx-tile -mno-amx-int8 -mno-amx-bf16 -mno-uintr -mno-hreset -mno-kl -mno-widekl -mno-avxvnni -mno-avx512fp16 -mno-avxifma -mno-avxvnniint8 -mno-avxneconvert -mno-cmpccxadd -mno-amx-fp16 -mno-prefetchi -mno-raoint -mno-amx-complex -mno-avxvnniint16 -mno-sm3 -mno-sha512 -mno-sm4 -mno-apxf -mno-usermsr -mno-avx10.2 -mno-amx-avx512 -mno-amx-tf32 -mno-amx-transpose -mno-amx-fp8 -mno-movrs -mno-amx-movrs --param=l1-cache-size=32 --param=l1-cache-line-size=64 --param=l2-cache-size=1024 -mtune=znver4 -mno-omit-leaf-frame-pointer -O3 -std=c++20 -fno-omit-frame-pointer -fopenmp -frandom-seed=amxsmfm86v
        .text
#APP
        .globl _ZSt21ios_base_library_initv
#NO_APP
        .p2align 4
        .type   _Z9correlateiiPKfPf._omp_fn.1, @function
_Z9correlateiiPKfPf._omp_fn.1:
.LFB11491:
        .cfi_startproc
        pushq   %rbp    #
        .cfi_def_cfa_offset 16
        .cfi_offset 6, -16
        movq    %rsp, %rbp      #,
        .cfi_def_cfa_register 6
        pushq   %r15    #
        pushq   %r14    #
        pushq   %r13    #
        pushq   %r12    #
        pushq   %rbx    #
        andq    $-64, %rsp      #,
        subq    $64, %rsp       #,
        .cfi_offset 15, -24
        .cfi_offset 14, -32
        .cfi_offset 13, -40
        .cfi_offset 12, -48
        .cfi_offset 3, -56
# cp.cc:79: #pragma omp parallel for collapse(2)
        movl    16(%rdi), %ebx  # *.omp_data_i_22(D).ny, ny
        testl   %ebx, %ebx      # ny
        jle     .L27    #,
        movq    %rdi, %r13      # .omp_data_i, .omp_data_i
        call    omp_get_num_threads@PLT #
        movl    %eax, %r12d     # _33, _33
        call    omp_get_thread_num@PLT  #
        xorl    %edx, %edx      # tmp265
        movl    %eax, %ecx      #, _36
        leal    -1(%rbx), %eax  #, _28
        imull   %ebx, %eax      # ny, _29
        sarl    %eax    # _30
        addl    %ebx, %eax      # ny, _31
        divl    %r12d   # _33
        cmpl    %edx, %ecx      # tmp265, _36
        leal    1(%rax), %r11d  #, tmp365
        cmovnb  %eax, %r11d     # tmp365,, tmp264, q.12_2
        movl    $0, %eax        #, tmp367
        cmovb   %eax, %edx      # tmp265,, tmp367, tt.13_3
        imull   %r11d, %ecx     # q.12_2, _40
        leal    (%rcx,%rdx), %eax       #, _41
        leal    (%r11,%rax), %edx       #, _42
        cmpl    %edx, %eax      # _42, _41
        jnb     .L27    #,
        vxorps  %xmm0, %xmm0, %xmm0     # tmp379
        vmovsd  .LC2(%rip), %xmm7       #, tmp416
        movl    %eax, %ecx      # _41, _47
        vmovq   0(%r13), %xmm5  # *.omp_data_i_22(D).result, result
        vcvtusi2sdl     %eax, %xmm0, %xmm0      # _41, tmp379, tmp380
        vfmadd132sd     .LC1(%rip), %xmm7, %xmm0        #, tmp416, tmp268
        movl    20(%r13), %edx  # *.omp_data_i_22(D).nx, nx
        vsqrtsd %xmm0, %xmm0, %xmm0     # tmp268, _51
        vsubsd  .LC3(%rip), %xmm0, %xmm0        #, _51, _52
        vcvttsd2usi     %xmm0, %rdi     # _52, _53
        leaq    -1(%rdi), %rsi  #, _54
        imulq   %rdi, %rsi      # _53, _55
        shrq    %rsi    # _56
        addq    %rdi, %rsi      # _53, _57
        cmpq    %rsi, %rcx      # _57, _47
        jb      .L29    #,
        leaq    1(%rdi,%rsi), %r8       #, _59
        cmpq    %r8, %rcx       # _59, _47
        jnb     .L29    #,
        subl    %esi, %ecx      # _57, j
.L17:
        leal    1(%rdi), %eax   #, .bound.17_9
        xorl    %esi, %esi      # tmp279
# cp.cc:85:                 __m512d di = _mm512_loadu_pd(normalized.data() + i * nx + k);
        movq    8(%r13), %r14   # *.omp_data_i_22(D).normalized, _99
# cp.cc:94:                 res += array_acc[l];
        vxorpd  %xmm7, %xmm7, %xmm7     # tmp371
        movl    %eax, 56(%rsp)  # .bound.17_9, %sfp
        leal    -1(%r11), %eax  #, _218
        movl    %eax, 60(%rsp)  # _218, %sfp
        leal    -8(%rdx), %eax  #, _302
        movl    %eax, %r12d     # _302, _301
        andl    $-8, %r12d      #, _301
        addl    $8, %r12d       #, k
        cmpl    $7, %edx        #, nx
        cmovle  %esi, %r12d     # k,, tmp279, k
        movl    %edx, %esi      # nx, niters.86
# cp.cc:85:                 __m512d di = _mm512_loadu_pd(normalized.data() + i * nx + k);
        xorl    %r10d, %r10d    # ivtmp.110
        shrl    $3, %eax        #, _207
        subl    %r12d, %esi     # k, niters.86
        leal    0(,%rax,8), %eax        #, _209
        movslq  %r12d, %r13     # k, _268
        vmovq   %rax, %xmm4     # _209, _209
        movl    %esi, %eax      # niters.86, niters_vector_mult_vf.88_273
        leal    -1(%rsi), %r15d #, _277
        movl    %esi, 48(%rsp)  # niters.86, %sfp
        andl    $-4, %eax       #, niters_vector_mult_vf.88_273
        movl    %r15d, 52(%rsp) # _277, %sfp
        vmovq   %xmm5, %r15     # result, result
        vmovd   %ebx, %xmm5     # ny, ny
        addl    %r12d, %eax     # k, tmp.89
        movq    %r14, %rbx      # _99, _99
        movl    %eax, 44(%rsp)  # tmp.89, %sfp
# cp.cc:84:             for (; k + 7 < nx; k += 8) {
        cmpl    $7, %edx        #, nx
        jle     .L31    #,
        .p2align 4
        .p2align 3
.L8:
# cp.cc:85:                 __m512d di = _mm512_loadu_pd(normalized.data() + i * nx + k);
        movl    %edi, %r9d      # i, _100
        movq    (%rbx), %r8     # *_99.D.116430._M_impl.D.115735._M_start, _198
# cp.cc:86:                 __m512d dj = _mm512_loadu_pd(normalized.data() + j * nx + k);
        movl    %ecx, %esi      # j, _108
        vmovq   %xmm4, %r14     # _209, _209
# cp.cc:85:                 __m512d di = _mm512_loadu_pd(normalized.data() + i * nx + k);
        imull   %edx, %r9d      # nx, _100
# cp.cc:82:             __m512d acc = _mm512_setzero_pd();
        vxorpd  %xmm1, %xmm1, %xmm1     # acc
# cp.cc:86:                 __m512d dj = _mm512_loadu_pd(normalized.data() + j * nx + k);
        imull   %edx, %esi      # nx, _108
# cp.cc:85:                 __m512d di = _mm512_loadu_pd(normalized.data() + i * nx + k);
        movslq  %r9d, %r9       # _100, _101
# cp.cc:86:                 __m512d dj = _mm512_loadu_pd(normalized.data() + j * nx + k);
        movslq  %esi, %rsi      # _108, _109
        leaq    (%r14,%r9), %r11        #, _210
        leaq    (%r8,%r9,8), %rax       #, ivtmp.105
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:9335:   return *(__m512d_u *)__P;
        subq    %r9, %rsi       # _101, _203
        leaq    64(%r8,%r11,8), %r8     #, _214
        .p2align 5
        .p2align 4
        .p2align 3
.L14:
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13698:   return (__m512d) ((__v8df)__A + (__v8df)__B);
        vmovupd (%rax,%rsi,8), %zmm6    # MEM[(__m512d_u * {ref-all})_199 + _203 * 8], tmp442
# cp.cc:84:             for (; k + 7 < nx; k += 8) {
        addq    $64, %rax       #, ivtmp.105
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13698:   return (__m512d) ((__v8df)__A + (__v8df)__B);
        vfmadd231pd     -64(%rax), %zmm6, %zmm1 # MEM[(__m512d_u * {ref-all})_199], tmp442, acc
# cp.cc:84:             for (; k + 7 < nx; k += 8) {
        cmpq    %r8, %rax       # _214, ivtmp.105
        jne     .L14    #,
# cp.cc:94:                 res += array_acc[l];
        vunpckhpd       %xmm1, %xmm1, %xmm3     # tmp328, _310
        vaddsd  %xmm7, %xmm1, %xmm0     # tmp371, _306, _308
        valignq $3, %ymm1, %ymm1, %ymm2 #, tmp327, _318
        vaddsd  %xmm3, %xmm0, %xmm0     # _310, _308, _312
        vextractf64x2   $1, %ymm1, %xmm3        #, tmp327, _314
        vextractf64x4   $0x1, %zmm1, %ymm1      # acc, tmp344
        vaddsd  %xmm3, %xmm0, %xmm0     # _314, _312, _316
        vaddsd  %xmm2, %xmm0, %xmm0     # _318, _316, _320
        vunpckhpd       %xmm1, %xmm1, %xmm2     # tmp345, _326
        vaddsd  %xmm1, %xmm0, %xmm0     # _322, _320, _324
        vaddsd  %xmm2, %xmm0, %xmm0     # _326, _324, _328
        vextractf64x2   $1, %ymm1, %xmm2        #, tmp344, _330
        valignq $3, %ymm1, %ymm1, %ymm1 #, tmp344, _334
        vaddsd  %xmm2, %xmm0, %xmm0     # _330, _328, _332
        vaddsd  %xmm1, %xmm0, %xmm0     # _334, _332, res
.L15:
# cp.cc:96:             for (; k < nx; k++) {
        cmpl    %r12d, %edx     # k, nx
        jle     .L13    #,
# cp.cc:97:                 res += normalized[i * nx + k] * normalized[j * nx + k];
        movl    %edi, %r9d      # i, _83
# cp.cc:97:                 res += normalized[i * nx + k] * normalized[j * nx + k];
        movl    %ecx, %esi      # j, _89
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/stl_vector.h:1264:     return *(this->_M_impl._M_start + __n);
        movq    (%rbx), %r14    # *_99.D.116430._M_impl.D.115735._M_start, _114
# cp.cc:97:                 res += normalized[i * nx + k] * normalized[j * nx + k];
        imull   %edx, %r9d      # nx, _83
# cp.cc:97:                 res += normalized[i * nx + k] * normalized[j * nx + k];
        imull   %edx, %esi      # nx, _89
        cmpl    $2, 52(%rsp)    #, %sfp
        jbe     .L20    #,
# cp.cc:97:                 res += normalized[i * nx + k] * normalized[j * nx + k];
        movslq  %esi, %rax      # _89, _261
# cp.cc:97:                 res += normalized[i * nx + k] * normalized[j * nx + k];
        movslq  %r9d, %r8       # _83, _269
# cp.cc:97:                 res += normalized[i * nx + k] * normalized[j * nx + k];
        addq    %r13, %rax      # _268, tmp289
# cp.cc:97:                 res += normalized[i * nx + k] * normalized[j * nx + k];
        addq    %r13, %r8       # _268, tmp292
        vmovupd (%r14,%r8,8), %ymm1     # MEM <vector(4) double> [(value_type &)vectp.91_270], vect__88.92_263
# cp.cc:97:                 res += normalized[i * nx + k] * normalized[j * nx + k];
        vmulpd  (%r14,%rax,8), %ymm1, %ymm1     # MEM <vector(4) double> [(value_type &)vectp.94_262], vect__88.92_263, vect__93.96
        vaddsd  %xmm0, %xmm1, %xmm0     # res, stmp_res_94.97, stmp_res_94.97
        vunpckhpd       %xmm1, %xmm1, %xmm2     # tmp294, stmp_res_94.97
        vaddsd  %xmm0, %xmm2, %xmm2     # stmp_res_94.97, stmp_res_94.97, stmp_res_94.97
        vextractf64x2   $1, %ymm1, %xmm0        #, vect__93.96, stmp_res_94.97
# cp.cc:97:                 res += normalized[i * nx + k] * normalized[j * nx + k];
        valignq $3, %ymm1, %ymm1, %ymm1 #, vect__93.96, stmp_res_94.97_247
        vaddsd  %xmm2, %xmm0, %xmm0     # stmp_res_94.97, stmp_res_94.97, stmp_res_94.97_248
        vaddsd  %xmm1, %xmm0, %xmm0     # stmp_res_94.97_247, stmp_res_94.97_248, res
        testb   $3, 48(%rsp)    #, %sfp
        je      .L13    #,
        movl    44(%rsp), %eax  # %sfp, tmp.89
.L11:
# cp.cc:97:                 res += normalized[i * nx + k] * normalized[j * nx + k];
        leal    (%r9,%rax), %r8d        #, _85
# cp.cc:97:                 res += normalized[i * nx + k] * normalized[j * nx + k];
        movslq  %r8d, %r11      # _85, _113
# cp.cc:97:                 res += normalized[i * nx + k] * normalized[j * nx + k];
        leal    (%rsi,%rax), %r8d       #, _91
# cp.cc:97:                 res += normalized[i * nx + k] * normalized[j * nx + k];
        movslq  %r8d, %r8       # _91, _27
# cp.cc:97:                 res += normalized[i * nx + k] * normalized[j * nx + k];
        vmovsd  (%r14,%r11,8), %xmm3    # *_88, tmp436
        vfmadd231sd     (%r14,%r8,8), %xmm3, %xmm0      # *_92, tmp436, res
# cp.cc:96:             for (; k < nx; k++) {
        leal    1(%rax), %r8d   #, k
# cp.cc:96:             for (; k < nx; k++) {
        cmpl    %r8d, %edx      # k, nx
        jle     .L13    #,
# cp.cc:97:                 res += normalized[i * nx + k] * normalized[j * nx + k];
        leal    (%r9,%r8), %r11d        #, _348
# cp.cc:97:                 res += normalized[i * nx + k] * normalized[j * nx + k];
        addl    %esi, %r8d      # _89, _338
# cp.cc:96:             for (; k < nx; k++) {
        addl    $2, %eax        #, k
# cp.cc:97:                 res += normalized[i * nx + k] * normalized[j * nx + k];
        movslq  %r11d, %r11     # _348, _361
# cp.cc:97:                 res += normalized[i * nx + k] * normalized[j * nx + k];
        movslq  %r8d, %r8       # _338, _243
# cp.cc:97:                 res += normalized[i * nx + k] * normalized[j * nx + k];
        vmovsd  (%r14,%r11,8), %xmm3    # *_8, tmp437
        vfmadd231sd     (%r14,%r8,8), %xmm3, %xmm0      # *_241, tmp437, res
# cp.cc:96:             for (; k < nx; k++) {
        cmpl    %eax, %edx      # k, nx
        jle     .L13    #,
# cp.cc:97:                 res += normalized[i * nx + k] * normalized[j * nx + k];
        addl    %eax, %esi      # k, _290
# cp.cc:97:                 res += normalized[i * nx + k] * normalized[j * nx + k];
        addl    %r9d, %eax      # _83, _295
# cp.cc:97:                 res += normalized[i * nx + k] * normalized[j * nx + k];
        movslq  %esi, %rsi      # _290, _289
# cp.cc:97:                 res += normalized[i * nx + k] * normalized[j * nx + k];
        cltq
# cp.cc:97:                 res += normalized[i * nx + k] * normalized[j * nx + k];
        vmovsd  (%r14,%rsi,8), %xmm3    # *_287, tmp438
        vfmadd231sd     (%r14,%rax,8), %xmm3, %xmm0     # *_292, tmp438, res
.L13:
# cp.cc:99:             result[i + j * ny] = res;
        vmovd   %xmm5, %eax     # ny, _71
# cp.cc:99:             result[i + j * ny] = res;
        vcvtsd2ss       %xmm0, %xmm0, %xmm0     # res, tmp285
# cp.cc:99:             result[i + j * ny] = res;
        imull   %ecx, %eax      # j, _71
# cp.cc:99:             result[i + j * ny] = res;
        addl    %edi, %eax      # i, _72
        cltq
# cp.cc:99:             result[i + j * ny] = res;
        vmovss  %xmm0, (%r15,%rax,4)    # tmp285, *_75
        cmpl    60(%rsp), %r10d # %sfp, ivtmp.110
        je      .L26    #,
        incl    %ecx    # j
        cmpl    %ecx, 56(%rsp)  # j, %sfp
        jle     .L32    #,
.L10:
        incl    %r10d   # ivtmp.110
# cp.cc:84:             for (; k + 7 < nx; k += 8) {
        cmpl    $7, %edx        #, nx
        jg      .L8     #,
.L31:
        vxorpd  %xmm0, %xmm0, %xmm0     # res
        jmp     .L15    #
        .p2align 4
        .p2align 3
.L26:
        vzeroupper
.L27:
# cp.cc:79: #pragma omp parallel for collapse(2)
        leaq    -40(%rbp), %rsp #,
        popq    %rbx    #
        popq    %r12    #
        popq    %r13    #
        popq    %r14    #
        popq    %r15    #
        popq    %rbp    #
        .cfi_remember_state
        .cfi_def_cfa 7, 8
        ret
        .p2align 4
        .p2align 3
.L32:
        .cfi_restore_state
        movl    %edi, %eax      # i, _342
        xorl    %ecx, %ecx      # tmp430
        testl   %edi, %edi      # i
        notl    %eax    # _342
        cmovns  %ecx, %eax      # _342,, tmp430, _342
        leal    2(%rdi,%rax), %ecx      #, .bound.17_9
        leal    1(%rdi,%rax), %edi      #, i
        movl    %ecx, 56(%rsp)  # .bound.17_9, %sfp
# cp.cc:99:             result[i + j * ny] = res;
        xorl    %ecx, %ecx      # j
        jmp     .L10    #
.L20:
# cp.cc:97:                 res += normalized[i * nx + k] * normalized[j * nx + k];
        movl    %r12d, %eax     # k, tmp.89
        jmp     .L11    #
.L29:
# cp.cc:79: #pragma omp parallel for collapse(2)
        xorl    %esi, %esi      # .it.16_18
        xorl    %ecx, %ecx      # .count.15_5
.L16:
        movl    %esi, %edi      # .it.16_18, i
        movl    %ecx, %r8d      # .count.15_5, .count.15_239
        leal    1(%rsi), %esi   #, .it.16_18
        leal    1(%rcx,%rdi), %ecx      #, .count.15_5
        cmpl    %ecx, %eax      # .count.15_5, _41
        jnb     .L16    #,
        subl    %r8d, %eax      # .count.15_239, _41
        movl    %eax, %ecx      # _41, j
        jmp     .L17    #
        .cfi_endproc
.LFE11491:
        .size   _Z9correlateiiPKfPf._omp_fn.1, .-_Z9correlateiiPKfPf._omp_fn.1
        .p2align 4
        .type   _Z9correlateiiPKfPf._omp_fn.0, @function
_Z9correlateiiPKfPf._omp_fn.0:
.LFB11490:
        .cfi_startproc
        leaq    8(%rsp), %r10   #,
        .cfi_def_cfa 10, 0
        andq    $-64, %rsp      #,
        pushq   -8(%r10)        #
        pushq   %rbp    #
        movq    %rsp, %rbp      #,
        .cfi_escape 0x10,0x6,0x2,0x76,0
        pushq   %r15    #
        pushq   %r14    #
        pushq   %r13    #
        pushq   %r12    #
        pushq   %r10    #
        .cfi_escape 0xf,0x3,0x76,0x58,0x6
        .cfi_escape 0x10,0xf,0x2,0x76,0x78
        .cfi_escape 0x10,0xe,0x2,0x76,0x70
        .cfi_escape 0x10,0xd,0x2,0x76,0x68
        .cfi_escape 0x10,0xc,0x2,0x76,0x60
        pushq   %rbx    #
        .cfi_escape 0x10,0x3,0x2,0x76,0x50
        movq    %rdi, %rbx      # .omp_data_i, .omp_data_i
        subq    $64, %rsp       #,
        call    omp_get_num_threads@PLT #
        movl    %eax, %r12d     # _31, _31
        call    omp_get_thread_num@PLT  #
        movl    %eax, %edi      #, _32
        movl    16(%rbx), %eax  # *.omp_data_i_27(D).ny, *.omp_data_i_27(D).ny
        cltd
        idivl   %r12d   # _31
# cp.cc:17: #pragma omp parallel for
        cmpl    %edx, %edi      # tmp420, _32
        leal    1(%rax), %r10d  #, tmp631
        cmovge  %eax, %r10d     # tmp631,, tmp419, q.18_1
        movl    $0, %eax        #, tmp633
        cmovl   %eax, %edx      # tmp420,, tmp633, tt.19_2
        imull   %r10d, %edi     # q.18_1, _36
        addl    %edx, %edi      # tt.19_2, y
        addl    %edi, %r10d     # y, _38
        cmpl    %r10d, %edi     # _38, y
        jge     .L102   #,
        movl    20(%rbx), %edx  # *.omp_data_i_27(D).nx, nx
# cp.cc:67:         double inverse_norm = 1.0f / std::sqrt(square_sum);
        vmovsd  .LC4(%rip), %xmm5       #, tmp635
        movl    %edi, %ecx      # y, ivtmp.197
# cp.cc:17: #pragma omp parallel for
        movq    (%rbx), %rsi    # *.omp_data_i_27(D).data, data
        vxorps  %xmm3, %xmm3, %xmm3     # tmp643
        leal    -8(%rdx), %r9d  #, _522
        imull   %edx, %ecx      # nx, ivtmp.197
        vcvtsi2sdl      %edx, %xmm3, %xmm4      # nx, tmp643, tmp644
        movl    %edx, %r13d     # nx, nx
        movl    %r9d, %r8d      # _522, _521
        movq    %rbx, %rdx      # .omp_data_i, .omp_data_i
        shrl    $3, %r9d        #, _497
        leal    1(%r9), %eax    #, _138
        andl    $-8, %r8d       #, _521
        movl    %ecx, %r14d     # ivtmp.197, ivtmp.197
        movl    %eax, -52(%rbp) # _138, %sfp
        leal    8(%r8), %r15d   #, x
        .p2align 4
        .p2align 3
.L52:
# cp.cc:21:         for (; x + 7 < nx; x += 8) {
        cmpl    $7, %r13d       #, nx
        jle     .L104   #,
.L36:
# cp.cc:22:             __m256 d = _mm256_loadu_ps(data + x + y * nx);
        movslq  %r14d, %r12     # ivtmp.197, _87
        leal    0(,%r9,8), %ecx #, _501
# cp.cc:19:         __m512d acc = _mm512_setzero_pd();
        vxorpd  %xmm0, %xmm0, %xmm0     # _91
        addq    %r12, %rcx      # _87, _503
        leaq    (%rsi,%r12,4), %rax     #, ivtmp.191
        leaq    32(%rsi,%rcx,4), %rcx   #, _6
        .p2align 5
        .p2align 4
        .p2align 3
.L67:
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:15128:   return (__m512d) __builtin_ia32_cvtps2pd512_mask ((__v8sf) __A,
        vcvtps2pd       (%rax), %zmm1   # MEM[(__m256_u * {ref-all})_489], tmp602
# cp.cc:21:         for (; x + 7 < nx; x += 8) {
        addq    $32, %rax       #, ivtmp.191
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13698:   return (__m512d) ((__v8df)__A + (__v8df)__B);
        vaddpd  %zmm1, %zmm0, %zmm0     # tmp602, _91, _91
# cp.cc:21:         for (; x + 7 < nx; x += 8) {
        cmpq    %rax, %rcx      # ivtmp.191, _6
        jne     .L67    #,
        vextractf64x2   $1, %ymm0, %xmm12       #, tmp607, prephitmp_7
        vmovapd %xmm0, %xmm2    # tmp608, prephitmp_365
        vunpckhpd       %xmm0, %xmm0, %xmm10    # tmp608, prephitmp_367
        vmovq   %rdx, %xmm14    # .omp_data_i, .omp_data_i
        valignq $3, %ymm0, %ymm0, %ymm7 #, tmp607, prephitmp_202
        vextractf64x4   $0x1, %zmm0, %ymm0      # _91, tmp615
        vmovapd %xmm0, %xmm11   # tmp616, prephitmp_373
        vunpckhpd       %xmm0, %xmm0, %xmm8     # tmp616, prephitmp_375
        vextractf64x2   $1, %ymm0, %xmm9        #, tmp615, prephitmp_377
        valignq $3, %ymm0, %ymm0, %ymm6 #, tmp615, prephitmp_379
        movl    %r15d, %ecx     # x, tmp.134
.L49:
# cp.cc:27:         for (; x < nx; x++) {
        cmpl    %ecx, %r13d     # tmp.134, nx
        jle     .L105   #,
# cp.cc:28:             sum += data[x + y * nx];
        leal    (%r14,%rcx), %eax       #, _280
# cp.cc:28:             sum += data[x + y * nx];
        vxorpd  %xmm1, %xmm1, %xmm1     # tmp574
# cp.cc:28:             sum += data[x + y * nx];
        cltq
# cp.cc:28:             sum += data[x + y * nx];
        vcvtss2sd       (%rsi,%rax,4), %xmm3, %xmm0     # *_277, tmp643, tmp648
# cp.cc:27:         for (; x < nx; x++) {
        leal    1(%rcx), %eax   #, x
# cp.cc:28:             sum += data[x + y * nx];
        vaddsd  %xmm1, %xmm0, %xmm0     # tmp574, _275, sum
# cp.cc:27:         for (; x < nx; x++) {
        cmpl    %eax, %r13d     # x, nx
        jle     .L66    #,
# cp.cc:28:             sum += data[x + y * nx];
        addl    %r14d, %eax     # ivtmp.197, _270
        cltq
# cp.cc:28:             sum += data[x + y * nx];
        vcvtss2sd       (%rsi,%rax,4), %xmm3, %xmm1     # *_262, tmp643, tmp649
# cp.cc:27:         for (; x < nx; x++) {
        leal    2(%rcx), %eax   #, x
# cp.cc:28:             sum += data[x + y * nx];
        vaddsd  %xmm1, %xmm0, %xmm0     # _258, sum, sum
# cp.cc:27:         for (; x < nx; x++) {
        cmpl    %eax, %r13d     # x, nx
        jle     .L66    #,
# cp.cc:28:             sum += data[x + y * nx];
        addl    %r14d, %eax     # ivtmp.197, _248
        cltq
# cp.cc:28:             sum += data[x + y * nx];
        vcvtss2sd       (%rsi,%rax,4), %xmm3, %xmm1     # *_233, tmp643, tmp650
# cp.cc:27:         for (; x < nx; x++) {
        leal    3(%rcx), %eax   #, x
# cp.cc:28:             sum += data[x + y * nx];
        vaddsd  %xmm1, %xmm0, %xmm0     # _231, sum, sum
# cp.cc:27:         for (; x < nx; x++) {
        cmpl    %eax, %r13d     # x, nx
        jle     .L66    #,
# cp.cc:28:             sum += data[x + y * nx];
        addl    %r14d, %eax     # ivtmp.197, _225
        cltq
# cp.cc:28:             sum += data[x + y * nx];
        vcvtss2sd       (%rsi,%rax,4), %xmm3, %xmm1     # *_195, tmp643, tmp651
# cp.cc:27:         for (; x < nx; x++) {
        leal    4(%rcx), %eax   #, x
# cp.cc:28:             sum += data[x + y * nx];
        vaddsd  %xmm1, %xmm0, %xmm0     # _192, sum, sum
# cp.cc:27:         for (; x < nx; x++) {
        cmpl    %eax, %r13d     # x, nx
        jle     .L66    #,
# cp.cc:28:             sum += data[x + y * nx];
        addl    %r14d, %eax     # ivtmp.197, _186
        cltq
# cp.cc:28:             sum += data[x + y * nx];
        vcvtss2sd       (%rsi,%rax,4), %xmm3, %xmm1     # *_182, tmp643, tmp652
# cp.cc:27:         for (; x < nx; x++) {
        leal    5(%rcx), %eax   #, x
# cp.cc:28:             sum += data[x + y * nx];
        vaddsd  %xmm1, %xmm0, %xmm0     # _180, sum, sum
# cp.cc:27:         for (; x < nx; x++) {
        cmpl    %eax, %r13d     # x, nx
        jle     .L66    #,
# cp.cc:28:             sum += data[x + y * nx];
        addl    %r14d, %eax     # ivtmp.197, _173
        cltq
# cp.cc:28:             sum += data[x + y * nx];
        vcvtss2sd       (%rsi,%rax,4), %xmm3, %xmm1     # *_170, tmp643, tmp653
# cp.cc:27:         for (; x < nx; x++) {
        leal    6(%rcx), %eax   #, x
# cp.cc:28:             sum += data[x + y * nx];
        vaddsd  %xmm1, %xmm0, %xmm0     # _167, sum, sum
# cp.cc:27:         for (; x < nx; x++) {
        cmpl    %eax, %r13d     # x, nx
        jle     .L66    #,
# cp.cc:28:             sum += data[x + y * nx];
        addl    %r14d, %eax     # ivtmp.197, _126
        cltq
# cp.cc:28:             sum += data[x + y * nx];
        vcvtss2sd       (%rsi,%rax,4), %xmm3, %xmm1     # *_129, tmp643, tmp654
# cp.cc:28:             sum += data[x + y * nx];
        vaddsd  %xmm1, %xmm0, %xmm0     # _131, sum, sum
.L66:
# cp.cc:34:             sum += array_acc[l];
        vaddsd  %xmm2, %xmm0, %xmm1     # prephitmp_365, sum, sum
        vaddsd  %xmm1, %xmm10, %xmm1    # sum, prephitmp_367, sum
        vaddsd  %xmm1, %xmm12, %xmm1    # sum, prephitmp_7, sum
        vaddsd  %xmm7, %xmm1, %xmm1     # prephitmp_202, sum, sum
        vaddsd  %xmm11, %xmm1, %xmm1    # prephitmp_373, sum, sum
        vaddsd  %xmm8, %xmm1, %xmm1     # prephitmp_375, sum, sum
        vaddsd  %xmm9, %xmm1, %xmm1     # prephitmp_377, sum, sum
        vaddsd  %xmm6, %xmm1, %xmm1     # prephitmp_379, sum, sum_236
# cp.cc:37:         double avg = sum / nx;
        vdivsd  %xmm4, %xmm1, %xmm1     # _39, sum_236, avg
# cp.cc:38:         for (x = 0; x + 7 < nx; x += 8) {
        cmpl    $7, %r13d       #, nx
        jle     .L40    #,
.L39:
# cp.cc:39:             __m256 d = _mm256_loadu_ps(data + x + y * nx);
        movslq  %r14d, %r12     # ivtmp.197, _87
        leal    0(,%r9,8), %ebx #, _241
# cp.cc:43:             _mm512_storeu_pd(normalized.data() + x + y * nx, res);
        vmovq   %xmm14, %rax    # .omp_data_i, .omp_data_i
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4028:     { __A, __A, __A, __A, __A, __A, __A, __A };
        vbroadcastsd    %xmm1, %zmm6    # avg, pretmp_411
        addq    %r12, %rbx      # _87, _239
# cp.cc:43:             _mm512_storeu_pd(normalized.data() + x + y * nx, res);
        movq    8(%rax), %r8    # *.omp_data_i_27(D).normalized, *.omp_data_i_27(D).normalized
        leaq    0(,%r12,8), %r11        #, ivtmp.184
        leaq    (%rsi,%r12,4), %rax     #, ivtmp.183
        leaq    32(%rsi,%rbx,4), %rdx   #, _426
        .p2align 6
        .p2align 4
        .p2align 3
.L64:
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:15128:   return (__m512d) __builtin_ia32_cvtps2pd512_mask ((__v8sf) __A,
        vcvtps2pd       (%rax), %zmm0   # MEM[(__m256_u * {ref-all})_113], tmp564
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:9361:   *(__m512d_u *)__P = __A;
        movq    (%r8), %rbx     # *_117.D.116430._M_impl.D.115735._M_start, *_117.D.116430._M_impl.D.115735._M_start
# cp.cc:38:         for (x = 0; x + 7 < nx; x += 8) {
        addq    $32, %rax       #, ivtmp.183
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
        vsubpd  %zmm6, %zmm0, %zmm0     # pretmp_411, tmp564, _114
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:9361:   *(__m512d_u *)__P = __A;
        vmovupd %zmm0, (%rbx,%r11)      # _114, MEM[(__m512d_u * {ref-all})_120]
# cp.cc:38:         for (x = 0; x + 7 < nx; x += 8) {
        addq    $64, %r11       #, ivtmp.184
        cmpq    %rdx, %rax      # _426, ivtmp.183
        jne     .L64    #,
# cp.cc:45:         for (; x < nx; x++) {
        cmpl    %r15d, %r13d    # x, nx
        jle     .L43    #,
        movl    %r13d, %eax     # nx, _347
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/stl_vector.h:1264:     return *(this->_M_impl._M_start + __n);
        movq    (%r8), %rbx     # *prephitmp_420.D.116430._M_impl.D.115735._M_start, _148
        subl    %ecx, %eax      # tmp.134, _347
        leal    -1(%rax), %edx  #, _327
        cmpl    $2, %edx        #, _327
        jbe     .L72    #,
.L110:
        cmpl    %ecx, %r13d     # tmp.134, nx
        jle     .L72    #,
        movl    $1, %edx        #, tmp534
        movslq  %r14d, %r12     # ivtmp.197, _87
        movslq  %ecx, %r11      # tmp.134, _316
        vmovddup        %xmm1, %xmm6    # avg, tmp537
        cmovle  %edx, %eax      # _347,, tmp534, niters.150_351
        addq    %r12, %r11      # _87, _314
# cp.cc:46:             normalized[x + y * nx] = data[x + y * nx] - avg;
        vmovups (%rsi,%r11,4), %xmm7    # MEM <const vector(4) float> [(const float *)vectp.155_317], MEM <const vector(4) float> [(const float *)vectp.155_317]
        vcvtps2pd       %xmm7, %xmm0    # MEM <const vector(4) float> [(const float *)vectp.155_317], vect__101.157_309
# cp.cc:46:             normalized[x + y * nx] = data[x + y * nx] - avg;
        vsubpd  %xmm6, %xmm0, %xmm0     # tmp537, vect__101.157_309, vect__102.158_305
# cp.cc:46:             normalized[x + y * nx] = data[x + y * nx] - avg;
        vmovupd %xmm0, (%rbx,%r11,8)    # vect__102.158_305, MEM <vector(2) double> [(value_type &)vectp.160_303]
# cp.cc:46:             normalized[x + y * nx] = data[x + y * nx] - avg;
        vxorps  %xmm0, %xmm0, %xmm0     # tmp543
        vmovhlps        %xmm7, %xmm0, %xmm0     # MEM <const vector(4) float> [(const float *)vectp.155_317], tmp543, tmp543
        vcvtps2pd       %xmm0, %xmm0    # tmp543, vect__101.157_308
# cp.cc:46:             normalized[x + y * nx] = data[x + y * nx] - avg;
        vsubpd  %xmm6, %xmm0, %xmm0     # tmp537, vect__101.157_308, vect__102.158_304
# cp.cc:46:             normalized[x + y * nx] = data[x + y * nx] - avg;
        vmovupd %xmm0, 16(%rbx,%r11,8)  # vect__102.158_304, MEM <vector(2) double> [(value_type &)vectp.160_303 + 16]
        testb   $3, %al #, niters.150_351
        je      .L63    #,
        andl    $-4, %eax       #, niters_vector_mult_vf.152_320
        addl    %ecx, %eax      # tmp.134, tmp.153
.L62:
# cp.cc:46:             normalized[x + y * nx] = data[x + y * nx] - avg;
        leal    (%rax,%r14), %r11d      #, _300
        movslq  %r11d, %r11     # _300, _352
# cp.cc:46:             normalized[x + y * nx] = data[x + y * nx] - avg;
        vcvtss2sd       (%rsi,%r11,4), %xmm3, %xmm0     # *_354, tmp643, tmp645
# cp.cc:46:             normalized[x + y * nx] = data[x + y * nx] - avg;
        vsubsd  %xmm1, %xmm0, %xmm0     # avg, _288, _289
# cp.cc:46:             normalized[x + y * nx] = data[x + y * nx] - avg;
        vmovsd  %xmm0, (%rbx,%r11,8)    # _289, *_291
# cp.cc:45:         for (; x < nx; x++) {
        leal    1(%rax), %r11d  #, x
# cp.cc:45:         for (; x < nx; x++) {
        cmpl    %r11d, %r13d    # x, nx
        jle     .L63    #,
# cp.cc:46:             normalized[x + y * nx] = data[x + y * nx] - avg;
        addl    %r14d, %r11d    # ivtmp.197, _359
# cp.cc:45:         for (; x < nx; x++) {
        addl    $2, %eax        #, x
# cp.cc:46:             normalized[x + y * nx] = data[x + y * nx] - avg;
        movslq  %r11d, %r11     # _359, _429
# cp.cc:46:             normalized[x + y * nx] = data[x + y * nx] - avg;
        vcvtss2sd       (%rsi,%r11,4), %xmm3, %xmm0     # *_59, tmp643, tmp646
# cp.cc:46:             normalized[x + y * nx] = data[x + y * nx] - avg;
        vsubsd  %xmm1, %xmm0, %xmm0     # avg, _513, _287
# cp.cc:46:             normalized[x + y * nx] = data[x + y * nx] - avg;
        vmovsd  %xmm0, (%rbx,%r11,8)    # _287, *_285
# cp.cc:45:         for (; x < nx; x++) {
        cmpl    %eax, %r13d     # x, nx
        jle     .L63    #,
# cp.cc:46:             normalized[x + y * nx] = data[x + y * nx] - avg;
        addl    %r14d, %eax     # ivtmp.197, _344
        cltq
# cp.cc:46:             normalized[x + y * nx] = data[x + y * nx] - avg;
        vcvtss2sd       (%rsi,%rax,4), %xmm3, %xmm0     # *_341, tmp643, tmp647
# cp.cc:46:             normalized[x + y * nx] = data[x + y * nx] - avg;
        vsubsd  %xmm1, %xmm0, %xmm0     # avg, _339, _338
# cp.cc:46:             normalized[x + y * nx] = data[x + y * nx] - avg;
        vmovsd  %xmm0, (%rbx,%rax,8)    # _338, *_336
.L63:
        movslq  %r14d, %r12     # ivtmp.197, _87
# cp.cc:50:         for (x = 0; x + 7 < nx; x += 8) {
        vxorpd  %xmm0, %xmm0, %xmm0     # square_sum
# cp.cc:50:         for (x = 0; x + 7 < nx; x += 8) {
        xorl    %eax, %eax      # tmp.144
# cp.cc:50:         for (x = 0; x + 7 < nx; x += 8) {
        cmpl    $7, %r13d       #, nx
        jle     .L60    #,
.L43:
        movq    (%r8), %rbx     # *prephitmp_70.D.116430._M_impl.D.115735._M_start, _546
        leal    0(,%r9,8), %r11d        #, _184
# cp.cc:49:         acc = _mm512_setzero_pd();
        vxorpd  %xmm1, %xmm1, %xmm1     # acc
        addq    %r12, %r11      # _87, _263
        leaq    (%rbx,%r12,8), %rax     #, ivtmp.176
        leaq    64(%rbx,%r11,8), %r11   #, _259
        .p2align 5
        .p2align 4
        .p2align 3
.L59:
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:9335:   return *(__m512d_u *)__P;
        vmovupd (%rax), %zmm0   # MEM[(__m512d_u * {ref-all})_545], MEM[(__m512d_u * {ref-all})_545]
# cp.cc:50:         for (x = 0; x + 7 < nx; x += 8) {
        addq    $64, %rax       #, ivtmp.176
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13698:   return (__m512d) ((__v8df)__A + (__v8df)__B);
        vfmadd231pd     %zmm0, %zmm0, %zmm1     # MEM[(__m512d_u * {ref-all})_545], MEM[(__m512d_u * {ref-all})_545], acc
# cp.cc:50:         for (x = 0; x + 7 < nx; x += 8) {
        cmpq    %rax, %r11      # ivtmp.176, _259
        jne     .L59    #,
# cp.cc:59:             square_sum += array_acc[l];
        vxorpd  %xmm8, %xmm8, %xmm8     # tmp500
        vunpckhpd       %xmm1, %xmm1, %xmm7     # tmp498, _482
        vaddsd  %xmm8, %xmm1, %xmm0     # tmp500, _478, _480
        valignq $3, %ymm1, %ymm1, %ymm6 #, tmp497, _490
        vaddsd  %xmm7, %xmm0, %xmm0     # _482, _480, _484
        vextractf64x2   $1, %ymm1, %xmm7        #, tmp497, _486
        vextractf64x4   $0x1, %zmm1, %ymm1      # acc, tmp514
        vaddsd  %xmm7, %xmm0, %xmm0     # _486, _484, _488
        vaddsd  %xmm6, %xmm0, %xmm0     # _490, _488, _492
        vunpckhpd       %xmm1, %xmm1, %xmm6     # tmp515, _498
        vaddsd  %xmm1, %xmm0, %xmm0     # _494, _492, _496
        vaddsd  %xmm6, %xmm0, %xmm0     # _498, _496, _500
        vextractf64x2   $1, %ymm1, %xmm6        #, tmp514, _502
        valignq $3, %ymm1, %ymm1, %ymm1 #, tmp514, _506
        vaddsd  %xmm6, %xmm0, %xmm0     # _502, _500, _504
        vaddsd  %xmm1, %xmm0, %xmm0     # _506, _504, square_sum
# cp.cc:62:         for (; x < nx; x++) {
        cmpl    %r15d, %r13d    # x, nx
        jle     .L106   #,
        movl    %r15d, %eax     # x, tmp.144
.L60:
        movl    %r13d, %r11d    # nx, niters.141
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/stl_vector.h:1264:     return *(this->_M_impl._M_start + __n);
        movq    (%r8), %rbx     # *_74.D.116430._M_impl.D.115735._M_start, _144
        subl    %eax, %r11d     # tmp.144, niters.141
        leal    -1(%r11), %edx  #, _401
        cmpl    $2, %edx        #, _401
        jbe     .L55    #,
# cp.cc:63:             double d = normalized[x + y * nx];
        movslq  %eax, %r8       # tmp.144, _392
        movslq  %r14d, %r12     # ivtmp.197, _87
        addq    %r12, %r8       # _87, tmp471
        vmovupd (%rbx,%r8,8), %ymm2     # MEM <vector(4) double> [(value_type &)vectp.146_394], MEM <vector(4) double> [(value_type &)vectp.146_394]
# cp.cc:64:             square_sum += d * d;
        vmulpd  %ymm2, %ymm2, %ymm2     # MEM <vector(4) double> [(value_type &)vectp.146_394], MEM <vector(4) double> [(value_type &)vectp.146_394], vect__77.148
        vaddsd  %xmm0, %xmm2, %xmm0     # square_sum, stmp_square_sum_78.149, stmp_square_sum_78.149
        vunpckhpd       %xmm2, %xmm2, %xmm6     # tmp473, stmp_square_sum_78.149
        vaddsd  %xmm0, %xmm6, %xmm6     # stmp_square_sum_78.149, stmp_square_sum_78.149, stmp_square_sum_78.149
        vextractf64x2   $1, %ymm2, %xmm0        #, vect__77.148, stmp_square_sum_78.149
# cp.cc:64:             square_sum += d * d;
        valignq $3, %ymm2, %ymm2, %ymm2 #, vect__77.148, stmp_square_sum_78.149_363
        vaddsd  %xmm6, %xmm0, %xmm0     # stmp_square_sum_78.149, stmp_square_sum_78.149, stmp_square_sum_78.149_380
        vaddsd  %xmm2, %xmm0, %xmm0     # stmp_square_sum_78.149_363, stmp_square_sum_78.149_380, square_sum
        testb   $3, %r11b       #, niters.141
        je      .L56    #,
        movl    %r11d, %r8d     # niters.141, niters.141
        andl    $-4, %r8d       #, niters.141
        addl    %r8d, %eax      # niters_vector_mult_vf.143_397, tmp.144
.L55:
# cp.cc:63:             double d = normalized[x + y * nx];
        leal    (%r14,%rax), %r8d       #, _52
# cp.cc:63:             double d = normalized[x + y * nx];
        movslq  %r8d, %r8       # _52, _53
# cp.cc:63:             double d = normalized[x + y * nx];
        vmovsd  (%rbx,%r8,8), %xmm1     # *_55, d
# cp.cc:62:         for (; x < nx; x++) {
        leal    1(%rax), %r8d   #, x
# cp.cc:64:             square_sum += d * d;
        vfmadd231sd     %xmm1, %xmm1, %xmm0     # d, d, square_sum
# cp.cc:62:         for (; x < nx; x++) {
        cmpl    %r8d, %r13d     # x, nx
        jle     .L56    #,
# cp.cc:63:             double d = normalized[x + y * nx];
        addl    %r14d, %r8d     # ivtmp.197, _441
# cp.cc:62:         for (; x < nx; x++) {
        addl    $2, %eax        #, x
# cp.cc:63:             double d = normalized[x + y * nx];
        movslq  %r8d, %r8       # _441, _440
# cp.cc:63:             double d = normalized[x + y * nx];
        vmovsd  (%rbx,%r8,8), %xmm1     # *_514, d
# cp.cc:64:             square_sum += d * d;
        vfmadd231sd     %xmm1, %xmm1, %xmm0     # d, d, square_sum
# cp.cc:62:         for (; x < nx; x++) {
        cmpl    %eax, %r13d     # x, nx
        jle     .L56    #,
# cp.cc:63:             double d = normalized[x + y * nx];
        addl    %r14d, %eax     # ivtmp.197, _415
# cp.cc:63:             double d = normalized[x + y * nx];
        cltq
# cp.cc:63:             double d = normalized[x + y * nx];
        vmovsd  (%rbx,%rax,8), %xmm1    # *_412, d
# cp.cc:64:             square_sum += d * d;
        vfmadd231sd     %xmm1, %xmm1, %xmm0     # d, d, square_sum
.L56:
        vxorpd  %xmm1, %xmm1, %xmm1     # tmp481
        vucomisd        %xmm0, %xmm1    # square_sum, tmp481
        ja      .L107   #,
# cp.cc:67:         double inverse_norm = 1.0f / std::sqrt(square_sum);
        vsqrtsd %xmm0, %xmm0, %xmm0     # square_sum, _46
.L47:
# cp.cc:67:         double inverse_norm = 1.0f / std::sqrt(square_sum);
        vdivsd  %xmm0, %xmm5, %xmm0     # _46, tmp635, inverse_norm
# cp.cc:68:         for (x = 0; x + 7 < nx; x += 8) {
        cmpl    $7, %r13d       #, nx
        jle     .L94    #,
        vmovq   %xmm14, %rdx    # .omp_data_i, .omp_data_i
        movslq  %r14d, %r12     # ivtmp.197, _87
        movq    8(%rdx), %r8    # *.omp_data_i_27(D).normalized, *.omp_data_i_27(D).normalized
.L46:
        movl    -52(%rbp), %r11d        # %sfp, _137
        leaq    0(,%r12,8), %rax        #, ivtmp.169
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4028:     { __A, __A, __A, __A, __A, __A, __A, __A };
        vbroadcastsd    %xmm0, %zmm6    # inverse_norm, pretmp_529
        leaq    (%r12,%r11,8), %r12     #, _553
        salq    $3, %r12        #, _552
        .p2align 5
        .p2align 4
        .p2align 3
.L53:
# cp.cc:69:             __m512d d = _mm512_loadu_pd(normalized.data() + x + y * nx);
        movq    (%r8), %r11     # *_61.D.116430._M_impl.D.115735._M_start, _68
        addq    %rax, %r11      # ivtmp.169, _68
# cp.cc:68:         for (x = 0; x + 7 < nx; x += 8) {
        addq    $64, %rax       #, ivtmp.169
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13818:   return (__m512d) ((__v8df)__A * (__v8df)__B);
        vmulpd  (%r11), %zmm6, %zmm1    # MEM[(__m512d_u * {ref-all})_68], pretmp_529, _142
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:9361:   *(__m512d_u *)__P = __A;
        vmovupd %zmm1, (%r11)   # _142, MEM[(__m512d_u * {ref-all})_68]
# cp.cc:68:         for (x = 0; x + 7 < nx; x += 8) {
        cmpq    %rax, %r12      # ivtmp.169, _552
        jne     .L53    #,
# cp.cc:74:         for (; x < nx; x++) {
        cmpl    %ecx, %r13d     # tmp.134, nx
        jle     .L108   #,
.L48:
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/stl_vector.h:1264:     return *(this->_M_impl._M_start + __n);
        movq    (%r8), %r11     # *_54.D.116430._M_impl.D.115735._M_start, _62
        movl    %r13d, %r8d     # nx, niters.131
        subl    %ecx, %r8d      # tmp.134, niters.131
        leal    -1(%r8), %eax   #, _461
        cmpl    $2, %eax        #, _461
        jbe     .L50    #,
        movslq  %ecx, %rax      # tmp.134, _451
        movslq  %r14d, %r12     # ivtmp.197, _452
# cp.cc:75:             normalized[x + y * nx] = normalized[x + y * nx] * inverse_norm;
        vbroadcastsd    %xmm0, %ymm1    # inverse_norm, _454
        addq    %r12, %rax      # _452, _450
        vmulpd  (%r11,%rax,8), %ymm1, %ymm1     # MEM <vector(4) double> [(value_type &)vectp.136_453], _454, vect__57.138_445
# cp.cc:75:             normalized[x + y * nx] = normalized[x + y * nx] * inverse_norm;
        vmovupd %ymm1, (%r11,%rax,8)    # vect__57.138_445, MEM <vector(4) double> [(value_type &)vectp.136_453]
        testb   $3, %r8b        #, niters.131
        je      .L51    #,
        movl    %r8d, %eax      # niters.131, niters.131
        andl    $-4, %eax       #, niters.131
        addl    %eax, %ecx      # niters_vector_mult_vf.133_457, tmp.134
.L50:
# cp.cc:75:             normalized[x + y * nx] = normalized[x + y * nx] * inverse_norm;
        leal    (%r14,%rcx), %eax       #, _97
# cp.cc:75:             normalized[x + y * nx] = normalized[x + y * nx] * inverse_norm;
        cltq
# cp.cc:75:             normalized[x + y * nx] = normalized[x + y * nx] * inverse_norm;
        vmulsd  (%r11,%rax,8), %xmm0, %xmm1     # *_100, inverse_norm, _102
# cp.cc:75:             normalized[x + y * nx] = normalized[x + y * nx] * inverse_norm;
        vmovsd  %xmm1, (%r11,%rax,8)    # _102, *_100
# cp.cc:74:         for (; x < nx; x++) {
        leal    1(%rcx), %eax   #, x
# cp.cc:74:         for (; x < nx; x++) {
        cmpl    %eax, %r13d     # x, nx
        jle     .L51    #,
# cp.cc:75:             normalized[x + y * nx] = normalized[x + y * nx] * inverse_norm;
        addl    %r14d, %eax     # ivtmp.197, _205
# cp.cc:74:         for (; x < nx; x++) {
        addl    $2, %ecx        #, x
# cp.cc:75:             normalized[x + y * nx] = normalized[x + y * nx] * inverse_norm;
        cltq
# cp.cc:75:             normalized[x + y * nx] = normalized[x + y * nx] * inverse_norm;
        vmulsd  (%r11,%rax,8), %xmm0, %xmm1     # *_145, inverse_norm, _76
# cp.cc:75:             normalized[x + y * nx] = normalized[x + y * nx] * inverse_norm;
        vmovsd  %xmm1, (%r11,%rax,8)    # _76, *_145
# cp.cc:74:         for (; x < nx; x++) {
        cmpl    %ecx, %r13d     # x, nx
        jle     .L51    #,
# cp.cc:75:             normalized[x + y * nx] = normalized[x + y * nx] * inverse_norm;
        addl    %r14d, %ecx     # ivtmp.197, _474
# cp.cc:75:             normalized[x + y * nx] = normalized[x + y * nx] * inverse_norm;
        movslq  %ecx, %rcx      # _474, _473
# cp.cc:75:             normalized[x + y * nx] = normalized[x + y * nx] * inverse_norm;
        vmulsd  (%r11,%rcx,8), %xmm0, %xmm0     # *_471, inverse_norm, _469
# cp.cc:75:             normalized[x + y * nx] = normalized[x + y * nx] * inverse_norm;
        vmovsd  %xmm0, (%r11,%rcx,8)    # _469, *_471
.L51:
        incl    %edi    # y
        addl    %r13d, %r14d    # nx, ivtmp.197
        cmpl    %edi, %r10d     # y, _38
        jne     .L52    #,
.L101:
        vzeroupper
.L102:
# cp.cc:17: #pragma omp parallel for
        addq    $64, %rsp       #,
        popq    %rbx    #
        popq    %r10    #
        .cfi_remember_state
        .cfi_def_cfa 10, 0
        popq    %r12    #
        popq    %r13    #
        popq    %r14    #
        popq    %r15    #
        popq    %rbp    #
        leaq    -8(%r10), %rsp  #,
        .cfi_def_cfa 7, 8
        ret
        .p2align 4
        .p2align 3
.L105:
        .cfi_restore_state
# cp.cc:34:             sum += array_acc[l];
        vxorpd  %xmm13, %xmm13, %xmm13  # tmp424
.L69:
        vaddsd  %xmm13, %xmm2, %xmm0    # tmp424, prephitmp_365, sum
        vaddsd  %xmm10, %xmm0, %xmm0    # prephitmp_367, sum, sum
        vaddsd  %xmm12, %xmm0, %xmm0    # prephitmp_7, sum, sum
        vaddsd  %xmm7, %xmm0, %xmm0     # prephitmp_202, sum, sum
        vaddsd  %xmm11, %xmm0, %xmm0    # prephitmp_373, sum, sum
        vaddsd  %xmm8, %xmm0, %xmm0     # prephitmp_375, sum, sum
        vaddsd  %xmm9, %xmm0, %xmm0     # prephitmp_377, sum, sum
        vaddsd  %xmm6, %xmm0, %xmm0     # prephitmp_379, sum, sum_234
# cp.cc:37:         double avg = sum / nx;
        vdivsd  %xmm4, %xmm0, %xmm1     # _39, sum_234, avg
# cp.cc:38:         for (x = 0; x + 7 < nx; x += 8) {
        cmpl    $7, %r13d       #, nx
        jg      .L39    #,
# cp.cc:45:         for (; x < nx; x++) {
        testl   %r13d, %r13d    # nx
        jg      .L40    #,
        vxorpd  %xmm2, %xmm2, %xmm2     # prephitmp_365
        incl    %edi    # y
        addl    %r13d, %r14d    # nx, ivtmp.197
# cp.cc:20:         int x = 0;
        xorl    %ecx, %ecx      # tmp.134
        vmovapd %xmm2, %xmm10   #, prephitmp_367
        vmovapd %xmm2, %xmm12   #, prephitmp_7
        vmovapd %xmm2, %xmm7    #, prephitmp_202
        vmovapd %xmm2, %xmm11   #, prephitmp_373
        vmovapd %xmm2, %xmm8    #, prephitmp_375
        vmovapd %xmm2, %xmm9    #, prephitmp_377
        vmovapd %xmm2, %xmm6    #, prephitmp_379
        cmpl    %edi, %r10d     # y, _38
        jne     .L69    #,
        jmp     .L101   #
        .p2align 4
        .p2align 3
.L108:
        incl    %edi    # y
        cmpl    %edi, %r10d     # y, _38
        je      .L101   #,
        addl    %r13d, %r14d    # nx, ivtmp.197
        jmp     .L36    #
        .p2align 4
        .p2align 3
.L106:
        vucomisd        %xmm0, %xmm8    # square_sum, tmp500
        vmovq   %xmm14, %rdx    # .omp_data_i, .omp_data_i
        ja      .L93    #,
# cp.cc:67:         double inverse_norm = 1.0f / std::sqrt(square_sum);
        vsqrtsd %xmm0, %xmm0, %xmm0     # square_sum, tmp428
        vdivsd  %xmm0, %xmm5, %xmm0     # tmp428, tmp635, inverse_norm
        jmp     .L46    #
        .p2align 4
        .p2align 3
.L104:
# cp.cc:21:         for (; x + 7 < nx; x += 8) {
        vxorpd  %xmm6, %xmm6, %xmm6     # prephitmp_379
# cp.cc:20:         int x = 0;
        xorl    %ecx, %ecx      # tmp.134
        vmovq   %rdx, %xmm14    # .omp_data_i, .omp_data_i
# cp.cc:21:         for (; x + 7 < nx; x += 8) {
        vmovapd %xmm6, %xmm9    #, prephitmp_377
        vmovapd %xmm6, %xmm8    #, prephitmp_375
        vmovapd %xmm6, %xmm11   #, prephitmp_373
        vmovapd %xmm6, %xmm7    #, prephitmp_202
        vmovapd %xmm6, %xmm12   #, prephitmp_7
        vmovapd %xmm6, %xmm10   #, prephitmp_367
        vmovapd %xmm6, %xmm2    #, prephitmp_365
        jmp     .L49    #
        .p2align 4
        .p2align 3
.L94:
# cp.cc:74:         for (; x < nx; x++) {
        cmpl    %ecx, %r13d     # tmp.134, nx
        jle     .L109   #,
        vmovq   %xmm14, %rdx    # .omp_data_i, .omp_data_i
        xorl    %ecx, %ecx      # tmp.134
        movq    8(%rdx), %r8    # *.omp_data_i_27(D).normalized, *.omp_data_i_27(D).normalized
        jmp     .L48    #
        .p2align 4
        .p2align 3
.L40:
# cp.cc:51:             __m512d d = _mm512_loadu_pd(normalized.data() + x + y * nx);
        vmovq   %xmm14, %rax    # .omp_data_i, .omp_data_i
        movq    8(%rax), %r8    # *.omp_data_i_27(D).normalized, *.omp_data_i_27(D).normalized
        movl    %r13d, %eax     # nx, _347
        subl    %ecx, %eax      # tmp.134, _347
        leal    -1(%rax), %edx  #, _327
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/stl_vector.h:1264:     return *(this->_M_impl._M_start + __n);
        movq    (%r8), %rbx     # *prephitmp_420.D.116430._M_impl.D.115735._M_start, _148
        cmpl    $2, %edx        #, _327
        ja      .L110   #,
.L72:
        movl    %ecx, %eax      # tmp.134, tmp.153
        jmp     .L62    #
.L107:
        movl    %r9d, -88(%rbp) # _497, %sfp
        movl    %edi, -84(%rbp) # y, %sfp
        movl    %ecx, -56(%rbp) # tmp.134, %sfp
        vmovq   %xmm14, -96(%rbp)       # .omp_data_i, %sfp
        movl    %r10d, -80(%rbp)        # _38, %sfp
        movq    %rsi, -72(%rbp) # data, %sfp
        vmovsd  %xmm4, -64(%rbp)        # _39, %sfp
# cp.cc:67:         double inverse_norm = 1.0f / std::sqrt(square_sum);
        vzeroupper
        call    sqrt@PLT        #
        vmovq   -96(%rbp), %xmm14       # %sfp, .omp_data_i
        vmovsd  .LC4(%rip), %xmm5       #, tmp635
        vmovsd  -64(%rbp), %xmm4        # %sfp, _39
        movl    -88(%rbp), %r9d # %sfp, _497
        vxorps  %xmm3, %xmm3, %xmm3     # tmp643
        movl    -84(%rbp), %edi # %sfp, y
        movl    -56(%rbp), %ecx # %sfp, tmp.134
        movl    -80(%rbp), %r10d        # %sfp, _38
        movq    -72(%rbp), %rsi # %sfp, data
        jmp     .L47    #
.L109:
        vxorpd  %xmm2, %xmm2, %xmm2     # prephitmp_365
        incl    %edi    # y
        addl    %r13d, %r14d    # nx, ivtmp.197
# cp.cc:20:         int x = 0;
        xorl    %ecx, %ecx      # tmp.134
        vmovapd %xmm2, %xmm10   #, prephitmp_367
        vmovapd %xmm2, %xmm12   #, prephitmp_7
        vmovapd %xmm2, %xmm7    #, prephitmp_202
        vmovapd %xmm2, %xmm11   #, prephitmp_373
        vmovapd %xmm2, %xmm8    #, prephitmp_375
        vmovapd %xmm2, %xmm9    #, prephitmp_377
        vmovapd %xmm2, %xmm6    #, prephitmp_379
        cmpl    %edi, %r10d     # y, _38
        jne     .L49    #,
        jmp     .L101   #
.L93:
        movl    %r9d, -88(%rbp) # _497, %sfp
        movl    %edi, -84(%rbp) # y, %sfp
        movl    %r10d, -56(%rbp)        # _38, %sfp
        vmovsd  %xmm4, -72(%rbp)        # _39, %sfp
        movq    %rsi, -80(%rbp) # data, %sfp
        movl    %ecx, -64(%rbp) # tmp.134, %sfp
        vmovq   %xmm14, -96(%rbp)       # .omp_data_i, %sfp
# cp.cc:67:         double inverse_norm = 1.0f / std::sqrt(square_sum);
        vzeroupper
        call    sqrt@PLT        #
# cp.cc:67:         double inverse_norm = 1.0f / std::sqrt(square_sum);
        vmovsd  .LC4(%rip), %xmm1       #, tmp430
        movq    -96(%rbp), %rdx # %sfp, .omp_data_i
        vmovsd  -72(%rbp), %xmm4        # %sfp, _39
        movl    -64(%rbp), %ecx # %sfp, tmp.134
        vxorps  %xmm3, %xmm3, %xmm3     # tmp643
        movq    -80(%rbp), %rsi # %sfp, data
        movl    -56(%rbp), %r10d        # %sfp, _38
        movl    -84(%rbp), %edi # %sfp, y
        movl    -88(%rbp), %r9d # %sfp, _497
        movq    8(%rdx), %r8    # *.omp_data_i_27(D).normalized, *.omp_data_i_27(D).normalized
        vdivsd  %xmm0, %xmm1, %xmm0     # _345, tmp430, inverse_norm
        vmovapd %xmm1, %xmm5    # tmp430, tmp635
        jmp     .L46    #
        .cfi_endproc
.LFE11490:
        .size   _Z9correlateiiPKfPf._omp_fn.0, .-_Z9correlateiiPKfPf._omp_fn.0
        .section        .rodata.str1.8,"aMS",@progbits,1
        .align 8
.LC5:
        .string "cannot create std::vector larger than max_size()"
        .section        .text.unlikely,"ax",@progbits
.LCOLDB6:
        .text
.LHOTB6:
        .p2align 4
        .globl  _Z9correlateiiPKfPf
        .type   _Z9correlateiiPKfPf, @function
_Z9correlateiiPKfPf:
.LFB10700:
        .cfi_startproc
        vmovd   %edi, %xmm4     # ny, ny
# cp.cc:16:     std::vector<double> normalized(ny * nx);
        imull   %esi, %edi      # nx, _1
# cp.cc:15: void correlate(int ny, int nx, const float *data, float *result) {
        pushq   %rbp    #
        .cfi_def_cfa_offset 16
        .cfi_offset 6, -16
        vmovq   %rcx, %xmm2     # result, result
        movq    %rsp, %rbp      #,
        .cfi_def_cfa_register 6
        vmovq   %rdx, %xmm5     # data, data
        pushq   %r14    #
        pushq   %rbx    #
        leaq    -80(%rbp), %rax #, _63
        addq    $-128, %rsp     #,
        .cfi_offset 14, -24
        .cfi_offset 3, -32
        vpinsrd $1, %esi, %xmm4, %xmm3  # nx, ny, _65
# cp.cc:16:     std::vector<double> normalized(ny * nx);
        movslq  %edi, %rcx      # _1, _2
        vpinsrq $1, %rax, %xmm2, %xmm1  # _63, result, _38
        vpinsrq $1, %rax, %xmm5, %xmm0  # _63, data, _49
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/stl_vector.h:2210:     if (__n > _S_max_size(_Tp_alloc_type(__a)))
        movq    %rcx, %rax      # _2, tmp152
        vmovdqa %xmm1, -96(%rbp)        # _38, %sfp
        shrq    $60, %rax       #, tmp152
        jne     .L122   #,
        vmovq   %xmm3, %r14     # _65, _65
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/stl_vector.h:387:      return __n != 0 ? _Tr::allocate(_M_impl, __n) : pointer();
        testq   %rcx, %rcx      # _2
        je      .L125   #,
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/new_allocator.h:151:   return static_cast<_Tp*>(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
        leaq    0(,%rcx,8), %rdx        #, _42
        vmovdqa %xmm0, -144(%rbp)       # _49, %sfp
        movq    %rcx, -120(%rbp)        # _2, %sfp
        movq    %rdx, %rdi      # _42,
        movq    %rdx, -112(%rbp)        # _42, %sfp
        call    _Znwm@PLT       #
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/stl_vector.h:407:      this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
        movq    -112(%rbp), %rdx        # %sfp, _42
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/stl_algobase.h:1143:       if (__n <= 0)
        cmpq    $1, -120(%rbp)  #, %sfp
        vmovdqa -144(%rbp), %xmm0       # %sfp, _49
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/stl_vector.h:405:      this->_M_impl._M_start = this->_M_allocate(__n);
        movq    %rax, -80(%rbp) #, MEM[(struct _Vector_base *)&normalized]._M_impl.D.115735._M_start
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/stl_construct.h:133:       ::new(static_cast<void*>(__p)) _Tp(std::forward<_Args>(__args)...);
        movq    $0x000000000, (%rax)    #, *_43
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/stl_uninitialized.h:895:             ++__first;
        leaq    8(%rax), %rdi   #, __first
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/stl_vector.h:407:      this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
        leaq    (%rax,%rdx), %rbx       #, _30
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/stl_vector.h:407:      this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
        movq    %rbx, -64(%rbp) # _30, MEM[(struct _Vector_base *)&normalized]._M_impl.D.115735._M_end_of_storage
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/stl_algobase.h:1143:       if (__n <= 0)
        je      .L114   #,
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/stl_algobase.h:925:    *__first = __val;
        subq    $8, %rdx        #, _39
        xorl    %esi, %esi      #
        vmovdqa %xmm0, -112(%rbp)       # _49, %sfp
        movq    %rax, -120(%rbp)        #, %sfp
        call    memset@PLT      #
        vmovdqa -112(%rbp), %xmm0       # %sfp, _49
        addq    %rax, %rbx      #, _18
        subq    -120(%rbp), %rbx        # %sfp, _19
        leaq    -8(%rbx), %rdi  #, __first
.L114:
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/stl_vector.h:2010:     this->_M_impl._M_finish =
        movq    %rdi, -72(%rbp) # __first, normalized.D.116430._M_impl.D.115735._M_finish
        xorl    %ecx, %ecx      #
        xorl    %edx, %edx      #
        leaq    -48(%rbp), %rsi #,
        leaq    _Z9correlateiiPKfPf._omp_fn.0(%rip), %rdi       #,
# cp.cc:17: #pragma omp parallel for
        vmovdqa %xmm0, -48(%rbp)        # _49, MEM <vector(2) long unsigned int> [(void *)_20]
        movq    %r14, -32(%rbp) # _65, MEM <vector(2) int> [(int *)_20 + 16B]
        call    GOMP_parallel@PLT       #
# cp.cc:79: #pragma omp parallel for collapse(2)
        vmovdqa -96(%rbp), %xmm6        # %sfp, _38
        leaq    _Z9correlateiiPKfPf._omp_fn.1(%rip), %rdi       #,
        xorl    %ecx, %ecx      #
        xorl    %edx, %edx      #
        leaq    -48(%rbp), %rsi #,
        movq    %r14, -32(%rbp) # _65, MEM <vector(2) int> [(int *)_20 + 16B]
        vmovdqa %xmm6, -48(%rbp)        # _38, MEM <vector(2) long unsigned int> [(void *)_20]
        call    GOMP_parallel@PLT       #
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/stl_vector.h:376:                    _M_impl._M_end_of_storage - _M_impl._M_start);
        movq    -80(%rbp), %rdi # MEM[(struct _Vector_base *)&normalized]._M_impl.D.115735._M_start, _7
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/stl_vector.h:395:      if (__p)
        testq   %rdi, %rdi      # _7
        je      .L123   #,
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/stl_vector.h:376:                    _M_impl._M_end_of_storage - _M_impl._M_start);
        movq    -64(%rbp), %rsi # MEM[(struct _Vector_base *)&normalized]._M_impl.D.115735._M_end_of_storage, _25
        subq    %rdi, %rsi      # _7, _25
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/new_allocator.h:172:   _GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
        call    _ZdlPvm@PLT     #
.L123:
# cp.cc:102: }
        subq    $-128, %rsp     #,
        popq    %rbx    #
        popq    %r14    #
        popq    %rbp    #
        .cfi_remember_state
        .cfi_def_cfa 7, 8
        ret
        .p2align 4
        .p2align 3
.L125:
        .cfi_restore_state
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/stl_vector.h:405:      this->_M_impl._M_start = this->_M_allocate(__n);
        movq    $0, -80(%rbp)   #, MEM[(struct _Vector_base *)&normalized]._M_impl.D.115735._M_start
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/stl_vector.h:407:      this->_M_impl._M_end_of_storage = this->_M_impl._M_start + __n;
        movq    $0, -64(%rbp)   #, MEM[(struct _Vector_base *)&normalized]._M_impl.D.115735._M_end_of_storage
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/stl_vector.h:387:      return __n != 0 ? _Tr::allocate(_M_impl, __n) : pointer();
        xorl    %edi, %edi      # __first
        jmp     .L114   #
        .cfi_endproc
        .section        .text.unlikely
        .cfi_startproc
        .type   _Z9correlateiiPKfPf.cold, @function
_Z9correlateiiPKfPf.cold:
.LFSB10700:
.L122:
        .cfi_def_cfa 6, 16
        .cfi_offset 3, -32
        .cfi_offset 6, -16
        .cfi_offset 14, -24
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/stl_vector.h:2211:       __throw_length_error(
        leaq    .LC5(%rip), %rdi        #,
        call    _ZSt20__throw_length_errorPKc@PLT       #
        .cfi_endproc
.LFE10700:
        .text
        .size   _Z9correlateiiPKfPf, .-_Z9correlateiiPKfPf
        .section        .text.unlikely
        .size   _Z9correlateiiPKfPf.cold, .-_Z9correlateiiPKfPf.cold
.LCOLDE6:
        .text
.LHOTE6:
        .section        .rodata.cst8,"aM",@progbits,8
        .align 8
.LC1:
        .long   0
        .long   1073741824
        .align 8
.LC2:
        .long   0
        .long   1070596096
        .align 8
.LC3:
        .long   0
        .long   1071644672
        .align 8
.LC4:
        .long   0
        .long   1072693248
        .ident  "GCC: (GNU) 15.2.0"
        .section        .note.GNU-stack,"",@progbits
