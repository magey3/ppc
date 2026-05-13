Grader for is4, version 2026.05.08T15.03.52.000000000
Compiling to assembly
Compiling...
Compiled
Output for assembly:
	.file	"is.cc"
# GNU C++20 (GCC) version 15.2.0 (x86_64-unknown-linux-gnu)
#	compiled by GNU C version 15.2.0, GMP version 6.3.0, MPFR version 4.2.2, MPC version 1.3.1, isl version isl-0.20-GMP

# GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
# options passed: -march=znver4 -mmmx -mpopcnt -msse -msse2 -msse3 -mssse3 -msse4.1 -msse4.2 -mavx -mavx2 -msse4a -mno-fma4 -mno-xop -mfma -mavx512f -mbmi -mbmi2 -maes -mpclmul -mavx512vl -mavx512bw -mavx512dq -mavx512cd -mavx512vbmi -mavx512ifma -mavx512vpopcntdq -mavx512vbmi2 -mgfni -mvpclmulqdq -mavx512vnni -mavx512bitalg -mavx512bf16 -mno-avx512vp2intersect -mno-3dnow -madx -mabm -mno-cldemote -mclflushopt -mclwb -mclzero -mcx16 -mno-enqcmd -mf16c -mfsgsbase -mfxsr -mno-hle -msahf -mno-lwp -mlzcnt -mmovbe -mno-movdir64b -mno-movdiri -mmwaitx -mno-pconfig -mpku -mprfchw -mno-ptwrite -mrdpid -mrdrnd -mrdseed -mno-rtm -mno-serialize -mno-sgx -msha -mshstk -mno-tbm -mno-tsxldtrk -mvaes -mno-waitpkg -mwbnoinvd -mxsave -mxsavec -mxsaveopt -mxsaves -mno-amx-tile -mno-amx-int8 -mno-amx-bf16 -mno-uintr -mno-hreset -mno-kl -mno-widekl -mno-avxvnni -mno-avx512fp16 -mno-avxifma -mno-avxvnniint8 -mno-avxneconvert -mno-cmpccxadd -mno-amx-fp16 -mno-prefetchi -mno-raoint -mno-amx-complex -mno-avxvnniint16 -mno-sm3 -mno-sha512 -mno-sm4 -mno-apxf -mno-usermsr -mno-avx10.2 -mno-amx-avx512 -mno-amx-tf32 -mno-amx-transpose -mno-amx-fp8 -mno-movrs -mno-amx-movrs --param=l1-cache-size=32 --param=l1-cache-line-size=64 --param=l2-cache-size=1024 -mtune=znver4 -mno-omit-leaf-frame-pointer -O3 -std=c++20 -fno-omit-frame-pointer -fopenmp -frandom-seed=mp0x07pblx
	.text
	.p2align 4
	.type	_Z11prefix_sumsiiiPKfPd._omp_fn.0, @function
_Z11prefix_sumsiiiPKfPd._omp_fn.0:
.LFB8768:
	.cfi_startproc
	pushq	%rbp	#
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp	#,
	.cfi_def_cfa_register 6
	pushq	%r15	#
	pushq	%r14	#
	pushq	%r13	#
	pushq	%r12	#
	pushq	%rbx	#
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	movq	%rdi, %rbx	# .omp_data_i, .omp_data_i
	subq	$40, %rsp	#,
	call	omp_get_num_threads@PLT	#
	movl	%eax, %r12d	# _18, _18
	call	omp_get_thread_num@PLT	#
	xorl	%edx, %edx	# tmp147
	movl	%eax, %esi	#, _19
	movl	$3, %eax	#, q.5_20
	idivl	%r12d	# _18
# is.cc:38: #pragma omp parallel for schedule(static)
	cmpl	%edx, %esi	# tmp147, _19
	leal	1(%rax), %ecx	#, tmp178
	cmovl	%ecx, %eax	# tmp178,, q.5_1
	movl	$0, %ecx	#, tmp180
	cmovl	%ecx, %edx	# tmp147,, tmp180, tt.6_2
	imull	%eax, %esi	# q.5_1, _23
	addl	%edx, %esi	# tt.6_2, _24
	leal	(%rax,%rsi), %r9d	#, _25
	cmpl	%r9d, %esi	# _25, _24
	jge	.L15	#,
	movl	16(%rbx), %r13d	# *.omp_data_i_12(D).ny, ny
	testl	%r13d, %r13d	# ny
	jle	.L15	#,
	movl	20(%rbx), %r10d	# *.omp_data_i_12(D).nx, nx
	testl	%r10d, %r10d	# nx
	jle	.L15	#,
	movq	(%rbx), %rdx	# *.omp_data_i_12(D).data, *.omp_data_i_12(D).data
	movslq	%esi, %rsi	# _24, ivtmp.75
	movq	8(%rbx), %r14	# *.omp_data_i_12(D).sum, sum
	movl	24(%rbx), %eax	# *.omp_data_i_12(D).stride, stride
	movl	%r13d, -60(%rbp)	# ny, %sfp
	movl	%r9d, %r11d	# _25, _25
	vxorps	%xmm2, %xmm2, %xmm2	# tmp184
	leaq	(%rdx,%rsi,4), %rdi	#, ivtmp.73
	movslq	%r10d, %rdx	# nx, _127
	leaq	(%rdx,%rdx,2), %r12	#, _126
	movq	%rdi, %r9	# ivtmp.73, ivtmp.73
	salq	$2, %r12	#, tmp159
	movq	%r12, -72(%rbp)	# tmp159, %sfp
	.p2align 4
	.p2align 3
.L6:
	leal	0(,%rsi,8), %ebx	#, ivtmp.66
# is.cc:40:         for (int y = 0; y < ny; y++) {
	movq	%rsi, %rcx	# ivtmp.75, ivtmp.75
	movl	%r11d, %edx	# _25, _25
	xorl	%esi, %esi	# y
	movq	%r9, %rdi	# ivtmp.73, ivtmp.73
	.p2align 4
	.p2align 3
.L7:
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	movl	%ebx, %r12d	# ivtmp.66, _51
	movq	%r9, %r11	# ivtmp.64, ivtmp.59
	movq	%r9, -56(%rbp)	# ivtmp.64, %sfp
	movq	%rdi, %r15	# ivtmp.73, ivtmp.73
	movq	%rcx, %r9	# ivtmp.75, ivtmp.75
	leal	1(%rsi), %edi	#, y
	movl	%r12d, %ecx	# _51, _51
# is.cc:41:             double row_sum = 0.0;
	vxorpd	%xmm1, %xmm1, %xmm1	# row_sum
	movq	%r11, %r12	# ivtmp.59, ivtmp.59
	addl	%eax, %ebx	# stride, ivtmp.66
	movl	%edx, %esi	# _25, _25
	xorl	%r11d, %r11d	# x
	.p2align 4
	.p2align 3
.L5:
# is.cc:45:                 double above = sum[index(c, x + 1, y, stride)];
	incl	%r11d	# x
# is.cc:43:                 const double v = data[input_index(c, x, y, nx)];
	vcvtss2sd	(%r12), %xmm2, %xmm0	# MEM[(const float *)_137], tmp184, tmp185
# is.cc:42:             for (int x = 0; x < nx; x++) {
	addq	$12, %r12	#, ivtmp.59
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	movl	%r11d, %edx	# x, _52
	sarl	$3, %edx	#, _52
# is.cc:44:                 row_sum += v;
	vaddsd	%xmm0, %xmm1, %xmm1	# v_33, row_sum, row_sum
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	(%rdx,%rdx,2), %r13d	#, _53
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	movl	%r11d, %edx	# x, _55
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	sall	$3, %r13d	#, tmp165
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	andl	$7, %edx	#, _55
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	(%rbx,%r13), %r8d	#, _47
	addl	%ecx, %r13d	# _51, _54
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	addl	%edx, %r13d	# _55, _56
	addl	%edx, %r8d	# _55, _48
# is.cc:45:                 double above = sum[index(c, x + 1, y, stride)];
	movslq	%r13d, %r13	# _56, _36
# is.cc:46:                 sum[index(c, x + 1, y + 1, stride)] = above + row_sum;
	movslq	%r8d, %r8	# _48, _43
# is.cc:46:                 sum[index(c, x + 1, y + 1, stride)] = above + row_sum;
	vaddsd	(%r14,%r13,8), %xmm1, %xmm0	# *_38, row_sum, _40
# is.cc:46:                 sum[index(c, x + 1, y + 1, stride)] = above + row_sum;
	vmovsd	%xmm0, (%r14,%r8,8)	# _40, *_45
# is.cc:42:             for (int x = 0; x < nx; x++) {
	cmpl	%r11d, %r10d	# x, nx
	jne	.L5	#,
# is.cc:40:         for (int y = 0; y < ny; y++) {
	movq	%r9, %rcx	# ivtmp.75, ivtmp.75
	movq	-56(%rbp), %r9	# %sfp, ivtmp.64
	movl	%esi, %edx	# _25, _25
	movl	%edi, %esi	# y, y
	addq	-72(%rbp), %r9	# %sfp, ivtmp.64
	movq	%r15, %rdi	# ivtmp.73, ivtmp.73
	cmpl	%esi, -60(%rbp)	# y, %sfp
	jne	.L7	#,
	leaq	1(%rcx), %rsi	#, ivtmp.75
	movl	%edx, %r11d	# _25, _25
	leaq	4(%rdi), %r9	#, ivtmp.73
	cmpl	%esi, %edx	# ivtmp.75, _25
	jg	.L6	#,
.L15:
# is.cc:38: #pragma omp parallel for schedule(static)
	addq	$40, %rsp	#,
	popq	%rbx	#
	popq	%r12	#
	popq	%r13	#
	popq	%r14	#
	popq	%r15	#
	popq	%rbp	#
	.cfi_def_cfa 7, 8
	ret	
	.cfi_endproc
.LFE8768:
	.size	_Z11prefix_sumsiiiPKfPd._omp_fn.0, .-_Z11prefix_sumsiiiPKfPd._omp_fn.0
	.p2align 4
	.type	_Z7segmentiiPKf._omp_fn.0, @function
_Z7segmentiiPKf._omp_fn.0:
.LFB8769:
	.cfi_startproc
	pushq	%rbp	#
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp	#,
	.cfi_def_cfa_register 6
	pushq	%r15	#
	pushq	%r14	#
	pushq	%r13	#
	pushq	%r12	#
	pushq	%rbx	#
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	movq	%rdi, %r15	# .omp_data_i, .omp_data_i
	andq	$-64, %rsp	#,
	subq	$896, %rsp	#,
# is.cc:185: #pragma omp parallel
	movl	32(%rdi), %r9d	# *.omp_data_i_38(D).ny, ny
	movq	%rdi, 88(%rsp)	# .omp_data_i, %sfp
	movl	%r9d, 380(%rsp)	# ny, %sfp
	call	omp_get_num_threads@PLT	#
	movl	%eax, %ebx	# _43, _43
	call	omp_get_thread_num@PLT	#
	movl	380(%rsp), %r9d	# %sfp, ny
	movl	%eax, %ecx	#, _44
	movl	%r9d, %eax	# ny, tmp681
	cltd
	idivl	%ebx	# _43
	cmpl	%edx, %ecx	# tmp682, _44
	leal	1(%rax), %esi	#, tmp1286
	cmovl	%esi, %eax	# tmp1286,, tmp681
	movl	%eax, %edi	# tmp681, q.19_26
	movl	$0, %eax	#, tmp1288
	cmovl	%eax, %edx	# tmp682,, tmp1288, tt.20_27
	movl	%ecx, %eax	# _44, _44
	imull	%edi, %eax	# q.19_26, _44
	addl	%edx, %eax	# tt.20_27, _49
	leal	(%rdi,%rax), %edx	#, _50
	cmpl	%edx, %eax	# _50, _49
	jge	.L20	#,
	leal	1(%rax), %r10d	#, hy
	cmpl	%r10d, %r9d	# hy, ny
	jl	.L58	#,
	movl	36(%r15), %eax	# *.omp_data_i_38(D).nx, nx
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4678:   return (__m512i) __builtin_ia32_paddd512_mask ((__v16si) __A,
	vmovdqa32	.LC4(%rip), %zmm14	#, tmp1309
# is.cc:185: #pragma omp parallel
	movq	8(%r15), %rsi	# *.omp_data_i_38(D).sum, sum
	movl	%r10d, %edx	# hy, _207
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vmovapd	.LC3(%rip), %zmm27	#, tmp1306
	vmovsd	.LC1(%rip), %xmm5	#, best_err
# is.cc:190:         int best_x1 = -1;
	movl	$-1, %ebx	#, best_x1
	vxorps	%xmm28, %xmm28, %xmm28	# tmp1321
# is.cc:191:         int best_y1 = -1;
	movl	$-1, %ecx	#, best_y1
	movl	%r10d, %r12d	# hy, hy
# is.cc:190:         int best_x1 = -1;
	vmovd	%ebx, %xmm8	# best_x1, best_x1
# is.cc:188:         int best_x0 = -1;
	vmovd	%ebx, %xmm9	# best_x0, best_x0
# is.cc:185: #pragma omp parallel
	movl	%eax, 380(%rsp)	# nx, %sfp
# is.cc:197:                 const int n_total = nx * ny;
	imull	%r9d, %eax	# ny, n_total
	movq	%rsi, 48(%rsp)	# sum, %sfp
	movl	%eax, 76(%rsp)	# n_total, %sfp
	leal	-1(%rdi,%r10), %eax	#, _274
	cmpl	%r9d, %eax	# ny, _274
	cmovg	%r9d, %eax	# _274,, ny, _274
	movl	%eax, %edi	# _274, _273
	movl	40(%r15), %eax	# *.omp_data_i_38(D).stride, _196
# is.cc:189:         int best_y0 = -1;
	movl	$-1, %r15d	#, best_y0
	movl	%edi, 44(%rsp)	# _273, %sfp
	imull	%eax, %edx	# _196, _207
	movl	%eax, %esi	# _196, _196
	leal	16(%rdx), %edi	#, ivtmp.156
.L41:
	leal	-8(%rdi), %r13d	#, ivtmp.149
	movl	$8, 324(%rsp)	#, %sfp
	movl	%edi, 40(%rsp)	# ivtmp.156, %sfp
	movl	%r15d, 100(%rsp)	# best_y0, %sfp
	movl	%r13d, 72(%rsp)	# ivtmp.149, %sfp
	movl	%ecx, 96(%rsp)	# best_y1, %sfp
	movq	48(%rsp), %r13	# %sfp, sum
# is.cc:195:             for (int y0 = 0; y0 + hy <= ny; ++y0) {
	xorl	%eax, %eax	# y0
	movl	%r12d, %edx	# hy, _523
	vmovapd	%xmm5, %xmm1	# best_err, best_err
	movl	$16, %r11d	#, ivtmp.147
.L22:
# is.cc:203:                 for (int hx = 0; hx <= nx; hx += 8) {
	movl	380(%rsp), %ecx	# %sfp,
	testl	%ecx, %ecx	#
	js	.L84	#,
	movl	324(%rsp), %ecx	# %sfp, ivtmp.150
	movl	$6, 124(%rsp)	#, %sfp
	movl	%eax, 32(%rsp)	# y0, %sfp
	leal	-16(%rdi), %ebx	#, _92
	movl	124(%rsp), %eax	# %sfp, ivtmp.134
	movslq	%ebx, %r10	# _92, _997
	movl	%ebx, 320(%rsp)	# _92, %sfp
# is.cc:201:                 __m512i min_bounds_v = _mm512_set1_epi32(-1);
	vpxord	%xmm20, %xmm20, %xmm20	# min_bounds_v
	leaq	0(%r13,%r10,8), %r10	#, ivtmp.111
	movl	%r9d, 36(%rsp)	# ny, %sfp
# is.cc:200:                     _mm512_set1_pd(std::numeric_limits<double>::infinity());
	vmovapd	.LC2(%rip), %zmm21	#, min_err_v
# is.cc:203:                 for (int hx = 0; hx <= nx; hx += 8) {
	movl	$7, 120(%rsp)	#, %sfp
	movq	%r10, 56(%rsp)	# ivtmp.111, %sfp
	movl	%r12d, 80(%rsp)	# hy, %sfp
	movl	%esi, 28(%rsp)	# _196, %sfp
# is.cc:201:                 __m512i min_bounds_v = _mm512_set1_epi32(-1);
	vpternlogd	$0xFF, %zmm20, %zmm20, %zmm20	# min_bounds_v
	movl	%edx, 16(%rsp)	# _523, %sfp
	movl	%edi, %r9d	# ivtmp.145, ivtmp.145
	vmovsd	%xmm1, 8(%rsp)	# best_err, %sfp
	leal	-8(%rcx), %r14d	#, _106
	vmovd	%xmm9, 24(%rsp)	# best_x0, %sfp
	movslq	%r14d, %rcx	# _106, _733
	movl	%r14d, %r10d	# _106, _106
	vmovd	%xmm8, 20(%rsp)	# best_x1, %sfp
	movl	72(%rsp), %r14d	# %sfp, ivtmp.149
	leaq	0(%r13,%rcx,8), %rbx	#, ivtmp.112
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4678:   return (__m512i) __builtin_ia32_paddd512_mask ((__v16si) __A,
	movl	$-21846, %ecx	#, tmp1300
	subl	$6, %eax	#, _61
	movq	%rbx, 64(%rsp)	# ivtmp.112, %sfp
	kmovw	%ecx, %k2	# tmp1300, tmp1300
	movl	%r11d, %ebx	# ivtmp.147, ivtmp.147
# is.cc:67:     for (int x0 = x_begin; x0 + hx <= x_end; x0 += 8) {
	cmpl	%eax, 380(%rsp)	# _61, %sfp
	jl	.L85	#,
.L80:
# is.cc:204:                     kernel(
	movq	88(%rsp), %rdi	# %sfp, .omp_data_i
# is.cc:33:     n = (n > 8) ? 8 : n;
	movl	$8, %edx	#, tmp1338
# is.cc:34:     return (__mmask8)((1u << n) - 1);
	movl	$1, %r11d	#, tmp1490
# is.cc:86:                 __m512d vn_inner = _mm512_mul_pd(
	vcvtsi2sdl	%eax, %xmm28, %xmm0	# _61, tmp1321, tmp1324
# is.cc:33:     n = (n > 8) ? 8 : n;
	cmpl	%edx, %eax	# tmp1338, _61
# is.cc:72:         __m512d vhy = _mm512_set1_pd((double)hy);
	vcvtsi2sdl	80(%rsp), %xmm28, %xmm12	# %sfp, tmp1321, tmp1322
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4028:     { __A, __A, __A, __A, __A, __A, __A, __A };
	vbroadcastsd	%xmm12, %zmm12	# tmp1322, pretmp_730
# is.cc:73:         __m512d vn_total = _mm512_set1_pd((double)n_total);
	vcvtsi2sdl	76(%rsp), %xmm28, %xmm11	# %sfp, tmp1321, tmp1323
# is.cc:33:     n = (n > 8) ? 8 : n;
	cmovbe	%eax, %edx	# _61,, n_351
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4028:     { __A, __A, __A, __A, __A, __A, __A, __A };
	vbroadcastsd	%xmm11, %zmm11	# tmp1323, pretmp_732
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13765:   return (__m512d) __builtin_ia32_subpd512_mask ((__v8df) __A,
	movq	56(%rsp), %r15	# %sfp, ivtmp.111
# is.cc:34:     return (__mmask8)((1u << n) - 1);
	shlx	%edx, %r11d, %edx	# n_351, tmp1490, _352
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4028:     { __A, __A, __A, __A, __A, __A, __A, __A };
	vbroadcastsd	%xmm0, %zmm17	# tmp1324, _623
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:15526:   return (__mmask8) __builtin_ia32_cmppd512_mask ((__v8df) __X,
	vxorpd	%xmm0, %xmm0, %xmm0	# tmp750
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vaddpd	%zmm27, %zmm17, %zmm17	# tmp1306, _623, _641
# is.cc:204:                     kernel(
	movq	16(%rdi), %rdi	# *.omp_data_i_38(D).sum_total, _70
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13818:   return (__m512d) ((__v8df)__A * (__v8df)__B);
	vmulpd	%zmm12, %zmm17, %zmm17	# pretmp_730, _641, _639
# is.cc:204:                     kernel(
	movq	%rdi, 352(%rsp)	# _70, %sfp
# is.cc:34:     return (__mmask8)((1u << n) - 1);
	leal	-1(%rdx), %edi	#, _354
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	%zmm17, %zmm11, %zmm29	# _639, pretmp_732, _637
# is.cc:34:     return (__mmask8)((1u << n) - 1);
	movb	%dil, 331(%rsp)	# _354, %sfp
	movl	124(%rsp), %edi	# %sfp, ivtmp.134
	vcmppd	$30, %zmm0, %zmm29, %k3	#, tmp750, _637, tmp748
	leal	-5(%rdi), %edx	#, _67
	movl	%edi, %eax	# ivtmp.134, ivtmp.134
	leal	-4(%rdi), %ecx	#, _68
	leal	2(%rdi), %esi	#, _58
# is.cc:86:                 __m512d vn_inner = _mm512_mul_pd(
	vcvtsi2sdl	%edx, %xmm28, %xmm1	# _67, tmp1321, tmp1325
	leal	-3(%rdi), %edi	#, _69
	vcvtsi2sdl	%ecx, %xmm28, %xmm15	# _68, tmp1321, tmp1326
	movl	%esi, 84(%rsp)	# _58, %sfp
	vcvtsi2sdl	%edi, %xmm28, %xmm13	# _69, tmp1321, tmp1327
	movl	%edi, 116(%rsp)	# _69, %sfp
	leal	-2(%rax), %edi	#, _71
	movl	%esi, %r12d	# _58, ivtmp.106
	movl	%edi, 112(%rsp)	# _71, %sfp
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4028:     { __A, __A, __A, __A, __A, __A, __A, __A };
	vbroadcastsd	%xmm1, %zmm16	# tmp1325, _693
# is.cc:86:                 __m512d vn_inner = _mm512_mul_pd(
	vcvtsi2sdl	%edi, %xmm28, %xmm1	# _71, tmp1321, tmp1328
	leal	-1(%rax), %edi	#, _85
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4028:     { __A, __A, __A, __A, __A, __A, __A, __A };
	vbroadcastsd	%xmm15, %zmm15	# tmp1326, _751
	vbroadcastsd	%xmm13, %zmm13	# tmp1327, _784
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vaddpd	%zmm27, %zmm16, %zmm16	# tmp1306, _693, _694
	vaddpd	%zmm27, %zmm15, %zmm15	# tmp1306, _751, _752
	movl	%edi, 108(%rsp)	# _85, %sfp
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4028:     { __A, __A, __A, __A, __A, __A, __A, __A };
	vbroadcastsd	%xmm1, %zmm1	# tmp1328, _864
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vaddpd	%zmm27, %zmm13, %zmm13	# tmp1306, _784, _783
	vaddpd	%zmm27, %zmm1, %zmm1	# tmp1306, _864, _863
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13818:   return (__m512d) ((__v8df)__A * (__v8df)__B);
	vmulpd	%zmm12, %zmm16, %zmm16	# pretmp_730, _694, _707
	vmulpd	%zmm12, %zmm15, %zmm15	# pretmp_730, _752, _750
	vmulpd	%zmm12, %zmm13, %zmm13	# pretmp_730, _783, _782
	vmulpd	%zmm12, %zmm1, %zmm31	# pretmp_730, _863, _862
# is.cc:86:                 __m512d vn_inner = _mm512_mul_pd(
	vcvtsi2sdl	%edi, %xmm28, %xmm1	# _85, tmp1321, tmp1329
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13765:   return (__m512d) __builtin_ia32_subpd512_mask ((__v8df) __A,
	xorl	%edi, %edi	# ivtmp.127
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	%zmm16, %zmm11, %zmm26	# _707, pretmp_732, _708
	vsubpd	%zmm15, %zmm11, %zmm25	# _750, pretmp_732, _749
	vsubpd	%zmm13, %zmm11, %zmm24	# _782, pretmp_732, _781
	vmovapd	%zmm13, 128(%rsp)	# _782, %sfp
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4028:     { __A, __A, __A, __A, __A, __A, __A, __A };
	vbroadcastsd	%xmm1, %zmm1	# tmp1329, _889
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	%zmm31, %zmm11, %zmm23	# _862, pretmp_732, _855
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:15526:   return (__mmask8) __builtin_ia32_cmppd512_mask ((__v8df) __X,
	vcmppd	$30, %zmm0, %zmm26, %k7	#, tmp750, _708, tmp755
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vaddpd	%zmm27, %zmm1, %zmm1	# tmp1306, _889, _888
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:15526:   return (__mmask8) __builtin_ia32_cmppd512_mask ((__v8df) __X,
	vcmppd	$30, %zmm0, %zmm25, %k6	#, tmp750, _749, tmp762
	vcmppd	$30, %zmm0, %zmm24, %k5	#, tmp750, _781, tmp769
	vcmppd	$30, %zmm0, %zmm23, %k4	#, tmp750, _855, tmp776
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13818:   return (__m512d) ((__v8df)__A * (__v8df)__B);
	vmulpd	%zmm12, %zmm1, %zmm2	# pretmp_730, _888, _887
# is.cc:86:                 __m512d vn_inner = _mm512_mul_pd(
	vcvtsi2sdl	%eax, %xmm28, %xmm1	# ivtmp.134, tmp1321, tmp1330
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13765:   return (__m512d) __builtin_ia32_subpd512_mask ((__v8df) __A,
	movq	64(%rsp), %rax	# %sfp, ivtmp.112
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4028:     { __A, __A, __A, __A, __A, __A, __A, __A };
	vbroadcastsd	%xmm1, %zmm1	# tmp1330, _937
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	%zmm2, %zmm11, %zmm22	# _887, pretmp_732, _886
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13818:   return (__m512d) ((__v8df)__A * (__v8df)__B);
	vmovapd	%zmm2, 192(%rsp)	# _887, %sfp
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vaddpd	%zmm27, %zmm1, %zmm1	# tmp1306, _937, _938
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13765:   return (__m512d) __builtin_ia32_subpd512_mask ((__v8df) __A,
	movq	%rax, 368(%rsp)	# ivtmp.112, %sfp
# is.cc:33:     n = (n > 8) ? 8 : n;
	movl	$8, %eax	#, tmp1339
	cmpl	%eax, %edx	# tmp1339, _67
	vcmppd	$30, %zmm0, %zmm22, %k0	#, tmp750, _886, tmp783
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13818:   return (__m512d) ((__v8df)__A * (__v8df)__B);
	vmulpd	%zmm12, %zmm1, %zmm30	# pretmp_730, _938, _945
# is.cc:86:                 __m512d vn_inner = _mm512_mul_pd(
	vcvtsi2sdl	120(%rsp), %xmm28, %xmm1	# %sfp, tmp1321, tmp1331
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4028:     { __A, __A, __A, __A, __A, __A, __A, __A };
	vbroadcastsd	%xmm1, %zmm1	# tmp1331, _372
# is.cc:33:     n = (n > 8) ? 8 : n;
	cmovbe	%edx, %eax	# _67,, n_382
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vaddpd	%zmm27, %zmm1, %zmm1	# tmp1306, _372, _373
# is.cc:34:     return (__mmask8)((1u << n) - 1);
	shlx	%eax, %r11d, %eax	# n_382, tmp1518, _383
# is.cc:34:     return (__mmask8)((1u << n) - 1);
	decl	%eax	# _385
	movb	%al, 328(%rsp)	# _385, %sfp
# is.cc:33:     n = (n > 8) ? 8 : n;
	movl	$8, %eax	#, tmp1340
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	%zmm30, %zmm11, %zmm19	# _945, pretmp_732, _944
# is.cc:33:     n = (n > 8) ? 8 : n;
	cmpl	%eax, %ecx	# tmp1340, _68
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13818:   return (__m512d) ((__v8df)__A * (__v8df)__B);
	vmulpd	%zmm12, %zmm1, %zmm2	# pretmp_730, _373, _374
# is.cc:33:     n = (n > 8) ? 8 : n;
	cmovbe	%ecx, %eax	# _68,, n_413
# is.cc:34:     return (__mmask8)((1u << n) - 1);
	shlx	%eax, %r11d, %eax	# n_413, tmp1520, _414
# is.cc:34:     return (__mmask8)((1u << n) - 1);
	decl	%eax	# _416
	movl	%r14d, %r11d	# ivtmp.149, ivtmp.149
	movl	%r9d, %r14d	# ivtmp.145, ivtmp.145
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:15526:   return (__mmask8) __builtin_ia32_cmppd512_mask ((__v8df) __X,
	vcmppd	$30, %zmm0, %zmm19, %k1	#, tmp750, _944, tmp790
# is.cc:34:     return (__mmask8)((1u << n) - 1);
	movb	%al, 107(%rsp)	# _416, %sfp
	movl	%r10d, %r9d	# _106, _106
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	%zmm2, %zmm11, %zmm18	# _374, pretmp_732, _375
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13818:   return (__m512d) ((__v8df)__A * (__v8df)__B);
	vmovapd	%zmm2, 256(%rsp)	# _374, %sfp
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:15526:   return (__mmask8) __builtin_ia32_cmppd512_mask ((__v8df) __X,
	kmovb	%k1, 330(%rsp)	# tmp790, %sfp
	vcmppd	$30, %zmm0, %zmm18, %k1	#, tmp750, _375, tmp797
	kmovb	%k1, 329(%rsp)	# tmp797, %sfp
	.p2align 4
	.p2align 3
.L52:
	movl	%edi, %eax	# ivtmp.127, x0
	leal	-8(%r12), %ecx	#, ivtmp.101
	negl	%eax	# x0
	movl	%ecx, 376(%rsp)	# ivtmp.101, %sfp
	vmovd	%eax, %xmm13	# x0, x0
# is.cc:68:         asm("# LOOP BEGIN");
#APP
# 68 "is.cc" 1
	# LOOP BEGIN
# 0 "" 2
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
#NO_APP
	movq	368(%rsp), %rax	# %sfp, ivtmp.112
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4028:     { __A, __A, __A, __A, __A, __A, __A, __A };
	movq	352(%rsp), %rsi	# %sfp, _70
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vmovapd	(%r15), %zmm5	# MEM[(__m512d * {ref-all})_543], MEM[(__m512d * {ref-all})_543]
# is.cc:75:             err[k] = _mm512_setzero_pd();
	vxorpd	%xmm0, %xmm0, %xmm0	# tmp801
	vmovapd	64(%r15), %zmm4	# MEM[(__m512d * {ref-all})_543 + 64B], D__lsm0.88
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:15526:   return (__mmask8) __builtin_ia32_cmppd512_mask ((__v8df) __X,
	movl	%r14d, 360(%rsp)	# ivtmp.145, %sfp
	movl	324(%rsp), %r10d	# %sfp, ivtmp.150
# is.cc:75:             err[k] = _mm512_setzero_pd();
	vmovapd	%zmm0, 384(%rsp)	# tmp801, err[0]
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:15526:   return (__mmask8) __builtin_ia32_cmppd512_mask ((__v8df) __X,
	movl	%ebx, 348(%rsp)	# ivtmp.147, %sfp
	leaq	384(%rsp), %r8	#, ivtmp.103
	vmovapd	%zmm0, %zmm6	#, tmp836
	movq	%r13, %rbx	# sum, sum
# is.cc:75:             err[k] = _mm512_setzero_pd();
	vmovapd	%zmm0, 448(%rsp)	# tmp801, err[1]
	vmovapd	%zmm0, 512(%rsp)	# tmp801, err[2]
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	(%rax), %zmm5, %zmm5	# MEM[(__m512d * {ref-all})_512], MEM[(__m512d * {ref-all})_543], _114
	vsubpd	64(%rax), %zmm4, %zmm4	# MEM[(__m512d * {ref-all})_512 + 64B], D__lsm0.88, _500
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4028:     { __A, __A, __A, __A, __A, __A, __A, __A };
	vbroadcastsd	(%rsi), %zmm8	# MEM[(double *)_70], _149
# is.cc:75:             err[k] = _mm512_setzero_pd();
	vmovapd	%zmm0, 576(%rsp)	# tmp801, err[3]
	vbroadcastsd	8(%rsi), %zmm7	# MEM[(double *)_70 + 8B], _551
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:15526:   return (__mmask8) __builtin_ia32_cmppd512_mask ((__v8df) __X,
	movl	320(%rsp), %esi	# %sfp, _92
# is.cc:75:             err[k] = _mm512_setzero_pd();
	vmovapd	%zmm0, 640(%rsp)	# tmp801, err[4]
	vmovapd	%zmm0, 704(%rsp)	# tmp801, err[5]
	vmovapd	%zmm0, 768(%rsp)	# tmp801, err[6]
	vmovapd	%zmm0, 832(%rsp)	# tmp801, err[7]
	.p2align 4
	.p2align 3
.L44:
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	movl	%ecx, %eax	# ivtmp.101, _118
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	movl	%ecx, %edx	# ivtmp.101, _121
# is.cc:81:             for (int k = 0; k < 8; k++) {
	addq	$64, %r8	#, ivtmp.103
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	sarl	$3, %eax	#, _118
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	(%rax,%rax,2), %eax	#, _119
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	andl	$7, %edx	#, _121
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	sall	$3, %eax	#, tmp815
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	(%rsi,%rax), %r13d	#, _120
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	addl	%edx, %r13d	# _121, _122
# is.cc:82:                 double br = sum[index(c, x1 + k, y1, stride)];
	movslq	%r13d, %r14	# _122, _123
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	(%r9,%rax), %r13d	#, _127
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	addl	%edx, %r13d	# _121, _128
# is.cc:84:                 __m512d right = _mm512_set1_pd(br - tr);
	vmovsd	(%rbx,%r14,8), %xmm1	# *_125, *_125
# is.cc:83:                 double tr = sum[index(c, x1 + k, y0, stride)];
	movslq	%r13d, %r13	# _128, _129
# is.cc:84:                 __m512d right = _mm512_set1_pd(br - tr);
	vsubsd	(%rbx,%r13,8), %xmm1, %xmm1	# *_131, *_125, _133
# is.cc:88:                     _mm512_sub_pd(_mm512_set1_pd((double)(hx + k)), lane_idx)
	leal	(%rdi,%rcx), %r13d	#, _666
# is.cc:81:             for (int k = 0; k < 8; k++) {
	incl	%ecx	# ivtmp.101
# is.cc:86:                 __m512d vn_inner = _mm512_mul_pd(
	vcvtsi2sdl	%r13d, %xmm28, %xmm0	# _666, tmp1321, tmp1332
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	(%r11,%rax), %r13d	#, _521
	addl	%r10d, %eax	# ivtmp.150, _600
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	addl	%edx, %r13d	# _121, _582
	addl	%edx, %eax	# _121, _598
# is.cc:82:                 double br = sum[index(c, x1 + k, y1, stride)];
	movslq	%r13d, %r13	# _582, _583
# is.cc:83:                 double tr = sum[index(c, x1 + k, y0, stride)];
	cltq
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4028:     { __A, __A, __A, __A, __A, __A, __A, __A };
	vbroadcastsd	%xmm0, %zmm0	# tmp1332, _138
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vaddpd	%zmm27, %zmm0, %zmm0	# tmp1306, _138, _139
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4028:     { __A, __A, __A, __A, __A, __A, __A, __A };
	vbroadcastsd	%xmm1, %zmm1	# _133, _134
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13818:   return (__m512d) ((__v8df)__A * (__v8df)__B);
	vmulpd	%zmm12, %zmm0, %zmm0	# pretmp_730, _139, _140
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	%zmm5, %zmm1, %zmm1	# _114, _134, _135
	vsubpd	%zmm0, %zmm11, %zmm3	# _140, pretmp_732, _141
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13878:   return (__m512d) ((__v8df)__M / (__v8df)__V);
	vdivpd	%zmm0, %zmm1, %zmm9	# _140, _135, _143
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:15526:   return (__mmask8) __builtin_ia32_cmppd512_mask ((__v8df) __X,
	vcmppd	$30, %zmm6, %zmm3, %k1	#, tmp836, _141, tmp834
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:14500:   return (__m512d) __builtin_ia32_vfnmaddpd512_mask ((__v8df) __A,
	vfnmadd213pd	-64(%r8), %zmm1, %zmm9	# MEM[(vector(8) double * {ref-all})_660], _135, tmp828
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	%zmm1, %zmm8, %zmm1	# _135, _149, _150
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13818:   return (__m512d) ((__v8df)__A * (__v8df)__B);
	vmulpd	%zmm1, %zmm1, %zmm1	# _150, _150, _152
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13878:   return (__m512d) ((__v8df)__M / (__v8df)__V);
	vdivpd	%zmm3, %zmm1, %zmm1	# _141, _152, _153
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13765:   return (__m512d) __builtin_ia32_subpd512_mask ((__v8df) __A,
	vsubpd	%zmm1, %zmm9, %zmm9{%k1}	# _153, tmp828, tmp838, tmp834, tmp828
# is.cc:84:                 __m512d right = _mm512_set1_pd(br - tr);
	vmovsd	(%rbx,%r13,8), %xmm1	# *_602, *_602
	vsubsd	(%rbx,%rax,8), %xmm1, %xmm1	# *_593, *_602, _589
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4028:     { __A, __A, __A, __A, __A, __A, __A, __A };
	vbroadcastsd	%xmm1, %zmm1	# _589, _588
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	%zmm4, %zmm1, %zmm1	# _500, _588, _616
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13878:   return (__m512d) ((__v8df)__M / (__v8df)__V);
	vdivpd	%zmm0, %zmm1, %zmm0	# _140, _616, _605
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:14500:   return (__m512d) __builtin_ia32_vfnmaddpd512_mask ((__v8df) __A,
	vfnmadd132pd	%zmm1, %zmm9, %zmm0	# _616, tmp838, tmp854
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	%zmm1, %zmm7, %zmm1	# _616, _551, _627
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13818:   return (__m512d) ((__v8df)__A * (__v8df)__B);
	vmulpd	%zmm1, %zmm1, %zmm1	# _627, _627, _625
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13878:   return (__m512d) ((__v8df)__M / (__v8df)__V);
	vdivpd	%zmm3, %zmm1, %zmm1	# _141, _625, _624
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13765:   return (__m512d) __builtin_ia32_subpd512_mask ((__v8df) __A,
	vsubpd	%zmm1, %zmm0, %zmm0{%k1}	# _624, tmp854, tmp861, tmp834, tmp854
# is.cc:105:                 err[k] =
	vmovapd	%zmm0, -64(%r8)	# tmp861, MEM[(vector(8) double * {ref-all})_660]
# is.cc:81:             for (int k = 0; k < 8; k++) {
	cmpl	%ecx, %r12d	# ivtmp.101, ivtmp.106
	jne	.L44	#,
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	movl	376(%rsp), %edx	# %sfp, _556
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	movq	%rbx, %r13	# sum, sum
	movl	360(%rsp), %r14d	# %sfp, ivtmp.145
	movl	348(%rsp), %ebx	# %sfp, ivtmp.147
	movq	368(%rsp), %rax	# %sfp, ivtmp.112
	vmovapd	128(%r15), %zmm3	# MEM[(__m512d * {ref-all})_543 + 128B], MEM[(__m512d * {ref-all})_543 + 128B]
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13765:   return (__m512d) __builtin_ia32_subpd512_mask ((__v8df) __A,
	kmovb	%k0, %k1	# tmp783, tmp783
# is.cc:82:                 double br = sum[index(c, x1 + k, y1, stride)];
	leal	-1(%r12), %r8d	#, _324
# is.cc:110:         __m512i packed = _mm512_setr_epi32(
	movl	$6, %esi	#, tmp1087
	movl	$2, %r10d	#, tmp1079
	subl	%edi, %esi	# ivtmp.127, _13
	subl	%edi, %r10d	# ivtmp.127, tmp1079
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	(%rdx,%rdx,2), %edx	#, _435
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	(%r14,%rdx), %ecx	#, _645
	addl	%ebx, %edx	# ivtmp.147, _527
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	128(%rax), %zmm3, %zmm3	# MEM[(__m512d * {ref-all})_512 + 128B], MEM[(__m512d * {ref-all})_543 + 128B], _310
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4028:     { __A, __A, __A, __A, __A, __A, __A, __A };
	movq	352(%rsp), %rax	# %sfp, _70
# is.cc:82:                 double br = sum[index(c, x1 + k, y1, stride)];
	movslq	%ecx, %rcx	# _645, _968
# is.cc:83:                 double tr = sum[index(c, x1 + k, y0, stride)];
	movslq	%edx, %rdx	# _527, _562
# is.cc:84:                 __m512d right = _mm512_set1_pd(br - tr);
	vmovsd	0(%r13,%rcx,8), %xmm0	# *_531, *_531
	vsubsd	0(%r13,%rdx,8), %xmm0, %xmm0	# *_613, *_531, _610
# is.cc:82:                 double br = sum[index(c, x1 + k, y1, stride)];
	leal	-7(%r12), %edx	#, _86
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	sarl	$3, %edx	#, _680
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4028:     { __A, __A, __A, __A, __A, __A, __A, __A };
	vbroadcastsd	16(%rax), %zmm1	# MEM[(double *)_70 + 16B], tmp869
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	(%rdx,%rdx,2), %edx	#, _679
# is.cc:82:                 double br = sum[index(c, x1 + k, y1, stride)];
	leal	-6(%r12), %eax	#, _717
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	sall	$3, %edx	#, tmp897
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	1(%r14,%rdx), %ecx	#, _675
	leal	1(%rbx,%rdx), %edx	#, _690
# is.cc:82:                 double br = sum[index(c, x1 + k, y1, stride)];
	movl	%eax, 348(%rsp)	# _717, %sfp
# is.cc:82:                 double br = sum[index(c, x1 + k, y1, stride)];
	movslq	%ecx, %rcx	# _675, _673
# is.cc:83:                 double tr = sum[index(c, x1 + k, y0, stride)];
	movslq	%edx, %rdx	# _690, _689
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4028:     { __A, __A, __A, __A, __A, __A, __A, __A };
	vbroadcastsd	%xmm0, %zmm0	# _610, _609
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	%zmm3, %zmm0, %zmm0	# _310, _609, _608
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	sarl	$3, %eax	#, _716
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13878:   return (__m512d) ((__v8df)__M / (__v8df)__V);
	vdivpd	%zmm17, %zmm0, %zmm2	# _639, _608, _633
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:14500:   return (__m512d) __builtin_ia32_vfnmaddpd512_mask ((__v8df) __A,
	vfnmadd213pd	384(%rsp), %zmm0, %zmm2	# err[0], _608, tmp879
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	%zmm0, %zmm1, %zmm0	# _608, tmp869, _629
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13818:   return (__m512d) ((__v8df)__A * (__v8df)__B);
	vmulpd	%zmm0, %zmm0, %zmm0	# _629, _629, _665
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13878:   return (__m512d) ((__v8df)__M / (__v8df)__V);
	vdivpd	%zmm29, %zmm0, %zmm0	# _637, _665, _663
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13765:   return (__m512d) __builtin_ia32_subpd512_mask ((__v8df) __A,
	vsubpd	%zmm0, %zmm2, %zmm2{%k3}	# _663, tmp879, tmp885, tmp748, tmp879
# is.cc:84:                 __m512d right = _mm512_set1_pd(br - tr);
	vmovsd	0(%r13,%rcx,8), %xmm0	# *_669, *_669
	vsubsd	0(%r13,%rdx,8), %xmm0, %xmm0	# *_687, *_669, _685
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	(%rax,%rax,2), %edx	#, _715
	sall	$3, %edx	#, tmp923
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	2(%r14,%rdx), %ecx	#, _712
	leal	2(%rbx,%rdx), %edx	#, _738
# is.cc:82:                 double br = sum[index(c, x1 + k, y1, stride)];
	leal	-5(%r12), %eax	#, _757
# is.cc:105:                 err[k] =
	vmovapd	%zmm2, 384(%rsp)	# tmp885, err[0]
# is.cc:82:                 double br = sum[index(c, x1 + k, y1, stride)];
	movslq	%ecx, %rcx	# _712, _711
# is.cc:83:                 double tr = sum[index(c, x1 + k, y0, stride)];
	movslq	%edx, %rdx	# _738, _737
# is.cc:82:                 double br = sum[index(c, x1 + k, y1, stride)];
	movl	%eax, 344(%rsp)	# _757, %sfp
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	sarl	$3, %eax	#, _756
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4028:     { __A, __A, __A, __A, __A, __A, __A, __A };
	vbroadcastsd	%xmm0, %zmm0	# _685, _684
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	%zmm3, %zmm0, %zmm0	# _310, _684, _683
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13878:   return (__m512d) ((__v8df)__M / (__v8df)__V);
	vdivpd	%zmm16, %zmm0, %zmm10	# _707, _683, _705
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:14500:   return (__m512d) __builtin_ia32_vfnmaddpd512_mask ((__v8df) __A,
	vfnmadd213pd	448(%rsp), %zmm0, %zmm10	# err[1], _683, tmp906
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	%zmm0, %zmm1, %zmm0	# _683, tmp869, _703
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13818:   return (__m512d) ((__v8df)__A * (__v8df)__B);
	vmulpd	%zmm0, %zmm0, %zmm0	# _703, _703, _701
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13878:   return (__m512d) ((__v8df)__M / (__v8df)__V);
	vdivpd	%zmm26, %zmm0, %zmm0	# _708, _701, _700
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13765:   return (__m512d) __builtin_ia32_subpd512_mask ((__v8df) __A,
	vsubpd	%zmm0, %zmm10, %zmm10{%k7}	# _700, tmp906, _698, tmp755, tmp906
# is.cc:84:                 __m512d right = _mm512_set1_pd(br - tr);
	vmovsd	0(%r13,%rcx,8), %xmm0	# *_709, *_709
	vsubsd	0(%r13,%rdx,8), %xmm0, %xmm0	# *_727, *_709, _725
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	(%rax,%rax,2), %edx	#, _755
	sall	$3, %edx	#, tmp949
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	3(%r14,%rdx), %ecx	#, _775
	leal	3(%rbx,%rdx), %edx	#, _770
# is.cc:82:                 double br = sum[index(c, x1 + k, y1, stride)];
	leal	-4(%r12), %eax	#, _801
# is.cc:105:                 err[k] =
	vmovapd	%zmm10, 448(%rsp)	# _698, err[1]
# is.cc:82:                 double br = sum[index(c, x1 + k, y1, stride)];
	movslq	%ecx, %rcx	# _775, _776
# is.cc:83:                 double tr = sum[index(c, x1 + k, y0, stride)];
	movslq	%edx, %rdx	# _770, _769
# is.cc:82:                 double br = sum[index(c, x1 + k, y1, stride)];
	movl	%eax, 340(%rsp)	# _801, %sfp
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	sarl	$3, %eax	#, _800
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4028:     { __A, __A, __A, __A, __A, __A, __A, __A };
	vbroadcastsd	%xmm0, %zmm0	# _725, _724
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	%zmm3, %zmm0, %zmm0	# _310, _724, _723
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13878:   return (__m512d) ((__v8df)__M / (__v8df)__V);
	vdivpd	%zmm15, %zmm0, %zmm9	# _750, _723, _747
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:14500:   return (__m512d) __builtin_ia32_vfnmaddpd512_mask ((__v8df) __A,
	vfnmadd213pd	512(%rsp), %zmm0, %zmm9	# err[2], _723, tmp932
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	%zmm0, %zmm1, %zmm0	# _723, tmp869, _745
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13818:   return (__m512d) ((__v8df)__A * (__v8df)__B);
	vmulpd	%zmm0, %zmm0, %zmm0	# _745, _745, _743
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13878:   return (__m512d) ((__v8df)__M / (__v8df)__V);
	vdivpd	%zmm25, %zmm0, %zmm0	# _749, _743, _742
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13765:   return (__m512d) __builtin_ia32_subpd512_mask ((__v8df) __A,
	vsubpd	%zmm0, %zmm9, %zmm9{%k6}	# _742, tmp932, _763, tmp762, tmp932
# is.cc:84:                 __m512d right = _mm512_set1_pd(br - tr);
	vmovsd	0(%r13,%rcx,8), %xmm0	# *_773, *_773
	vsubsd	0(%r13,%rdx,8), %xmm0, %xmm0	# *_767, *_773, _765
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	(%rax,%rax,2), %edx	#, _799
	sall	$3, %edx	#, tmp975
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	4(%r14,%rdx), %ecx	#, _796
	leal	4(%rbx,%rdx), %edx	#, _790
# is.cc:82:                 double br = sum[index(c, x1 + k, y1, stride)];
	leal	-3(%r12), %eax	#, _839
# is.cc:105:                 err[k] =
	vmovapd	%zmm9, 512(%rsp)	# _763, err[2]
# is.cc:82:                 double br = sum[index(c, x1 + k, y1, stride)];
	movslq	%ecx, %rcx	# _796, _795
# is.cc:83:                 double tr = sum[index(c, x1 + k, y0, stride)];
	movslq	%edx, %rdx	# _790, _789
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4028:     { __A, __A, __A, __A, __A, __A, __A, __A };
	vbroadcastsd	%xmm0, %zmm0	# _765, _787
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	%zmm3, %zmm0, %zmm0	# _310, _787, _788
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13878:   return (__m512d) ((__v8df)__M / (__v8df)__V);
	vdivpd	128(%rsp), %zmm0, %zmm8	# %sfp, _788, _779
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:14500:   return (__m512d) __builtin_ia32_vfnmaddpd512_mask ((__v8df) __A,
	vfnmadd213pd	576(%rsp), %zmm0, %zmm8	# err[3], _788, tmp958
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	%zmm0, %zmm1, %zmm0	# _788, tmp869, _777
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13818:   return (__m512d) ((__v8df)__A * (__v8df)__B);
	vmulpd	%zmm0, %zmm0, %zmm0	# _777, _777, _817
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13878:   return (__m512d) ((__v8df)__M / (__v8df)__V);
	vdivpd	%zmm24, %zmm0, %zmm0	# _781, _817, _816
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13765:   return (__m512d) __builtin_ia32_subpd512_mask ((__v8df) __A,
	vsubpd	%zmm0, %zmm8, %zmm8{%k5}	# _816, tmp958, _814, tmp769, tmp958
# is.cc:84:                 __m512d right = _mm512_set1_pd(br - tr);
	vmovsd	0(%r13,%rcx,8), %xmm0	# *_793, *_793
	vsubsd	0(%r13,%rdx,8), %xmm0, %xmm0	# *_819, *_793, _870
# is.cc:105:                 err[k] =
	vmovapd	%zmm8, 576(%rsp)	# _814, err[3]
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4028:     { __A, __A, __A, __A, __A, __A, __A, __A };
	vbroadcastsd	%xmm0, %zmm0	# _870, _868
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	%zmm3, %zmm0, %zmm0	# _310, _868, _867
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13878:   return (__m512d) ((__v8df)__M / (__v8df)__V);
	vdivpd	%zmm31, %zmm0, %zmm7	# _862, _867, _853
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:14500:   return (__m512d) __builtin_ia32_vfnmaddpd512_mask ((__v8df) __A,
	vfnmadd213pd	640(%rsp), %zmm0, %zmm7	# err[4], _867, tmp984
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	%zmm0, %zmm1, %zmm0	# _867, tmp869, _851
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13818:   return (__m512d) ((__v8df)__A * (__v8df)__B);
	vmulpd	%zmm0, %zmm0, %zmm0	# _851, _851, _849
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13878:   return (__m512d) ((__v8df)__M / (__v8df)__V);
	vdivpd	%zmm23, %zmm0, %zmm0	# _855, _849, _848
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13765:   return (__m512d) __builtin_ia32_subpd512_mask ((__v8df) __A,
	vsubpd	%zmm0, %zmm7, %zmm7{%k4}	# _848, tmp984, _846, tmp776, tmp984
# is.cc:105:                 err[k] =
	vmovapd	%zmm7, 640(%rsp)	# _846, err[4]
# is.cc:82:                 double br = sum[index(c, x1 + k, y1, stride)];
	movl	%eax, 336(%rsp)	# _839, %sfp
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	sarl	$3, %eax	#, _838
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	(%rax,%rax,2), %edx	#, _831
# is.cc:82:                 double br = sum[index(c, x1 + k, y1, stride)];
	leal	-2(%r12), %eax	#, _912
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	sall	$3, %edx	#, tmp1001
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	5(%r14,%rdx), %ecx	#, _828
	leal	5(%rbx,%rdx), %edx	#, _822
# is.cc:82:                 double br = sum[index(c, x1 + k, y1, stride)];
	movl	%eax, 332(%rsp)	# _912, %sfp
# is.cc:82:                 double br = sum[index(c, x1 + k, y1, stride)];
	movslq	%ecx, %rcx	# _828, _827
# is.cc:83:                 double tr = sum[index(c, x1 + k, y0, stride)];
	movslq	%edx, %rdx	# _822, _821
# is.cc:84:                 __m512d right = _mm512_set1_pd(br - tr);
	vmovsd	0(%r13,%rcx,8), %xmm0	# *_825, *_825
	vsubsd	0(%r13,%rdx,8), %xmm0, %xmm0	# *_897, *_825, _894
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	sarl	$3, %eax	#, _911
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	(%rax,%rax,2), %edx	#, _910
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	movl	%r8d, %eax	# _324, _325
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	sall	$3, %edx	#, tmp1027
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	6(%r14,%rdx), %ecx	#, _901
	leal	6(%rbx,%rdx), %edx	#, _926
# is.cc:82:                 double br = sum[index(c, x1 + k, y1, stride)];
	movslq	%ecx, %rcx	# _901, _900
# is.cc:83:                 double tr = sum[index(c, x1 + k, y0, stride)];
	movslq	%edx, %rdx	# _926, _925
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4028:     { __A, __A, __A, __A, __A, __A, __A, __A };
	vbroadcastsd	%xmm0, %zmm0	# _894, _893
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	%zmm3, %zmm0, %zmm0	# _310, _893, _892
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13878:   return (__m512d) ((__v8df)__M / (__v8df)__V);
	vdivpd	192(%rsp), %zmm0, %zmm6	# %sfp, _892, _878
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	sarl	$3, %eax	#, _325
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:14500:   return (__m512d) __builtin_ia32_vfnmaddpd512_mask ((__v8df) __A,
	vfnmadd213pd	704(%rsp), %zmm0, %zmm6	# err[5], _892, tmp1010
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	%zmm0, %zmm1, %zmm0	# _892, tmp869, _876
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13818:   return (__m512d) ((__v8df)__A * (__v8df)__B);
	vmulpd	%zmm0, %zmm0, %zmm0	# _876, _876, _874
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13878:   return (__m512d) ((__v8df)__M / (__v8df)__V);
	vdivpd	%zmm22, %zmm0, %zmm0	# _886, _874, _873
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13765:   return (__m512d) __builtin_ia32_subpd512_mask ((__v8df) __A,
	vsubpd	%zmm0, %zmm6, %zmm6{%k1}	# _873, tmp1010, _871, tmp783, tmp1010
# is.cc:84:                 __m512d right = _mm512_set1_pd(br - tr);
	vmovsd	0(%r13,%rcx,8), %xmm0	# *_898, *_898
	vsubsd	0(%r13,%rdx,8), %xmm0, %xmm0	# *_923, *_898, _921
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	(%rax,%rax,2), %edx	#, _326
	sall	$3, %edx	#, tmp1053
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13765:   return (__m512d) __builtin_ia32_subpd512_mask ((__v8df) __A,
	kmovb	330(%rsp), %k1	# %sfp, tmp790
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	7(%r14,%rdx), %ecx	#, _331
	leal	7(%rbx,%rdx), %edx	#, _340
# is.cc:110:         __m512i packed = _mm512_setr_epi32(
	movl	$1, %eax	#, _905
# is.cc:105:                 err[k] =
	vmovapd	%zmm6, 704(%rsp)	# _871, err[5]
# is.cc:82:                 double br = sum[index(c, x1 + k, y1, stride)];
	movslq	%ecx, %rcx	# _331, _332
# is.cc:83:                 double tr = sum[index(c, x1 + k, y0, stride)];
	movslq	%edx, %rdx	# _340, _341
# is.cc:110:         __m512i packed = _mm512_setr_epi32(
	subl	%edi, %eax	# ivtmp.127, _905
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4028:     { __A, __A, __A, __A, __A, __A, __A, __A };
	vbroadcastsd	%xmm0, %zmm0	# _921, _920
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	%zmm3, %zmm0, %zmm0	# _310, _920, _919
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13878:   return (__m512d) ((__v8df)__M / (__v8df)__V);
	vdivpd	%zmm30, %zmm0, %zmm5	# _945, _919, _942
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:14500:   return (__m512d) __builtin_ia32_vfnmaddpd512_mask ((__v8df) __A,
	vfnmadd213pd	768(%rsp), %zmm0, %zmm5	# err[6], _919, tmp1036
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	%zmm0, %zmm1, %zmm0	# _919, tmp869, _940
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13818:   return (__m512d) ((__v8df)__A * (__v8df)__B);
	vmulpd	%zmm0, %zmm0, %zmm0	# _940, _940, _946
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13878:   return (__m512d) ((__v8df)__M / (__v8df)__V);
	vdivpd	%zmm19, %zmm0, %zmm0	# _944, _946, _947
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13765:   return (__m512d) __builtin_ia32_subpd512_mask ((__v8df) __A,
	vsubpd	%zmm0, %zmm5, %zmm5{%k1}	# _947, tmp1036, _949, tmp790, tmp1036
# is.cc:84:                 __m512d right = _mm512_set1_pd(br - tr);
	vmovsd	0(%r13,%rcx,8), %xmm0	# *_328, *_328
	vsubsd	0(%r13,%rdx,8), %xmm0, %xmm0	# *_344, *_328, _348
# is.cc:110:         __m512i packed = _mm512_setr_epi32(
	movl	$7, %edx	#, tmp1089
	subl	%edi, %edx	# ivtmp.127, _15
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13765:   return (__m512d) __builtin_ia32_subpd512_mask ((__v8df) __A,
	kmovb	329(%rsp), %k1	# %sfp, tmp797
# is.cc:110:         __m512i packed = _mm512_setr_epi32(
	movl	$3, %ecx	#, tmp1081
	subl	%edi, %ecx	# ivtmp.127, tmp1081
	movl	%ecx, 360(%rsp)	# tmp1081, %sfp
	movl	$4, %ecx	#, tmp1083
# is.cc:105:                 err[k] =
	vmovapd	%zmm5, 768(%rsp)	# _949, err[6]
# is.cc:110:         __m512i packed = _mm512_setr_epi32(
	subl	%edi, %ecx	# ivtmp.127, tmp1083
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4028:     { __A, __A, __A, __A, __A, __A, __A, __A };
	vbroadcastsd	%xmm0, %zmm0	# _348, _349
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	%zmm3, %zmm0, %zmm0	# _310, _349, _355
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13878:   return (__m512d) ((__v8df)__M / (__v8df)__V);
	vdivpd	256(%rsp), %zmm0, %zmm4	# %sfp, _355, _379
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:3871:   return __extension__ (__m512i)(__v16si)
	vmovd	%edx, %xmm3	# _15, _15
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:14500:   return (__m512d) __builtin_ia32_vfnmaddpd512_mask ((__v8df) __A,
	vfnmadd213pd	832(%rsp), %zmm0, %zmm4	# err[7], _355, tmp1062
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	%zmm0, %zmm1, %zmm0	# _355, tmp869, _397
# is.cc:110:         __m512i packed = _mm512_setr_epi32(
	vmovd	%ecx, %xmm1	# tmp1083, _7
	movl	$5, %ecx	#, tmp1085
	subl	%edi, %ecx	# ivtmp.127, _10
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:3871:   return __extension__ (__m512i)(__v16si)
	vpinsrd	$1, 376(%rsp), %xmm1, %xmm1	# %sfp, _7, tmp1096
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13818:   return (__m512d) ((__v8df)__A * (__v8df)__B);
	vmulpd	%zmm0, %zmm0, %zmm0	# _397, _397, _403
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13878:   return (__m512d) ((__v8df)__M / (__v8df)__V);
	vdivpd	%zmm18, %zmm0, %zmm0	# _375, _403, _404
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13765:   return (__m512d) __builtin_ia32_subpd512_mask ((__v8df) __A,
	vsubpd	%zmm0, %zmm4, %zmm4{%k1}	# _404, tmp1062, _407, tmp797, tmp1062
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:3871:   return __extension__ (__m512i)(__v16si)
	vpinsrd	$1, 376(%rsp), %xmm3, %xmm0	# %sfp, _15, tmp1092
	vmovd	%esi, %xmm3	# _13, _13
	vpinsrd	$1, 376(%rsp), %xmm3, %xmm3	# %sfp, _13, tmp1093
# is.cc:144:             __mmask8 mask = better & valid;
	kmovb	331(%rsp), %k1	# %sfp, _354
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/bmi2intrin.h:48:   return __builtin_ia32_pdep_si (__X, __Y);
	movl	$21845, %esi	#, tmp1568
# is.cc:144:             __mmask8 mask = better & valid;
	vcmppd	$17, %zmm21, %zmm2, %k1{%k1}	#, min_err_v, tmp885, mask, _354
# is.cc:105:                 err[k] =
	vmovapd	%zmm4, 832(%rsp)	# _407, err[7]
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:3871:   return __extension__ (__m512i)(__v16si)
	vpunpcklqdq	%xmm0, %xmm3, %xmm0	# tmp1092, tmp1093, tmp1091
	vmovd	%ecx, %xmm3	# _10, _10
	vpinsrd	$1, 376(%rsp), %xmm3, %xmm3	# %sfp, _10, tmp1095
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4128:   return (__m512d) __builtin_ia32_movapd512_mask ((__v8df) __A,
	kmovb	%k1, %edx	# mask, _357
	vmovapd	%zmm2, %zmm21{%k1}	# tmp885, _358, mask, min_err_v
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/bmi2intrin.h:48:   return __builtin_ia32_pdep_si (__X, __Y);
	pdep	%esi, %edx, %edx	# tmp1568, _357, tmp1111
# is.cc:147:             __mmask16 pair_mask = (__mmask16)(e | (e << 1));
	leal	(%rdx,%rdx), %ecx	#, _362
# is.cc:147:             __mmask16 pair_mask = (__mmask16)(e | (e << 1));
	orl	%edx, %ecx	# tmp1111, pair_mask_363
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4308:   return (__m512i) __builtin_ia32_movdqa32_512_mask ((__v16si) __A,
	kmovw	%ecx, %k1	# pair_mask_363, pair_mask_363
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:3871:   return __extension__ (__m512i)(__v16si)
	vpunpcklqdq	%xmm3, %xmm1, %xmm1	# tmp1095, tmp1096, tmp1094
	vmovd	360(%rsp), %xmm3	# %sfp, _4
	vinserti32x4	$0x1, %xmm0, %ymm1, %ymm1	# tmp1091, tmp1094, tmp1090
	vpinsrd	$1, 376(%rsp), %xmm3, %xmm0	# %sfp, _4, tmp1099
	vmovd	%r10d, %xmm3	# _955, _955
	vpinsrd	$1, 376(%rsp), %xmm3, %xmm3	# %sfp, _955, tmp1100
	vpunpcklqdq	%xmm0, %xmm3, %xmm3	# tmp1099, tmp1100, tmp1098
	vmovd	%eax, %xmm0	# _905, _905
	movl	376(%rsp), %eax	# %sfp, _556
	vpinsrd	$1, 376(%rsp), %xmm0, %xmm0	# %sfp, _905, tmp1102
	vpinsrd	$1, %eax, %xmm13, %xmm13	# _556, x0, tmp1103
	vpunpcklqdq	%xmm0, %xmm13, %xmm0	# tmp1102, tmp1103, tmp1101
	vinserti32x4	$0x1, %xmm3, %ymm0, %ymm0	# tmp1098, tmp1101, tmp1097
	vinserti32x8	$0x1, %ymm1, %zmm0, %zmm0	# tmp1090, tmp1097, tmp1075
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4678:   return (__m512i) __builtin_ia32_paddd512_mask ((__v16si) __A,
	vmovdqa32	%zmm0, %zmm1	# tmp1075, tmp1075
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4308:   return (__m512i) __builtin_ia32_movdqa32_512_mask ((__v16si) __A,
	vmovdqa32	%zmm0, %zmm20{%k1}	# tmp1075, _367, pair_mask_363, min_bounds_v
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4678:   return (__m512i) __builtin_ia32_paddd512_mask ((__v16si) __A,
	vpaddd	%zmm14, %zmm0, %zmm1{%k2}	# tmp1309, tmp1075, tmp1075, tmp1300, tmp1075
# is.cc:132:             if (curr_x1 <= nx) {
	cmpl	%eax, 380(%rsp)	# _556, %sfp
	jle	.L60	#,
# is.cc:144:             __mmask8 mask = better & valid;
	kmovb	328(%rsp), %k1	# %sfp, _385
	vcmppd	$17, %zmm21, %zmm10, %k1{%k1}	#, _358, _698, _808, _385
# is.cc:146:             uint32_t e = _pdep_u32((uint32_t)mask, 0x5555u);
	kmovb	%k1, %eax	# _808, _810
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4128:   return (__m512d) __builtin_ia32_movapd512_mask ((__v8df) __A,
	movl	%eax, 376(%rsp)	# _810, %sfp
.L45:
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/bmi2intrin.h:48:   return __builtin_ia32_pdep_si (__X, __Y);
	movl	$21845, %esi	#, tmp1575
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4128:   return (__m512d) __builtin_ia32_movapd512_mask ((__v8df) __A,
	kmovb	376(%rsp), %k1	# %sfp, tmp1574
	vmovapd	%zmm10, %zmm21{%k1}	# _698, _389, tmp1574, _358
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/bmi2intrin.h:48:   return __builtin_ia32_pdep_si (__X, __Y);
	pdep	%esi, %eax, %eax	# tmp1575, _810, tmp1134
# is.cc:147:             __mmask16 pair_mask = (__mmask16)(e | (e << 1));
	leal	(%rax,%rax), %edx	#, _393
# is.cc:132:             if (curr_x1 <= nx) {
	movl	348(%rsp), %esi	# %sfp, _717
# is.cc:147:             __mmask16 pair_mask = (__mmask16)(e | (e << 1));
	orl	%eax, %edx	# tmp1134, pair_mask_394
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4308:   return (__m512i) __builtin_ia32_movdqa32_512_mask ((__v16si) __A,
	kmovw	%edx, %k1	# pair_mask_394, pair_mask_394
	vmovdqa32	%zmm1, %zmm20{%k1}	# _369, _398, pair_mask_394, _367
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4678:   return (__m512i) __builtin_ia32_paddd512_mask ((__v16si) __A,
	vpaddd	%zmm14, %zmm1, %zmm1{%k2}	# tmp1309, _369, _369, tmp1300, _369
	vmovdqa32	%zmm1, %zmm0	# _369, _400
# is.cc:132:             if (curr_x1 <= nx) {
	cmpl	%esi, 380(%rsp)	# _717, %sfp
	jl	.L61	#,
# is.cc:144:             __mmask8 mask = better & valid;
	kmovb	107(%rsp), %k1	# %sfp, _416
	vcmppd	$17, %zmm21, %zmm9, %k1{%k1}	#, _389, _763, _832, _416
# is.cc:146:             uint32_t e = _pdep_u32((uint32_t)mask, 0x5555u);
	kmovb	%k1, %eax	# _832, _834
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4128:   return (__m512d) __builtin_ia32_movapd512_mask ((__v8df) __A,
	movl	%eax, 376(%rsp)	# _834, %sfp
.L46:
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/bmi2intrin.h:48:   return __builtin_ia32_pdep_si (__X, __Y);
	movl	$21845, %esi	#, tmp1582
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4678:   return (__m512i) __builtin_ia32_paddd512_mask ((__v16si) __A,
	vmovdqa32	%zmm0, %zmm1	# _400, _400
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4128:   return (__m512d) __builtin_ia32_movapd512_mask ((__v8df) __A,
	kmovb	376(%rsp), %k1	# %sfp, tmp1581
	vmovapd	%zmm9, %zmm21{%k1}	# _763, _420, tmp1581, _389
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/bmi2intrin.h:48:   return __builtin_ia32_pdep_si (__X, __Y);
	pdep	%esi, %eax, %eax	# tmp1582, _834, tmp1156
# is.cc:147:             __mmask16 pair_mask = (__mmask16)(e | (e << 1));
	leal	(%rax,%rax), %edx	#, _424
# is.cc:132:             if (curr_x1 <= nx) {
	movl	344(%rsp), %esi	# %sfp, _757
# is.cc:147:             __mmask16 pair_mask = (__mmask16)(e | (e << 1));
	orl	%eax, %edx	# tmp1156, pair_mask_425
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4308:   return (__m512i) __builtin_ia32_movdqa32_512_mask ((__v16si) __A,
	kmovw	%edx, %k1	# pair_mask_425, pair_mask_425
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4678:   return (__m512i) __builtin_ia32_paddd512_mask ((__v16si) __A,
	vpaddd	%zmm14, %zmm0, %zmm1{%k2}	# tmp1309, _400, _400, tmp1300, _400
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4308:   return (__m512i) __builtin_ia32_movdqa32_512_mask ((__v16si) __A,
	vmovdqa32	%zmm0, %zmm20{%k1}	# _400, _429, pair_mask_425, _398
# is.cc:132:             if (curr_x1 <= nx) {
	cmpl	%esi, 380(%rsp)	# _757, %sfp
	jl	.L62	#,
# is.cc:33:     n = (n > 8) ? 8 : n;
	movl	116(%rsp), %esi	# %sfp, _69
	movl	$8, %eax	#, tmp1337
	cmpl	%eax, %esi	# tmp1337, _69
	cmovbe	%esi, %eax	# _69,, n_444
# is.cc:34:     return (__mmask8)((1u << n) - 1);
	movl	$1, %esi	#, tmp1589
	shlx	%eax, %esi, %eax	# n_444, tmp1589, _445
# is.cc:34:     return (__mmask8)((1u << n) - 1);
	decl	%eax	# _447
# is.cc:144:             __mmask8 mask = better & valid;
	kmovb	%eax, %k1	# _447, _447
	vcmppd	$17, %zmm21, %zmm8, %k1{%k1}	#, _420, _814, _856, _447
# is.cc:146:             uint32_t e = _pdep_u32((uint32_t)mask, 0x5555u);
	kmovb	%k1, %eax	# _856, _858
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4128:   return (__m512d) __builtin_ia32_movapd512_mask ((__v8df) __A,
	movl	%eax, 376(%rsp)	# _858, %sfp
.L47:
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/bmi2intrin.h:48:   return __builtin_ia32_pdep_si (__X, __Y);
	movl	$21845, %esi	#, tmp1592
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4128:   return (__m512d) __builtin_ia32_movapd512_mask ((__v8df) __A,
	kmovb	376(%rsp), %k1	# %sfp, tmp1591
	vmovapd	%zmm8, %zmm21{%k1}	# _814, _451, tmp1591, _420
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/bmi2intrin.h:48:   return __builtin_ia32_pdep_si (__X, __Y);
	pdep	%esi, %eax, %eax	# tmp1592, _858, tmp1178
# is.cc:147:             __mmask16 pair_mask = (__mmask16)(e | (e << 1));
	leal	(%rax,%rax), %edx	#, _455
# is.cc:132:             if (curr_x1 <= nx) {
	movl	340(%rsp), %esi	# %sfp, _801
# is.cc:147:             __mmask16 pair_mask = (__mmask16)(e | (e << 1));
	orl	%eax, %edx	# tmp1178, pair_mask_456
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4308:   return (__m512i) __builtin_ia32_movdqa32_512_mask ((__v16si) __A,
	kmovw	%edx, %k1	# pair_mask_456, pair_mask_456
	vmovdqa32	%zmm1, %zmm20{%k1}	# _431, _460, pair_mask_456, _429
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4678:   return (__m512i) __builtin_ia32_paddd512_mask ((__v16si) __A,
	vpaddd	%zmm14, %zmm1, %zmm1{%k2}	# tmp1309, _431, _431, tmp1300, _431
	vmovdqa32	%zmm1, %zmm0	# _431, _462
# is.cc:132:             if (curr_x1 <= nx) {
	cmpl	%esi, 380(%rsp)	# _801, %sfp
	jl	.L63	#,
# is.cc:33:     n = (n > 8) ? 8 : n;
	movl	112(%rsp), %esi	# %sfp, _71
	movl	$8, %eax	#, tmp1336
	cmpl	%eax, %esi	# tmp1336, _71
	cmovbe	%esi, %eax	# _71,, n_475
# is.cc:34:     return (__mmask8)((1u << n) - 1);
	movl	$1, %esi	#, tmp1599
	shlx	%eax, %esi, %eax	# n_475, tmp1599, _476
# is.cc:34:     return (__mmask8)((1u << n) - 1);
	decl	%eax	# _478
# is.cc:144:             __mmask8 mask = better & valid;
	kmovb	%eax, %k1	# _478, _478
	vcmppd	$17, %zmm21, %zmm7, %k1{%k1}	#, _451, _846, _880, _478
# is.cc:146:             uint32_t e = _pdep_u32((uint32_t)mask, 0x5555u);
	kmovb	%k1, %eax	# _880, _882
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4128:   return (__m512d) __builtin_ia32_movapd512_mask ((__v8df) __A,
	movl	%eax, 376(%rsp)	# _882, %sfp
.L48:
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/bmi2intrin.h:48:   return __builtin_ia32_pdep_si (__X, __Y);
	movl	$21845, %esi	#, tmp1602
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4678:   return (__m512i) __builtin_ia32_paddd512_mask ((__v16si) __A,
	vmovdqa32	%zmm0, %zmm1	# _462, _462
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4128:   return (__m512d) __builtin_ia32_movapd512_mask ((__v8df) __A,
	kmovb	376(%rsp), %k1	# %sfp, tmp1601
	vmovapd	%zmm7, %zmm21{%k1}	# _846, _482, tmp1601, _451
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/bmi2intrin.h:48:   return __builtin_ia32_pdep_si (__X, __Y);
	pdep	%esi, %eax, %eax	# tmp1602, _882, tmp1200
# is.cc:147:             __mmask16 pair_mask = (__mmask16)(e | (e << 1));
	leal	(%rax,%rax), %edx	#, _486
# is.cc:132:             if (curr_x1 <= nx) {
	movl	336(%rsp), %esi	# %sfp, _839
# is.cc:147:             __mmask16 pair_mask = (__mmask16)(e | (e << 1));
	orl	%eax, %edx	# tmp1200, pair_mask_487
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4308:   return (__m512i) __builtin_ia32_movdqa32_512_mask ((__v16si) __A,
	kmovw	%edx, %k1	# pair_mask_487, pair_mask_487
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4678:   return (__m512i) __builtin_ia32_paddd512_mask ((__v16si) __A,
	vpaddd	%zmm14, %zmm0, %zmm1{%k2}	# tmp1309, _462, _462, tmp1300, _462
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4308:   return (__m512i) __builtin_ia32_movdqa32_512_mask ((__v16si) __A,
	vmovdqa32	%zmm0, %zmm20{%k1}	# _462, _491, pair_mask_487, _460
# is.cc:132:             if (curr_x1 <= nx) {
	cmpl	%esi, 380(%rsp)	# _839, %sfp
	jl	.L64	#,
# is.cc:33:     n = (n > 8) ? 8 : n;
	movl	108(%rsp), %esi	# %sfp, _85
	movl	$8, %eax	#, tmp1335
	cmpl	%eax, %esi	# tmp1335, _85
	cmovbe	%esi, %eax	# _85,, n_506
# is.cc:34:     return (__mmask8)((1u << n) - 1);
	movl	$1, %esi	#, tmp1609
	shlx	%eax, %esi, %eax	# n_506, tmp1609, _507
# is.cc:34:     return (__mmask8)((1u << n) - 1);
	decl	%eax	# _509
# is.cc:144:             __mmask8 mask = better & valid;
	kmovb	%eax, %k1	# _509, _509
	vcmppd	$17, %zmm21, %zmm6, %k1{%k1}	#, _482, _871, _904, _509
# is.cc:146:             uint32_t e = _pdep_u32((uint32_t)mask, 0x5555u);
	kmovb	%k1, %eax	# _904, _906
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4128:   return (__m512d) __builtin_ia32_movapd512_mask ((__v8df) __A,
	movl	%eax, 376(%rsp)	# _906, %sfp
.L49:
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/bmi2intrin.h:48:   return __builtin_ia32_pdep_si (__X, __Y);
	movl	$21845, %esi	#, tmp1612
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4128:   return (__m512d) __builtin_ia32_movapd512_mask ((__v8df) __A,
	kmovb	376(%rsp), %k1	# %sfp, tmp1611
	vmovapd	%zmm6, %zmm21{%k1}	# _871, _513, tmp1611, _482
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/bmi2intrin.h:48:   return __builtin_ia32_pdep_si (__X, __Y);
	pdep	%esi, %eax, %eax	# tmp1612, _906, tmp1222
# is.cc:147:             __mmask16 pair_mask = (__mmask16)(e | (e << 1));
	leal	(%rax,%rax), %edx	#, _517
# is.cc:132:             if (curr_x1 <= nx) {
	movl	332(%rsp), %esi	# %sfp, _912
# is.cc:147:             __mmask16 pair_mask = (__mmask16)(e | (e << 1));
	orl	%eax, %edx	# tmp1222, pair_mask_518
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4308:   return (__m512i) __builtin_ia32_movdqa32_512_mask ((__v16si) __A,
	kmovw	%edx, %k1	# pair_mask_518, pair_mask_518
	vmovdqa32	%zmm1, %zmm20{%k1}	# _493, _522, pair_mask_518, _491
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4678:   return (__m512i) __builtin_ia32_paddd512_mask ((__v16si) __A,
	vpaddd	%zmm14, %zmm1, %zmm1{%k2}	# tmp1309, _493, _493, tmp1300, _493
	vmovdqa32	%zmm1, %zmm0	# _493, _524
# is.cc:132:             if (curr_x1 <= nx) {
	cmpl	%esi, 380(%rsp)	# _912, %sfp
	jl	.L65	#,
# is.cc:33:     n = (n > 8) ? 8 : n;
	movl	124(%rsp), %esi	# %sfp, ivtmp.134
	movl	$8, %eax	#, tmp1334
	cmpl	%eax, %esi	# tmp1334, ivtmp.134
	cmovbe	%esi, %eax	# ivtmp.134,, n_537
# is.cc:34:     return (__mmask8)((1u << n) - 1);
	movl	$1, %esi	#, tmp1619
	shlx	%eax, %esi, %eax	# n_537, tmp1619, _538
# is.cc:34:     return (__mmask8)((1u << n) - 1);
	decl	%eax	# _540
# is.cc:144:             __mmask8 mask = better & valid;
	kmovb	%eax, %k1	# _540, _540
	vcmppd	$17, %zmm21, %zmm5, %k1{%k1}	#, _513, _949, _928, _540
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4128:   return (__m512d) __builtin_ia32_movapd512_mask ((__v8df) __A,
	kmovb	%k1, %edx	# _928, _930
# is.cc:146:             uint32_t e = _pdep_u32((uint32_t)mask, 0x5555u);
	movl	%edx, %eax	# _930, _932
.L50:
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/bmi2intrin.h:48:   return __builtin_ia32_pdep_si (__X, __Y);
	movl	$21845, %esi	#, tmp1622
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4128:   return (__m512d) __builtin_ia32_movapd512_mask ((__v8df) __A,
	kmovb	%edx, %k1	# _930, tmp1621
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4678:   return (__m512i) __builtin_ia32_paddd512_mask ((__v16si) __A,
	vmovdqa32	%zmm0, %zmm1	# _524, _524
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/bmi2intrin.h:48:   return __builtin_ia32_pdep_si (__X, __Y);
	pdep	%esi, %eax, %eax	# tmp1622, _932, tmp1244
# is.cc:147:             __mmask16 pair_mask = (__mmask16)(e | (e << 1));
	leal	(%rax,%rax), %edx	#, _548
# is.cc:147:             __mmask16 pair_mask = (__mmask16)(e | (e << 1));
	orl	%eax, %edx	# tmp1244, pair_mask_549
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4128:   return (__m512d) __builtin_ia32_movapd512_mask ((__v8df) __A,
	vmovapd	%zmm5, %zmm21{%k1}	# _949, _544, tmp1621, _513
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4308:   return (__m512i) __builtin_ia32_movdqa32_512_mask ((__v16si) __A,
	kmovw	%edx, %k1	# pair_mask_549, pair_mask_549
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4678:   return (__m512i) __builtin_ia32_paddd512_mask ((__v16si) __A,
	vpaddd	%zmm14, %zmm0, %zmm1{%k2}	# tmp1309, _524, _524, tmp1300, _524
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4308:   return (__m512i) __builtin_ia32_movdqa32_512_mask ((__v16si) __A,
	vmovdqa32	%zmm0, %zmm20{%k1}	# _524, _553, pair_mask_549, _522
# is.cc:132:             if (curr_x1 <= nx) {
	cmpl	%r8d, 380(%rsp)	# _324, %sfp
	jl	.L66	#,
# is.cc:33:     n = (n > 8) ? 8 : n;
	movl	120(%rsp), %esi	# %sfp, ivtmp.133
	movl	$8, %eax	#, tmp1333
	cmpl	%eax, %esi	# tmp1333, ivtmp.133
	cmovbe	%esi, %eax	# ivtmp.133,, n_568
# is.cc:34:     return (__mmask8)((1u << n) - 1);
	movl	$1, %esi	#, tmp1628
	shlx	%eax, %esi, %eax	# n_568, tmp1628, _569
# is.cc:34:     return (__mmask8)((1u << n) - 1);
	decl	%eax	# _571
# is.cc:144:             __mmask8 mask = better & valid;
	kmovb	%eax, %k1	# _571, _571
	vcmppd	$17, %zmm21, %zmm4, %k1{%k1}	#, _544, _407, _954, _571
# is.cc:146:             uint32_t e = _pdep_u32((uint32_t)mask, 0x5555u);
	kmovb	%k1, %eax	# _954, _956
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4128:   return (__m512d) __builtin_ia32_movapd512_mask ((__v8df) __A,
	movl	%eax, 376(%rsp)	# _956, %sfp
.L51:
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/bmi2intrin.h:48:   return __builtin_ia32_pdep_si (__X, __Y);
	movl	$21845, %esi	#, tmp1631
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4128:   return (__m512d) __builtin_ia32_movapd512_mask ((__v8df) __A,
	kmovb	376(%rsp), %k1	# %sfp, tmp1630
	vmovapd	%zmm4, %zmm21{%k1}	# _407, min_err_v, tmp1630, _544
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/bmi2intrin.h:48:   return __builtin_ia32_pdep_si (__X, __Y);
	pdep	%esi, %eax, %eax	# tmp1631, _956, tmp1266
# is.cc:147:             __mmask16 pair_mask = (__mmask16)(e | (e << 1));
	leal	(%rax,%rax), %edx	#, _579
# is.cc:147:             __mmask16 pair_mask = (__mmask16)(e | (e << 1));
	orl	%eax, %edx	# tmp1266, pair_mask_580
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4310: 						     (__mmask16) __U);
	kmovw	%edx, %k1	# pair_mask_580, pair_mask_580
	vmovdqa32	%zmm1, %zmm20{%k1}	# _555, min_bounds_v, pair_mask_580, _553
# is.cc:162:         asm("# LOOP END");
#APP
# 162 "is.cc" 1
	# LOOP END
# 0 "" 2
# is.cc:67:     for (int x0 = x_begin; x0 + hx <= x_end; x0 += 8) {
#NO_APP
	addq	$192, 368(%rsp)	#, %sfp
	addq	$192, %r15	#, ivtmp.111
	subl	$8, %edi	#, ivtmp.127
	cmpl	%r12d, 380(%rsp)	# ivtmp.106, %sfp
	jl	.L86	#,
	addl	$8, %r12d	#, ivtmp.106
	jmp	.L52	#
.L20:
	call	GOMP_barrier@PLT	#
# is.cc:240: #pragma omp critical
	call	GOMP_critical_start@PLT	#
.L55:
# is.cc:185: #pragma omp parallel
	leaq	-40(%rbp), %rsp	#,
	popq	%rbx	#
	popq	%r12	#
	popq	%r13	#
	popq	%r14	#
	popq	%r15	#
	popq	%rbp	#
	.cfi_remember_state
	.cfi_def_cfa 7, 8
# is.cc:240: #pragma omp critical
	jmp	GOMP_critical_end@PLT	#
	.p2align 4
	.p2align 3
.L60:
	.cfi_restore_state
# is.cc:132:             if (curr_x1 <= nx) {
	movl	$0, 376(%rsp)	#, %sfp
	xorl	%eax, %eax	# _810
	jmp	.L45	#
	.p2align 4
	.p2align 3
.L66:
	movl	$0, 376(%rsp)	#, %sfp
	xorl	%eax, %eax	# _956
	jmp	.L51	#
	.p2align 4
	.p2align 3
.L65:
	xorl	%eax, %eax	# _932
	xorl	%edx, %edx	# _930
	jmp	.L50	#
	.p2align 4
	.p2align 3
.L64:
	movl	$0, 376(%rsp)	#, %sfp
	xorl	%eax, %eax	# _906
	jmp	.L49	#
	.p2align 4
	.p2align 3
.L63:
	movl	$0, 376(%rsp)	#, %sfp
	xorl	%eax, %eax	# _882
	jmp	.L48	#
	.p2align 4
	.p2align 3
.L62:
	movl	$0, 376(%rsp)	#, %sfp
	xorl	%eax, %eax	# _858
	jmp	.L47	#
	.p2align 4
	.p2align 3
.L61:
	movl	$0, 376(%rsp)	#, %sfp
	xorl	%eax, %eax	# _834
	jmp	.L46	#
.L86:
	movl	84(%rsp), %esi	# %sfp, _58
	movl	%r9d, %r10d	# _106, _106
# is.cc:203:                 for (int hx = 0; hx <= nx; hx += 8) {
	addl	$8, 120(%rsp)	#, %sfp
	movl	%r14d, %r9d	# ivtmp.145, ivtmp.145
	movl	%r11d, %r14d	# ivtmp.149, ivtmp.149
	cmpl	%esi, 380(%rsp)	# _58, %sfp
	jl	.L87	#,
.L68:
	movl	124(%rsp), %eax	# %sfp, ivtmp.134
	addl	$8, %eax	#, ivtmp.134
	movl	%eax, 124(%rsp)	# ivtmp.134, %sfp
	subl	$6, %eax	#, _61
# is.cc:67:     for (int x0 = x_begin; x0 + hx <= x_end; x0 += 8) {
	cmpl	%eax, 380(%rsp)	# _61, %sfp
	jge	.L80	#,
.L85:
	movl	124(%rsp), %eax	# %sfp, ivtmp.134
# is.cc:203:                 for (int hx = 0; hx <= nx; hx += 8) {
	addl	$8, 120(%rsp)	#, %sfp
	leal	2(%rax), %esi	#, _58
	cmpl	%esi, 380(%rsp)	# _58, %sfp
	jge	.L68	#,
.L87:
	vmovsd	8(%rsp), %xmm1	# %sfp, best_err
	vextractf64x4	$0x1, %zmm21, %ymm0	# min_err_v, tmp695
	movl	%r9d, %edi	# ivtmp.145, ivtmp.145
	vmovd	24(%rsp), %xmm9	# %sfp, best_x0
	vextractf64x2	$1, %ymm0, %xmm5	#, tmp695, prephitmp_960
	vmovapd	%xmm0, %xmm6	# tmp696, prephitmp_979
	vunpckhpd	%xmm0, %xmm0, %xmm2	# tmp696, prephitmp_9
	vunpckhpd	%xmm21, %xmm21, %xmm4	# tmp688, _1000
# is.cc:229:                     if (lane_err[i] < best_err) {
	vcomisd	%xmm21, %xmm1	# _630, best_err
	vmovd	20(%rsp), %xmm8	# %sfp, best_x1
	movl	80(%rsp), %r12d	# %sfp, hy
	movl	32(%rsp), %eax	# %sfp, y0
	movl	36(%rsp), %r9d	# %sfp, ny
	movl	28(%rsp), %esi	# %sfp, _196
	movl	16(%rsp), %edx	# %sfp, _523
	movl	%ebx, %r11d	# ivtmp.147, ivtmp.147
	vextractf64x2	$1, %ymm21, %xmm7	#, tmp687, _1001
	valignq	$3, %ymm21, %ymm21, %ymm3	#, tmp687, _1002
	valignq	$3, %ymm0, %ymm0, %ymm0	#, tmp695, prephitmp_12
	jbe	.L26	#,
# is.cc:234:                         best_y1 = y1;
	movl	%edx, 96(%rsp)	# _523, %sfp
# is.cc:233:                         best_y0 = y0;
	movl	%eax, 100(%rsp)	# y0, %sfp
	vmovdqa32	%xmm20, %xmm9	# tmp704, best_x0
# is.cc:230:                         best_err = lane_err[i];
	vmovapd	%xmm21, %xmm1	# _630, best_err
	vpsrldq	$4, %xmm20, %xmm8	#, tmp704, best_x1
.L26:
# is.cc:229:                     if (lane_err[i] < best_err) {
	vcomisd	%xmm4, %xmm1	# _1000, best_err
	jbe	.L28	#,
# is.cc:234:                         best_y1 = y1;
	movl	%edx, 96(%rsp)	# _523, %sfp
# is.cc:233:                         best_y0 = y0;
	movl	%eax, 100(%rsp)	# y0, %sfp
# is.cc:230:                         best_err = lane_err[i];
	vmovapd	%xmm4, %xmm1	# _1000, best_err
	vpsrldq	$8, %xmm20, %xmm9	#, tmp708, best_x0
	vpsrldq	$12, %xmm20, %xmm8	#, tmp708, best_x1
.L28:
# is.cc:229:                     if (lane_err[i] < best_err) {
	vcomisd	%xmm7, %xmm1	# _1001, best_err
	jbe	.L30	#,
	vextracti32x4	$1, %ymm20, %xmm9	#, min_bounds_v, best_x0
# is.cc:230:                         best_err = lane_err[i];
	vmovapd	%xmm7, %xmm1	# _1001, best_err
	valignd	$5, %zmm20, %zmm20, %zmm8	#, min_bounds_v, best_x1
# is.cc:234:                         best_y1 = y1;
	movl	%edx, 96(%rsp)	# _523, %sfp
# is.cc:233:                         best_y0 = y0;
	movl	%eax, 100(%rsp)	# y0, %sfp
.L30:
# is.cc:229:                     if (lane_err[i] < best_err) {
	vcomisd	%xmm3, %xmm1	# _1002, best_err
	jbe	.L25	#,
	valignd	$6, %zmm20, %zmm20, %zmm9	#, min_bounds_v, best_x0
# is.cc:230:                         best_err = lane_err[i];
	vmovapd	%xmm3, %xmm1	# _1002, best_err
	valignd	$7, %zmm20, %zmm20, %zmm8	#, min_bounds_v, best_x1
# is.cc:234:                         best_y1 = y1;
	movl	%edx, 96(%rsp)	# _523, %sfp
# is.cc:233:                         best_y0 = y0;
	movl	%eax, 100(%rsp)	# y0, %sfp
.L25:
# is.cc:229:                     if (lane_err[i] < best_err) {
	vcomisd	%xmm6, %xmm1	# prephitmp_979, best_err
	jbe	.L33	#,
# is.cc:234:                         best_y1 = y1;
	movl	%edx, 96(%rsp)	# _523, %sfp
# is.cc:233:                         best_y0 = y0;
	movl	%eax, 100(%rsp)	# y0, %sfp
	vextracti32x8	$0x1, %zmm20, %ymm1	# min_bounds_v, tmp719
	vmovdqa	%xmm1, %xmm9	# tmp720, best_x0
	vpsrldq	$4, %xmm1, %xmm8	#, tmp720, best_x1
# is.cc:230:                         best_err = lane_err[i];
	vmovapd	%xmm6, %xmm1	# prephitmp_979, best_err
.L33:
# is.cc:229:                     if (lane_err[i] < best_err) {
	vcomisd	%xmm2, %xmm1	# prephitmp_9, best_err
	jbe	.L35	#,
# is.cc:234:                         best_y1 = y1;
	movl	%edx, 96(%rsp)	# _523, %sfp
# is.cc:233:                         best_y0 = y0;
	movl	%eax, 100(%rsp)	# y0, %sfp
	vextracti32x8	$0x1, %zmm20, %ymm1	# min_bounds_v, tmp723
	vpsrldq	$8, %xmm1, %xmm9	#, tmp724, best_x0
	vpsrldq	$12, %xmm1, %xmm8	#, tmp724, best_x1
# is.cc:230:                         best_err = lane_err[i];
	vmovapd	%xmm2, %xmm1	# prephitmp_9, best_err
.L35:
# is.cc:229:                     if (lane_err[i] < best_err) {
	vcomisd	%xmm5, %xmm1	# prephitmp_960, best_err
	jbe	.L37	#,
	vextracti32x4	$3, %zmm20, %xmm9	#, min_bounds_v, best_x0
# is.cc:230:                         best_err = lane_err[i];
	vmovapd	%xmm5, %xmm1	# prephitmp_960, best_err
	valignd	$13, %zmm20, %zmm20, %zmm8	#, min_bounds_v, best_x1
# is.cc:234:                         best_y1 = y1;
	movl	%edx, 96(%rsp)	# _523, %sfp
# is.cc:233:                         best_y0 = y0;
	movl	%eax, 100(%rsp)	# y0, %sfp
.L37:
# is.cc:229:                     if (lane_err[i] < best_err) {
	vcomisd	%xmm0, %xmm1	# prephitmp_12, best_err
	jbe	.L39	#,
	valignd	$14, %zmm20, %zmm20, %zmm9	#, min_bounds_v, best_x0
# is.cc:230:                         best_err = lane_err[i];
	vmovapd	%xmm0, %xmm1	# prephitmp_12, best_err
	valignd	$15, %zmm20, %zmm20, %zmm8	#, min_bounds_v, best_x1
# is.cc:234:                         best_y1 = y1;
	movl	%edx, 96(%rsp)	# _523, %sfp
# is.cc:233:                         best_y0 = y0;
	movl	%eax, 100(%rsp)	# y0, %sfp
.L39:
# is.cc:195:             for (int y0 = 0; y0 + hy <= ny; ++y0) {
	incl	%eax	# y0
# is.cc:195:             for (int y0 = 0; y0 + hy <= ny; ++y0) {
	addl	%esi, 72(%rsp)	# _196, %sfp
	addl	%esi, 324(%rsp)	# _196, %sfp
	addl	%esi, %edi	# _196, ivtmp.145
	leal	(%rax,%r12), %edx	#, _523
	addl	%esi, %r11d	# _196, ivtmp.147
	cmpl	%edx, %r9d	# _523, ny
	jge	.L22	#,
	movl	40(%rsp), %edi	# %sfp, ivtmp.156
	movl	100(%rsp), %r15d	# %sfp, best_y0
	movl	96(%rsp), %ecx	# %sfp, best_y1
	vmovapd	%xmm1, %xmm5	# best_err, best_err
	leal	1(%r12), %eax	#, hy
	addl	%esi, %edi	# _196, ivtmp.156
	cmpl	44(%rsp), %eax	# %sfp, hy
	jg	.L88	#,
	movl	%eax, %r12d	# hy, hy
	jmp	.L41	#
.L84:
# is.cc:203:                 for (int hx = 0; hx <= nx; hx += 8) {
	vmovsd	.LC1(%rip), %xmm0	#, prephitmp_12
# is.cc:201:                 __m512i min_bounds_v = _mm512_set1_epi32(-1);
	vpxord	%xmm20, %xmm20, %xmm20	# min_bounds_v
	vpternlogd	$0xFF, %zmm20, %zmm20, %zmm20	# min_bounds_v
# is.cc:203:                 for (int hx = 0; hx <= nx; hx += 8) {
	vmovapd	%xmm0, %xmm2	# prephitmp_12, prephitmp_9
	vmovapd	%xmm0, %xmm5	# prephitmp_9, prephitmp_960
	vmovapd	%xmm0, %xmm6	# prephitmp_960, prephitmp_979
	jmp	.L25	#
.L88:
	vmovapd	%xmm1, %xmm2	# best_err, best_err
	vzeroupper
.L23:
	movl	%ecx, 368(%rsp)	# best_y1, %sfp
	vmovsd	%xmm2, 360(%rsp)	# best_err, %sfp
	vmovd	%xmm8, 376(%rsp)	# best_x1, %sfp
	vmovd	%xmm9, 380(%rsp)	# best_x0, %sfp
	call	GOMP_barrier@PLT	#
# is.cc:240: #pragma omp critical
	call	GOMP_critical_start@PLT	#
# is.cc:242:             if (best_err < global_best_err) {
	movq	88(%rsp), %rax	# %sfp, .omp_data_i
	vmovsd	360(%rsp), %xmm2	# %sfp, best_err
	vmovd	380(%rsp), %xmm9	# %sfp, best_x0
	vmovd	376(%rsp), %xmm8	# %sfp, best_x1
	movl	368(%rsp), %ecx	# %sfp, best_y1
	vmovsd	24(%rax), %xmm0	# *.omp_data_i_38(D).global_best_err, *.omp_data_i_38(D).global_best_err
	vcomisd	%xmm2, %xmm0	# best_err, *.omp_data_i_38(D).global_best_err
	jbe	.L55	#,
# is.cc:243:                 global_best_err = best_err;
	vmovsd	%xmm2, 24(%rax)	# best_err, *.omp_data_i_38(D).global_best_err
# is.cc:244:                 result.x0 = best_x0;
	movq	(%rax), %rax	# *.omp_data_i_38(D).result, _77
# is.cc:245:                 result.y0 = best_y0;
	movl	%r15d, (%rax)	# best_y0, *_77.y0
# is.cc:247:                 result.y1 = best_y1;
	movl	%ecx, 8(%rax)	# best_y1, *_77.y1
# is.cc:244:                 result.x0 = best_x0;
	vmovd	%xmm9, 4(%rax)	# best_x0, *_77.x0
# is.cc:246:                 result.x1 = best_x1;
	vmovd	%xmm8, 12(%rax)	# best_x1, *_77.x1
	jmp	.L55	#
.L58:
# is.cc:187:         double best_err = std::numeric_limits<double>::infinity();
	movl	$-1, %eax	#, best_x1
	vmovsd	.LC1(%rip), %xmm2	#, best_err
	movl	$-1, %ecx	#, best_y1
	movl	$-1, %r15d	#, best_y0
	vmovd	%eax, %xmm8	# best_x1, best_x1
	vmovd	%eax, %xmm9	# best_x0, best_x0
	jmp	.L23	#
	.cfi_endproc
.LFE8769:
	.size	_Z7segmentiiPKf._omp_fn.0, .-_Z7segmentiiPKf._omp_fn.0
	.p2align 4
	.globl	_Z17roundUpToMultiplejj
	.type	_Z17roundUpToMultiplejj, @function
_Z17roundUpToMultiplejj:
.LFB8758:
	.cfi_startproc
# is.cc:21:     return ((value + multiple - 1) / multiple) * multiple;
	leal	-1(%rsi,%rdi), %eax	#, tmp112
	xorl	%edx, %edx	# tmp111
	divl	%esi	# multiple
	leal	-1(%rsi,%rdi), %eax	#, _2
	subl	%edx, %eax	# tmp111, _2
# is.cc:22: }
	ret	
	.cfi_endproc
.LFE8758:
	.size	_Z17roundUpToMultiplejj, .-_Z17roundUpToMultiplejj
	.p2align 4
	.globl	_Z11input_indexiiii
	.type	_Z11input_indexiiii, @function
_Z11input_indexiiii:
.LFB8759:
	.cfi_startproc
# is.cc:25:     return c + 3 * x + 3 * y * nx;
	imull	%ecx, %edx	# nx, _3
# is.cc:25:     return c + 3 * x + 3 * y * nx;
	leal	(%rsi,%rsi,2), %eax	#, _1
# is.cc:25:     return c + 3 * x + 3 * y * nx;
	addl	%edi, %eax	# c, _2
# is.cc:25:     return c + 3 * x + 3 * y * nx;
	leal	(%rdx,%rdx,2), %edx	#, _4
# is.cc:25:     return c + 3 * x + 3 * y * nx;
	addl	%edx, %eax	# _4, _9
# is.cc:26: }
	ret	
	.cfi_endproc
.LFE8759:
	.size	_Z11input_indexiiii, .-_Z11input_indexiiii
	.p2align 4
	.globl	_Z5indexiiii
	.type	_Z5indexiiii, @function
_Z5indexiiii:
.LFB8760:
	.cfi_startproc
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	imull	%ecx, %edx	# stride, _1
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	7(%rsi), %eax	#, tmp116
	testl	%esi, %esi	# x
	cmovns	%esi, %eax	# tmp116,, x, x
	sarl	$3, %eax	#, _4
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	(%rdx,%rdi,8), %edx	#, _3
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	(%rax,%rax,2), %eax	#, _5
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	(%rdx,%rax,8), %eax	#, _6
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	movl	%esi, %edx	# x, tmp124
	sarl	$31, %edx	#, tmp124
	shrl	$29, %edx	#, tmp125
	addl	%edx, %esi	# tmp125, tmp126
	andl	$7, %esi	#, tmp127
	subl	%edx, %esi	# tmp125, _7
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	addl	%esi, %eax	# _7, _12
# is.cc:30: }
	ret	
	.cfi_endproc
.LFE8760:
	.size	_Z5indexiiii, .-_Z5indexiiii
	.p2align 4
	.globl	_Z11prefix_sumsiiiPKfPd
	.type	_Z11prefix_sumsiiiPKfPd, @function
_Z11prefix_sumsiiiPKfPd:
.LFB8762:
	.cfi_startproc
	pushq	%rbp	#
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
# is.cc:38: #pragma omp parallel for schedule(static)
	vmovq	%rcx, %xmm2	# data, data
	vmovd	%edi, %xmm3	# ny, ny
	xorl	%ecx, %ecx	#
# is.cc:37: void prefix_sums(int ny, int nx, int stride, const float *data, double *sum) {
	movq	%rsp, %rbp	#,
	.cfi_def_cfa_register 6
# is.cc:38: #pragma omp parallel for schedule(static)
	vpinsrd	$1, %esi, %xmm3, %xmm0	# nx, ny, _14
# is.cc:37: void prefix_sums(int ny, int nx, int stride, const float *data, double *sum) {
	subq	$32, %rsp	#,
# is.cc:38: #pragma omp parallel for schedule(static)
	vpinsrq	$1, %r8, %xmm2, %xmm1	# sum, data, _18
	movl	%edx, -8(%rbp)	# stride, .omp_data_o.4.stride
	leaq	-32(%rbp), %rsi	#, tmp109
	xorl	%edx, %edx	#
	leaq	_Z11prefix_sumsiiiPKfPd._omp_fn.0(%rip), %rdi	#,
	vmovdqa	%xmm1, -32(%rbp)	# _18, MEM <vector(2) long unsigned int> [(void *)&.omp_data_o.4]
	vmovq	%xmm0, -16(%rbp)	# _14, MEM <vector(2) int> [(int *)&.omp_data_o.4 + 16B]
	call	GOMP_parallel@PLT	#
# is.cc:50: }
	leave	
	.cfi_def_cfa 7, 8
	ret	
	.cfi_endproc
.LFE8762:
	.size	_Z11prefix_sumsiiiPKfPd, .-_Z11prefix_sumsiiiPKfPd
	.p2align 4
	.globl	_Z7segmentiiPKf
	.type	_Z7segmentiiPKf, @function
_Z7segmentiiPKf:
.LFB8764:
	.cfi_startproc
	pushq	%rbp	#
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	vmovd	%esi, %xmm2	# ny, ny
# is.cc:21:     return ((value + multiple - 1) / multiple) * multiple;
	leal	47(%rdx,%rdx,2), %eax	#, _71
# is.cc:172:         std::aligned_alloc(64, stride * (ny + 1) * sizeof(double))
	leal	1(%rsi), %r8d	#, _4
# is.cc:166: Result segment(int ny, int nx, const float *data) {
	movq	%rsp, %rbp	#,
	.cfi_def_cfa_register 6
	vpinsrd	$1, %edx, %xmm2, %xmm2	# nx, ny, tmp263
	pushq	%r15	#
	pushq	%r14	#
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	movl	%edx, %r14d	# nx, nx
# is.cc:21:     return ((value + multiple - 1) / multiple) * multiple;
	movl	$2863311531, %edx	#, tmp273
# is.cc:166: Result segment(int ny, int nx, const float *data) {
	pushq	%r13	#
	pushq	%r12	#
# is.cc:21:     return ((value + multiple - 1) / multiple) * multiple;
	imulq	%rdx, %rax	# tmp273, tmp272
# is.cc:166: Result segment(int ny, int nx, const float *data) {
	pushq	%rbx	#
# is.cc:167:     Result result {0, 0, 0, 0, {0, 0, 0}, {0, 0, 0}};
	vpxor	%xmm0, %xmm0, %xmm0	# tmp264
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
# is.cc:166: Result segment(int ny, int nx, const float *data) {
	movq	%rdi, %r12	# .result_ptr, .result_ptr
	andq	$-64, %rsp	#,
	movl	%esi, %r15d	# ny, ny
	subq	$192, %rsp	#,
# is.cc:167:     Result result {0, 0, 0, 0, {0, 0, 0}, {0, 0, 0}};
	movq	$0, 32(%rdi)	#, <retval>
	vmovdqu8	%ymm0, (%rdi)	# tmp264, <retval>
# is.cc:172:         std::aligned_alloc(64, stride * (ny + 1) * sizeof(double))
	movl	$64, %edi	#,
# is.cc:166: Result segment(int ny, int nx, const float *data) {
	movq	%rcx, 32(%rsp)	# data, %sfp
	vmovq	%xmm2, 56(%rsp)	# tmp263, %sfp
# is.cc:21:     return ((value + multiple - 1) / multiple) * multiple;
	shrq	$36, %rax	#, tmp270
	leal	(%rax,%rax,2), %r13d	#, _67
	sall	$3, %r13d	#, tmp278
# is.cc:172:         std::aligned_alloc(64, stride * (ny + 1) * sizeof(double))
	imull	%r13d, %r8d	# tmp278, _5
	movslq	%r8d, %rdx	# _5, _6
	movl	%r8d, 44(%rsp)	# _5, %sfp
# is.cc:172:         std::aligned_alloc(64, stride * (ny + 1) * sizeof(double))
	salq	$3, %rdx	#, _7
	movq	%rdx, 48(%rsp)	# _7, %sfp
	movq	%rdx, %rsi	# _7,
	vzeroupper
	call	aligned_alloc@PLT	#
# is.cc:174:     std::memset(sum, 0, stride * (ny + 1) * sizeof(double));
	movq	48(%rsp), %rdx	# %sfp, _7
	xorl	%esi, %esi	#
	movq	%rax, %rdi	# tmp432,
# is.cc:172:         std::aligned_alloc(64, stride * (ny + 1) * sizeof(double))
	movq	%rax, %rbx	#, tmp432
# is.cc:174:     std::memset(sum, 0, stride * (ny + 1) * sizeof(double));
	call	memset@PLT	#
# is.cc:38: #pragma omp parallel for schedule(static)
	movq	32(%rsp), %rcx	# %sfp, data
	movq	56(%rsp), %rax	# %sfp, tmp263
	movq	%rbx, 152(%rsp)	# tmp432, MEM[(struct .omp_data_s.3 *)_190].sum
	movl	%r13d, 168(%rsp)	# tmp278, MEM[(struct .omp_data_s.3 *)_190].stride
	leaq	144(%rsp), %rsi	#, tmp296
	xorl	%edx, %edx	#
	leaq	_Z11prefix_sumsiiiPKfPd._omp_fn.0(%rip), %rdi	#,
	movq	%rsi, 48(%rsp)	# tmp296, %sfp
	movq	%rcx, 144(%rsp)	# data, MEM[(struct .omp_data_s.3 *)_190].data
	movq	%rax, 160(%rsp)	# tmp263, MEM <vector(2) int> [(int *)_190 + 16B]
	xorl	%ecx, %ecx	#
	call	GOMP_parallel@PLT	#
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	movl	44(%rsp), %r8d	# %sfp, _5
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	7(%r14), %edx	#, tmp300
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	movl	%r14d, %edi	# nx, tmp306
# is.cc:185: #pragma omp parallel
	movq	%rbx, 152(%rsp)	# tmp432, MEM[(struct .omp_data_s.16 *)_190].sum
	movl	%r13d, 184(%rsp)	# tmp278, MEM[(struct .omp_data_s.16 *)_190].stride
	movq	%r12, 144(%rsp)	# .result_ptr, MEM[(struct .omp_data_s.16 *)_190].result
	movq	48(%rsp), %rsi	# %sfp, tmp296
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	subl	%r13d, %r8d	# tmp278, _5
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	testl	%r14d, %r14d	# nx
	cmovns	%r14d, %edx	# tmp300,, nx, nx
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	sarl	$31, %edi	#, tmp306
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	sarl	$3, %edx	#, _83
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	shrl	$29, %edi	#, tmp307
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	(%rdx,%rdx,2), %ecx	#, _84
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	(%r14,%rdi), %edx	#, tmp308
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	sall	$3, %ecx	#, tmp305
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	andl	$7, %edx	#, tmp309
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	16(%rcx,%r8), %eax	#, _85
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	subl	%edi, %edx	# tmp307, _86
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	(%r8,%rcx), %edi	#, _135
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	addl	%edx, %edi	# _86, _134
	addl	%edx, %eax	# _86, _87
# is.cc:180:         sum_total[c] = sum[index(c, nx, ny, stride)];
	movslq	%edi, %rdi	# _134, _133
	cltq
# is.cc:180:         sum_total[c] = sum[index(c, nx, ny, stride)];
	vmovsd	(%rbx,%rdi,8), %xmm0	# *_131, *_131
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	8(%rcx,%r8), %edi	#, _117
	xorl	%ecx, %ecx	#
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	addl	%edx, %edi	# _86, _116
	xorl	%edx, %edx	#
# is.cc:180:         sum_total[c] = sum[index(c, nx, ny, stride)];
	movslq	%edi, %rdi	# _116, _115
# is.cc:180:         sum_total[c] = sum[index(c, nx, ny, stride)];
	vmovsd	%xmm0, 64(%rsp)	# *_131, sum_total[0]
	vmovsd	(%rbx,%rdi,8), %xmm0	# *_41, *_41
	leaq	_Z7segmentiiPKf._omp_fn.0(%rip), %rdi	#,
	vmovsd	%xmm0, 72(%rsp)	# *_41, sum_total[1]
	vmovsd	(%rbx,%rax,8), %xmm0	# *_10, *_10
# is.cc:185: #pragma omp parallel
	movq	56(%rsp), %rax	# %sfp, tmp263
	movq	%rax, 176(%rsp)	# tmp263, MEM <vector(2) int> [(int *)_190 + 32B]
	leaq	64(%rsp), %rax	#, tmp325
	movq	%rax, 160(%rsp)	# tmp325, MEM[(struct .omp_data_s.16 *)_190].sum_total
	movq	.LC1(%rip), %rax	#, tmp443
# is.cc:180:         sum_total[c] = sum[index(c, nx, ny, stride)];
	vmovsd	%xmm0, 80(%rsp)	# *_10, sum_total[2]
# is.cc:185: #pragma omp parallel
	movq	%rax, 168(%rsp)	# tmp443, MEM[(struct .omp_data_s.16 *)_190].global_best_err
	call	GOMP_parallel@PLT	#
# is.cc:253:         const int hx = result.x1 - result.x0;
	movl	12(%r12), %eax	# <retval>.x1, _12
# is.cc:253:         const int hx = result.x1 - result.x0;
	movl	4(%r12), %edx	# <retval>.x0, _13
# is.cc:254:         const int hy = result.y1 - result.y0;
	movl	(%r12), %esi	# <retval>.y0, _15
# is.cc:254:         const int hy = result.y1 - result.y0;
	movl	8(%r12), %ecx	# <retval>.y1, hy_64
# is.cc:256:         const double n_inner = hx * hy;
	vxorps	%xmm3, %xmm3, %xmm3	# tmp433
# is.cc:253:         const int hx = result.x1 - result.x0;
	movl	%eax, %edi	# _12, hx_63
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	movl	%eax, %r8d	# _12, tmp342
	movl	%edx, %r9d	# _13, tmp355
# is.cc:254:         const int hy = result.y1 - result.y0;
	subl	%esi, %ecx	# _15, hy_64
# is.cc:253:         const int hx = result.x1 - result.x0;
	subl	%edx, %edi	# _13, hx_63
# is.cc:256:         const double n_inner = hx * hy;
	imull	%ecx, %edi	# hy_64, _16
# is.cc:257:         const double n_outer = nx * ny - n_inner;
	movl	%r14d, %ecx	# nx, nx
	imull	%r15d, %ecx	# ny, nx
# is.cc:256:         const double n_inner = hx * hy;
	vcvtsi2sdl	%edi, %xmm3, %xmm6	# _16, tmp433, tmp434
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	7(%rax), %edi	#, tmp336
# is.cc:257:         const double n_outer = nx * ny - n_inner;
	vcvtsi2sdl	%ecx, %xmm3, %xmm3	# _17, tmp433, tmp435
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	movl	8(%r12), %ecx	# <retval>.y1, _14
# is.cc:257:         const double n_outer = nx * ny - n_inner;
	vsubsd	%xmm6, %xmm3, %xmm3	# n_inner, _18, n_outer
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	imull	%r13d, %ecx	# tmp278, _14
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	testl	%eax, %eax	# _12
	cmovns	%eax, %edi	# tmp336,, _12, _12
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	sarl	$31, %r8d	#, tmp342
	shrl	$29, %r8d	#, tmp343
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	sarl	$3, %edi	#, _102
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	addl	%r8d, %eax	# tmp343, tmp344
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	(%rdi,%rdi,2), %edi	#, _103
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	andl	$7, %eax	#, tmp345
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	sall	$3, %edi	#, tmp341
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	subl	%r8d, %eax	# tmp343, _105
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	testl	%edx, %edx	# _13
	leal	7(%rdx), %r8d	#, tmp349
	cmovns	%edx, %r8d	# tmp349,, _13, _13
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	imull	%r13d, %esi	# tmp278, _90
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	sarl	$31, %r9d	#, tmp355
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	sarl	$3, %r8d	#, _94
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	shrl	$29, %r9d	#, tmp356
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	(%r8,%r8,2), %r8d	#, _95
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	addl	%r9d, %edx	# tmp356, tmp357
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	sall	$3, %r8d	#, tmp354
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	andl	$7, %edx	#, tmp358
	subl	%r9d, %edx	# tmp356, _97
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	(%rsi,%r8), %r9d	#, _202
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	addl	%edx, %r9d	# _97, _201
# is.cc:262:         const double tl = sum[index(c, result.x0, result.y0, stride)];
	movslq	%r9d, %r10	# _201, _200
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	(%rcx,%rdi), %r9d	#, _212
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	addl	%eax, %r9d	# _105, _213
# is.cc:264:         const double sum_inner = (br + tl) - (tr + bl);
	vmovsd	(%rbx,%r10,8), %xmm1	# *_198, *_198
# is.cc:259:         const double br = sum[index(c, result.x1, result.y1, stride)];
	movslq	%r9d, %r9	# _213, _214
# is.cc:264:         const double sum_inner = (br + tl) - (tr + bl);
	vaddsd	(%rbx,%r9,8), %xmm1, %xmm1	# *_216, *_198, _196
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	(%rsi,%rdi), %r9d	#, _225
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	addl	%eax, %r9d	# _105, _226
# is.cc:261:         const double tr = sum[index(c, result.x1, result.y0, stride)];
	movslq	%r9d, %r10	# _226, _206
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	(%r8,%rcx), %r9d	#, _218
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	addl	%edx, %r9d	# _97, _219
# is.cc:264:         const double sum_inner = (br + tl) - (tr + bl);
	vmovsd	(%rbx,%r10,8), %xmm0	# *_204, *_204
# is.cc:260:         const double bl = sum[index(c, result.x0, result.y1, stride)];
	movslq	%r9d, %r9	# _219, _220
# is.cc:264:         const double sum_inner = (br + tl) - (tr + bl);
	vaddsd	(%rbx,%r9,8), %xmm0, %xmm0	# *_222, *_204, _195
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	8(%rcx,%rdi), %r9d	#, _178
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	addl	%eax, %r9d	# _105, _177
# is.cc:259:         const double br = sum[index(c, result.x1, result.y1, stride)];
	movslq	%r9d, %r9	# _177, _176
# is.cc:264:         const double sum_inner = (br + tl) - (tr + bl);
	vsubsd	%xmm0, %xmm1, %xmm1	# _195, _196, sum_inner
# is.cc:265:         const double sum_outer = sum_total[c] - sum_inner;
	vmovsd	64(%rsp), %xmm0	# sum_total[0], sum_total[0]
	vsubsd	%xmm1, %xmm0, %xmm0	# sum_inner, sum_total[0], sum_outer_192
# is.cc:267:         result.inner[c] = sum_inner / n_inner;
	vdivsd	%xmm6, %xmm1, %xmm1	# n_inner, sum_inner, _191
# is.cc:268:         result.outer[c] = sum_outer / n_outer;
	vdivsd	%xmm3, %xmm0, %xmm2	# n_outer, sum_outer_192, _188
# is.cc:259:         const double br = sum[index(c, result.x1, result.y1, stride)];
	vmovsd	(%rbx,%r9,8), %xmm0	# *_174, br
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	8(%rcx,%r8), %r9d	#, _172
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	addl	%edx, %r9d	# _97, _171
# is.cc:260:         const double bl = sum[index(c, result.x0, result.y1, stride)];
	movslq	%r9d, %r9	# _171, _170
# is.cc:260:         const double bl = sum[index(c, result.x0, result.y1, stride)];
	vmovsd	(%rbx,%r9,8), %xmm4	# *_168, bl
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	8(%rsi,%rdi), %r9d	#, _165
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	addl	%eax, %r9d	# _105, _164
# is.cc:261:         const double tr = sum[index(c, result.x1, result.y0, stride)];
	movslq	%r9d, %r9	# _164, _163
# is.cc:261:         const double tr = sum[index(c, result.x1, result.y0, stride)];
	vmovsd	(%rbx,%r9,8), %xmm7	# *_161, tr
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	8(%rsi,%r8), %r9d	#, _159
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	addl	%edx, %r9d	# _97, _158
# is.cc:262:         const double tl = sum[index(c, result.x0, result.y0, stride)];
	movslq	%r9d, %r9	# _158, _157
# is.cc:262:         const double tl = sum[index(c, result.x0, result.y0, stride)];
	vmovsd	(%rbx,%r9,8), %xmm8	# *_155, tl
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	16(%rcx,%rdi), %r9d	#, _104
	leal	16(%rcx,%r8), %ecx	#, _96
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	addl	%eax, %r9d	# _105, _106
# is.cc:259:         const double br = sum[index(c, result.x1, result.y1, stride)];
	movslq	%r9d, %r9	# _106, _19
# is.cc:264:         const double sum_inner = (br + tl) - (tr + bl);
	vaddsd	%xmm4, %xmm7, %xmm5	# bl, tr, _152
# is.cc:264:         const double sum_inner = (br + tl) - (tr + bl);
	vaddsd	%xmm0, %xmm8, %xmm9	# br, tl, _153
	vmovhpd	(%rbx,%r9,8), %xmm0, %xmm0	# *_21, br, _235
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	16(%rsi,%r8), %r9d	#, _88
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	addl	%edx, %r9d	# _97, _89
	addl	%ecx, %edx	# _96, _98
# is.cc:260:         const double bl = sum[index(c, result.x0, result.y1, stride)];
	movslq	%edx, %rdx	# _98, _22
# is.cc:262:         const double tl = sum[index(c, result.x0, result.y0, stride)];
	movslq	%r9d, %r9	# _89, _28
# is.cc:264:         const double sum_inner = (br + tl) - (tr + bl);
	vmovhpd	(%rbx,%rdx,8), %xmm4, %xmm4	# *_24, bl, _238
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	leal	16(%rsi,%rdi), %edx	#, _92
# is.cc:264:         const double sum_inner = (br + tl) - (tr + bl);
	vmovhpd	(%rbx,%r9,8), %xmm8, %xmm8	# *_30, tl, _236
# is.cc:264:         const double sum_inner = (br + tl) - (tr + bl);
	vsubsd	%xmm5, %xmm9, %xmm9	# _152, _153, sum_inner_151
# is.cc:29:     return y * stride + c * 8 + x / 8 * 24 + x % 8;
	addl	%edx, %eax	# _92, _93
# is.cc:265:         const double sum_outer = sum_total[c] - sum_inner;
	vmovsd	72(%rsp), %xmm5	# sum_total[1], sum_total[1]
# is.cc:271:     std::free(sum);
	movq	%rbx, %rdi	# tmp432,
# is.cc:261:         const double tr = sum[index(c, result.x1, result.y0, stride)];
	cltq
# is.cc:264:         const double sum_inner = (br + tl) - (tr + bl);
	vmovhpd	(%rbx,%rax,8), %xmm7, %xmm7	# *_27, tr, _239
# is.cc:264:         const double sum_inner = (br + tl) - (tr + bl);
	vaddpd	%xmm8, %xmm0, %xmm0	# _236, _235, vect__153.189_237
# is.cc:265:         const double sum_outer = sum_total[c] - sum_inner;
	vsubsd	%xmm9, %xmm5, %xmm5	# sum_inner_151, sum_total[1], sum_outer_149
# is.cc:264:         const double sum_inner = (br + tl) - (tr + bl);
	vaddpd	%xmm7, %xmm4, %xmm4	# _239, _238, vect__152.190_240
# is.cc:268:         result.outer[c] = sum_outer / n_outer;
	vdivsd	%xmm3, %xmm5, %xmm5	# n_outer, sum_outer_149, _145
# is.cc:264:         const double sum_inner = (br + tl) - (tr + bl);
	vsubpd	%xmm4, %xmm0, %xmm0	# vect__152.190_240, vect__153.189_237, vect_sum_inner_151.191
# is.cc:265:         const double sum_outer = sum_total[c] - sum_inner;
	vmovsd	80(%rsp), %xmm4	# sum_total[2], sum_total[2]
	vunpckhpd	%xmm0, %xmm0, %xmm7	# vect_sum_inner_151.191, _242
	vsubsd	%xmm7, %xmm4, %xmm4	# _242, sum_total[2], sum_outer
# is.cc:267:         result.inner[c] = sum_inner / n_inner;
	vmovddup	%xmm6, %xmm7	# n_inner, _243
	vdivpd	%xmm7, %xmm0, %xmm0	# _243, vect_sum_inner_151.191, vect__148.192_244
# is.cc:268:         result.outer[c] = sum_outer / n_outer;
	vdivsd	%xmm3, %xmm4, %xmm4	# n_outer, sum_outer, _36
# is.cc:267:         result.inner[c] = sum_inner / n_inner;
	vcvtpd2psx	%xmm0, %xmm0	# vect__148.192_244, vect__147.193_245
# is.cc:267:         result.inner[c] = sum_inner / n_inner;
	vmovlps	%xmm0, 32(%r12)	# vect__147.193_245, MEM <vector(2) float> [(float *)&<retval> + 32B]
# is.cc:268:         result.outer[c] = sum_outer / n_outer;
	vunpcklpd	%xmm5, %xmm2, %xmm0	# _145, _188, tmp426
	vunpcklpd	%xmm1, %xmm4, %xmm1	# _191, _36, tmp425
	vinsertf64x2	$0x1, %xmm1, %ymm0, %ymm0	# tmp425, tmp426, _139
	vcvtpd2psy	%ymm0, %xmm0	# _139, vect__187.186_140
# is.cc:268:         result.outer[c] = sum_outer / n_outer;
	vmovups	%xmm0, 16(%r12)	# vect__187.186_140, MEM <vector(4) float> [(float *)&<retval> + 16B]
# is.cc:271:     std::free(sum);
	vzeroupper
	call	free@PLT	#
# is.cc:273: }
	leaq	-40(%rbp), %rsp	#,
	movq	%r12, %rax	# .result_ptr,
	popq	%rbx	#
	popq	%r12	#
	popq	%r13	#
	popq	%r14	#
	popq	%r15	#
	popq	%rbp	#
	.cfi_def_cfa 7, 8
	ret	
	.cfi_endproc
.LFE8764:
	.size	_Z7segmentiiPKf, .-_Z7segmentiiPKf
	.set	.LC1,.LC2
	.section	.rodata
	.align 64
.LC2:
	.long	0
	.long	2146435072
	.long	0
	.long	2146435072
	.long	0
	.long	2146435072
	.long	0
	.long	2146435072
	.long	0
	.long	2146435072
	.long	0
	.long	2146435072
	.long	0
	.long	2146435072
	.long	0
	.long	2146435072
	.align 64
.LC3:
	.long	0
	.long	-2147483648
	.long	0
	.long	-1074790400
	.long	0
	.long	-1073741824
	.long	0
	.long	-1073217536
	.long	0
	.long	-1072693248
	.long	0
	.long	-1072431104
	.long	0
	.long	-1072168960
	.long	0
	.long	-1071906816
	.align 64
.LC4:
	.long	1
	.long	1
	.long	1
	.long	1
	.long	1
	.long	1
	.long	1
	.long	1
	.long	1
	.long	1
	.long	1
	.long	1
	.long	1
	.long	1
	.long	1
	.long	1
	.ident	"GCC: (GNU) 15.2.0"
	.section	.note.GNU-stack,"",@progbits
