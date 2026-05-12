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
	.type	_Z20prefix_sums_borderediiiPKfPPdS2_._omp_fn.0, @function
_Z20prefix_sums_borderediiiPKfPPdS2_._omp_fn.0:
.LFB7577:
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
	movl	%eax, %r12d	# _20, _20
	call	omp_get_thread_num@PLT	#
	xorl	%edx, %edx	# tmp152
	movl	%eax, %ecx	#, _21
	movl	$3, %eax	#, q.3_22
	idivl	%r12d	# _20
# is.cc:55: #pragma omp parallel for schedule(static)
	cmpl	%edx, %ecx	# tmp152, _21
	leal	1(%rax), %esi	#, tmp181
	cmovl	%esi, %eax	# tmp181,, q.3_1
	movl	$0, %esi	#, tmp183
	cmovl	%esi, %edx	# tmp152,, tmp183, tt.4_2
	imull	%eax, %ecx	# q.3_1, _25
	addl	%ecx, %edx	# _25, _26
	addl	%edx, %eax	# _26, _27
	movl	%eax, -68(%rbp)	# _27, %sfp
	cmpl	%eax, %edx	# _27, _26
	jge	.L14	#,
	movl	24(%rbx), %esi	# *.omp_data_i_13(D).ny, ny
	testl	%esi, %esi	# ny
	jle	.L14	#,
	movl	28(%rbx), %ecx	# *.omp_data_i_13(D).nx, nx
	testl	%ecx, %ecx	# nx
	jle	.L14	#,
	movq	(%rbx), %rdi	# *.omp_data_i_13(D).data, *.omp_data_i_13(D).data
# is.cc:61:             double *sum_row = sum[c] + static_cast<std::size_t>(y) * stride;
	movslq	32(%rbx), %r10	# *.omp_data_i_13(D).stride, _119
	vmovq	16(%rbx), %xmm6	# *.omp_data_i_13(D).square_sum, square_sum
	movslq	%edx, %rdx	# _26, ivtmp.83
	vmovq	8(%rbx), %xmm5	# *.omp_data_i_13(D).sum, sum
	leal	1(%rsi), %r15d	#, _77
	vxorps	%xmm3, %xmm3, %xmm3	# tmp187
	leal	1(%rcx), %r9d	#, _123
	movq	%rdx, %rsi	# ivtmp.83, ivtmp.83
	leaq	(%rdi,%rdx,4), %rdi	#, ivtmp.88
	movq	%rdi, -56(%rbp)	# ivtmp.88, %sfp
	movslq	%ecx, %rdi	# nx, _120
	leaq	(%rdi,%rdi,2), %r14	#, _118
	salq	$3, %r10	#, _105
	leaq	0(,%r14,4), %rax	#, tmp164
	.p2align 4
	.p2align 3
.L7:
	vmovq	%xmm5, %rcx	# sum, sum
# is.cc:57:         for (int y = 1; y <= ny; ++y) {
	movq	-56(%rbp), %r14	# %sfp, ivtmp.72
	movq	%rsi, -64(%rbp)	# ivtmp.83, %sfp
	movl	$1, %r13d	#, y
	movq	(%rcx,%rsi,8), %rbx	# MEM[(double * *)sum_15 + ivtmp.83_76 * 8], ivtmp.75
	vmovq	%xmm6, %rcx	# square_sum, square_sum
	movq	(%rcx,%rsi,8), %r11	# MEM[(double * *)square_sum_14 + ivtmp.83_76 * 8], ivtmp.78
	movq	%rax, %rcx	# tmp164, tmp164
	leaq	(%rbx,%r10), %r8	#, ivtmp.77
	leaq	(%rbx,%r10), %rsi	#, ivtmp.75
	movq	%rbx, %r12	# ivtmp.75, ivtmp.75
	leaq	(%r11,%r10), %rdi	#, ivtmp.79
	leaq	(%r11,%r10), %rax	#, ivtmp.78
	movq	%r11, %rbx	# ivtmp.78, ivtmp.78
	movq	%r8, %r11	# ivtmp.77, ivtmp.77
	movq	%rdi, %r8	# ivtmp.79, ivtmp.79
	.p2align 4
	.p2align 3
.L5:
# is.cc:59:             double row_sq_sum = 0.0;
	vxorpd	%xmm2, %xmm2, %xmm2	# row_sq_sum
# is.cc:57:         for (int y = 1; y <= ny; ++y) {
	movq	%r14, %rdi	# ivtmp.72, ivtmp.56
	movl	$1, %edx	#, ivtmp.55
# is.cc:58:             double row_sum = 0.0;
	vmovapd	%xmm2, %xmm1	#, row_sum
	.p2align 6
	.p2align 4
	.p2align 3
.L6:
# is.cc:71:                 const double v = data[input_index(c, x - 1, y - 1, nx)];
	vcvtss2sd	(%rdi), %xmm3, %xmm0	# MEM[(const float *)_142], tmp187, tmp188
# is.cc:70:             for (int x = 1; x <= nx; ++x) {
	addq	$12, %rdi	#, ivtmp.56
# is.cc:72:                 row_sum += v;
	vaddsd	%xmm0, %xmm1, %xmm1	# v, row_sum, row_sum
# is.cc:73:                 row_sq_sum += v * v;
	vmulsd	%xmm0, %xmm0, %xmm0	# v, v, _53
# is.cc:73:                 row_sq_sum += v * v;
	vaddsd	%xmm0, %xmm2, %xmm2	# _53, row_sq_sum, row_sq_sum
# is.cc:75:                 sum_row[x] = sum_prev[x] + row_sum;
	vaddsd	(%r12,%rdx,8), %xmm1, %xmm0	# MEM[(const double *)_144 + ivtmp.55_131 * 8], row_sum, _59
# is.cc:75:                 sum_row[x] = sum_prev[x] + row_sum;
	vmovsd	%xmm0, (%r11,%rdx,8)	# _59, MEM[(double *)_147 + ivtmp.55_131 * 8]
# is.cc:76:                 sq_row[x] = sq_prev[x] + row_sq_sum;
	vaddsd	(%rbx,%rdx,8), %xmm2, %xmm0	# MEM[(const double *)_129 + ivtmp.55_131 * 8], row_sq_sum, _64
# is.cc:76:                 sq_row[x] = sq_prev[x] + row_sq_sum;
	vmovsd	%xmm0, (%r8,%rdx,8)	# _64, MEM[(double *)_127 + ivtmp.55_131 * 8]
# is.cc:70:             for (int x = 1; x <= nx; ++x) {
	incq	%rdx	# ivtmp.55
	cmpq	%rdx, %r9	# ivtmp.55, _123
	jne	.L6	#,
# is.cc:57:         for (int y = 1; y <= ny; ++y) {
	incl	%r13d	# y
# is.cc:57:         for (int y = 1; y <= ny; ++y) {
	addq	%rcx, %r14	# tmp164, ivtmp.72
	movq	%rsi, %r12	# ivtmp.75, ivtmp.75
	addq	%r10, %r11	# _105, ivtmp.77
	movq	%rax, %rbx	# ivtmp.78, ivtmp.78
	addq	%r10, %r8	# _105, ivtmp.79
	cmpl	%r15d, %r13d	# _77, y
	je	.L13	#,
	addq	%r10, %rsi	# _105, ivtmp.75
	addq	%r10, %rax	# _105, ivtmp.78
	jmp	.L5	#
	.p2align 4
	.p2align 3
.L13:
	movq	-64(%rbp), %rsi	# %sfp, ivtmp.83
	addq	$4, -56(%rbp)	#, %sfp
	movq	%rcx, %rax	# tmp164, tmp164
	incq	%rsi	# ivtmp.83
	cmpl	%esi, -68(%rbp)	# ivtmp.83, %sfp
	jg	.L7	#,
.L14:
# is.cc:55: #pragma omp parallel for schedule(static)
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
.LFE7577:
	.size	_Z20prefix_sums_borderediiiPKfPPdS2_._omp_fn.0, .-_Z20prefix_sums_borderediiiPKfPPdS2_._omp_fn.0
	.section	.text.unlikely,"ax",@progbits
	.type	_ZL19alloc_aligned_planeii.part.0, @function
_ZL19alloc_aligned_planeii.part.0:
.LFB7580:
	.cfi_startproc
	pushq	%rbp	#
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
# is.cc:35:         throw std::bad_alloc {};
	movl	$8, %edi	#,
# is.cc:28: static inline double *alloc_aligned_plane(int rows, int stride) {
	movq	%rsp, %rbp	#,
	.cfi_def_cfa_register 6
# is.cc:35:         throw std::bad_alloc {};
	call	__cxa_allocate_exception@PLT	#
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/new:69:     bad_alloc() throw() { }
	leaq	16+_ZTVSt9bad_alloc(%rip), %rcx	#, tmp106
# is.cc:35:         throw std::bad_alloc {};
	movq	_ZNSt9bad_allocD1Ev@GOTPCREL(%rip), %rdx	#,
	leaq	_ZTISt9bad_alloc(%rip), %rsi	#,
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/new:69:     bad_alloc() throw() { }
	movq	%rcx, (%rax)	# tmp106, MEM[(struct bad_alloc *)_1].D.46505._vptr.exception
# is.cc:35:         throw std::bad_alloc {};
	movq	%rax, %rdi	# tmp104,
	call	__cxa_throw@PLT	#
	.cfi_endproc
.LFE7580:
	.size	_ZL19alloc_aligned_planeii.part.0, .-_ZL19alloc_aligned_planeii.part.0
	.text
	.p2align 4
	.type	_Z7segmentiiPKf._omp_fn.0, @function
_Z7segmentiiPKf._omp_fn.0:
.LFB7578:
	.cfi_startproc
	pushq	%rbp	#
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movl	$1, %ecx	#,
	movl	$1, %edx	#,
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
	movq	%rdi, %r13	# .omp_data_i, .omp_data_i
	andq	$-64, %rsp	#,
	subq	$832, %rsp	#,
# is.cc:254: #pragma omp parallel
	movl	60(%rdi), %eax	# *.omp_data_i_23(D).n_pixels, n_pixels
	movslq	56(%rdi), %r14	# *.omp_data_i_23(D).stride,
	leaq	816(%rsp), %r15	#, tmp1154
	leaq	824(%rsp), %r9	#, tmp1155
	movq	%r15, %r8	# tmp1154,
	movl	%eax, 200(%rsp)	# n_pixels, %sfp
	movl	52(%rdi), %eax	# *.omp_data_i_23(D).nx, nx
	movl	48(%rdi), %edi	# *.omp_data_i_23(D).ny, ny
	movl	%eax, 332(%rsp)	# nx, %sfp
# is.cc:259:         const __m512d sum_total_v0 = _mm512_set1_pd(sum_total[0]);
	movq	32(%r13), %rax	# *.omp_data_i_23(D).sum_total, _30
# is.cc:254: #pragma omp parallel
	movl	%edi, 292(%rsp)	# ny, %sfp
# is.cc:259:         const __m512d sum_total_v0 = _mm512_set1_pd(sum_total[0]);
	vmovsd	(%rax), %xmm7	# (*_30)[0], _31
# is.cc:260:         const __m512d sum_total_v1 = _mm512_set1_pd(sum_total[1]);
	vmovsd	8(%rax), %xmm6	# (*_30)[1], _33
# is.cc:261:         const __m512d sum_total_v2 = _mm512_set1_pd(sum_total[2]);
	vmovsd	16(%rax), %xmm5	# (*_30)[2], _35
# is.cc:263:         const __m512d square_sum_total_v0 = _mm512_set1_pd(square_sum_total[0]);
	movq	40(%r13), %rax	# *.omp_data_i_23(D).square_sum_total, _37
	vmovsd	(%rax), %xmm4	# (*_37)[0], _38
# is.cc:259:         const __m512d sum_total_v0 = _mm512_set1_pd(sum_total[0]);
	vmovsd	%xmm7, 704(%rsp)	# _31, %sfp
# is.cc:260:         const __m512d sum_total_v1 = _mm512_set1_pd(sum_total[1]);
	vmovsd	%xmm6, 640(%rsp)	# _33, %sfp
# is.cc:261:         const __m512d sum_total_v2 = _mm512_set1_pd(sum_total[2]);
	vmovsd	%xmm5, 576(%rsp)	# _35, %sfp
# is.cc:263:         const __m512d square_sum_total_v0 = _mm512_set1_pd(square_sum_total[0]);
	vmovsd	%xmm4, 512(%rsp)	# _38, %sfp
# is.cc:264:         const __m512d square_sum_total_v1 = _mm512_set1_pd(square_sum_total[1]);
	vmovsd	8(%rax), %xmm3	# (*_37)[1], _40
# is.cc:265:         const __m512d square_sum_total_v2 = _mm512_set1_pd(square_sum_total[2]);
	vmovsd	16(%rax), %xmm2	# (*_37)[2], _42
# is.cc:273: #pragma omp for schedule(dynamic)
	leal	1(%rdi), %eax	#, _46
	movslq	%eax, %rsi	# _46, _47
	movl	$1, %edi	#,
	movq	%r9, 72(%rsp)	# tmp1155, %sfp
# is.cc:264:         const __m512d square_sum_total_v1 = _mm512_set1_pd(square_sum_total[1]);
	vmovsd	%xmm3, 448(%rsp)	# _40, %sfp
# is.cc:265:         const __m512d square_sum_total_v2 = _mm512_set1_pd(square_sum_total[2]);
	vmovsd	%xmm2, 384(%rsp)	# _42, %sfp
	call	GOMP_loop_nonmonotonic_dynamic_start@PLT	#
	testb	%al, %al	# _49
	je	.L20	#,
	leaq	0(,%r14,8), %rax	#, _1340
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4028:     { __A, __A, __A, __A, __A, __A, __A, __A };
	vbroadcastsd	704(%rsp), %zmm16	# %sfp, _146
	vbroadcastsd	640(%rsp), %zmm15	# %sfp, _147
	vbroadcastsd	576(%rsp), %zmm14	# %sfp, _148
	vbroadcastsd	512(%rsp), %zmm13	# %sfp, _63
	vbroadcastsd	448(%rsp), %zmm12	# %sfp, _64
	vbroadcastsd	384(%rsp), %zmm10	# %sfp, _222
# is.cc:267:         double thread_best_error = std::numeric_limits<double>::infinity();
	vmovsd	.LC1(%rip), %xmm4	#, thread_best_error
	vmovapd	.LC2(%rip), %zmm25	#, v_row_best_err
	vmovapd	.LC5(%rip), %ymm28	#, tmp1194
	movq	%rax, 88(%rsp)	# _1340, %sfp
# is.cc:268:         Result thread_best {0, 0, 0, 0, {0, 0, 0}, {0, 0, 0}};
	movl	$0, 336(%rsp)	#, %sfp
	movl	$0, 344(%rsp)	#, %sfp
	movl	$0, 348(%rsp)	#, %sfp
	movl	$0, 368(%rsp)	#, %sfp
	movq	%r13, 192(%rsp)	# .omp_data_i, %sfp
	vxorps	%xmm26, %xmm26, %xmm26	# tmp1200
.L26:
	movq	816(%rsp), %rax	# .istart0.14, .istart0.16_50
	movl	292(%rsp), %ebx	# %sfp, ny
	movq	824(%rsp), %rdx	# .iend0.15, .iend0.15
	cmpl	%eax, %ebx	# .istart0.16_50, ny
	jl	.L25	#,
	decl	%edx	# _1299
	cmpl	%ebx, %edx	# ny, _1299
	movl	%edx, %esi	# _1299, _1299
	cmovg	%ebx, %esi	# _1299,, ny, _1299
# is.cc:275:             for (int hx = 1; hx <= nx; ++hx) {
	movl	332(%rsp), %ebx	# %sfp, nx
	testl	%ebx, %ebx	# nx
	jle	.L22	#,
# is.cc:302:                         sum[0] + static_cast<std::size_t>(y1) * stride;
	movq	192(%rsp), %rdi	# %sfp, .omp_data_i
	vmovsd	.LC3(%rip), %xmm27	#, tmp1159
# is.cc:551:                         consider_scalar_candidate(
	movl	%eax, 280(%rsp)	# .istart0.16_50, %sfp
# is.cc:285:                     ? _mm512_div_pd(
	vxorpd	%xmm11, %xmm11, %xmm11	# iftmp.5_3
# is.cc:165:         err += sse_inner + sse_outer;
	vxorpd	%xmm9, %xmm9, %xmm9	# tmp1180
# is.cc:306:                         square_sum[0] + static_cast<std::size_t>(y1) * stride;
	movq	24(%rdi), %rdx	# *.omp_data_i_23(D).square_sum, _82
# is.cc:302:                         sum[0] + static_cast<std::size_t>(y1) * stride;
	movq	16(%rdi), %rcx	# *.omp_data_i_23(D).sum, _71
# is.cc:551:                         consider_scalar_candidate(
	vmovq	40(%rdi), %xmm24	# *.omp_data_i_23(D).square_sum_total, _101
	vmovq	32(%rdi), %xmm30	# *.omp_data_i_23(D).sum_total, _102
# is.cc:324:                         square_sum[2] + static_cast<std::size_t>(y1) * stride;
	movq	16(%rdx), %r13	# (*_82)[2], _95
# is.cc:302:                         sum[0] + static_cast<std::size_t>(y1) * stride;
	movq	(%rcx), %r8	# (*_71)[0], _72
# is.cc:306:                         square_sum[0] + static_cast<std::size_t>(y1) * stride;
	movq	(%rdx), %r9	# (*_82)[0], _83
# is.cc:311:                         sum[1] + static_cast<std::size_t>(y1) * stride;
	movq	8(%rcx), %r11	# (*_71)[1], _86
# is.cc:315:                         square_sum[1] + static_cast<std::size_t>(y1) * stride;
	movq	8(%rdx), %r10	# (*_82)[1], _89
# is.cc:320:                         sum[2] + static_cast<std::size_t>(y1) * stride;
	movq	16(%rcx), %r12	# (*_71)[2], _92
	movslq	%eax, %rcx	# .istart0.16_50, _1428
	movl	%ebx, %eax	# nx, nx
	imulq	%r14, %rcx	# _890, ivtmp.355
	leal	-8(%rbx), %ebx	#, ivtmp.338
	movq	%r13, 144(%rsp)	# _95, %sfp
# is.cc:302:                         sum[0] + static_cast<std::size_t>(y1) * stride;
	movq	%r8, 184(%rsp)	# _72, %sfp
# is.cc:306:                         square_sum[0] + static_cast<std::size_t>(y1) * stride;
	movq	%r9, 176(%rsp)	# _83, %sfp
	leaq	8(%r8), %rdx	#, _305
# is.cc:311:                         sum[1] + static_cast<std::size_t>(y1) * stride;
	movq	%r11, 168(%rsp)	# _86, %sfp
# is.cc:315:                         square_sum[1] + static_cast<std::size_t>(y1) * stride;
	movq	%r10, 160(%rsp)	# _89, %sfp
# is.cc:320:                         sum[2] + static_cast<std::size_t>(y1) * stride;
	movq	%r12, 152(%rsp)	# _92, %sfp
	leaq	8(%r9), %rdi	#, _1266
	leaq	8(%r11), %r8	#, _1265
	leaq	8(%r10), %r9	#, _1264
	leaq	8(%r13), %r11	#, _1262
	leaq	8(%r12), %r10	#, _1263
	leal	1(%rax), %r12d	#, _266
.L23:
	movl	200(%rsp), %eax	# %sfp, ivtmp.311
	vmovd	%r12d, %xmm29	# _266, _1388
# is.cc:551:                         consider_scalar_candidate(
	vmovq	%xmm24, 272(%rsp)	# _101, %sfp
	movl	%ebx, 204(%rsp)	# ivtmp.338, %sfp
	subl	280(%rsp), %eax	# %sfp, ivtmp.311
	vmovq	%xmm30, 264(%rsp)	# _102, %sfp
	movq	$1, 256(%rsp)	#, %sfp
	movq	%rcx, 64(%rsp)	# ivtmp.355, %sfp
	vmovq	%xmm29, 80(%rsp)	# _1388, %sfp
	movq	%r15, 56(%rsp)	# tmp1154, %sfp
	movl	%ebx, 52(%rsp)	# ivtmp.338, %sfp
	movl	%r12d, 48(%rsp)	# _266, %sfp
	vmovq	%r14, %xmm24	# _890, _890
	vmovd	%esi, %xmm30	# _1300, _1300
	vmovq	%r8, %xmm31	# _1265, _1265
	vmovq	%r9, %xmm29	# _1264, _1264
	movl	%eax, 328(%rsp)	# ivtmp.311, %sfp
	leaq	0(,%rcx,8), %rax	#, _1449
	leaq	(%rdx,%rax), %r13	#, ivtmp.313
	movq	%r13, 232(%rsp)	# ivtmp.313, %sfp
	leaq	(%rdi,%rax), %r13	#, ivtmp.317
	movq	%r13, 248(%rsp)	# ivtmp.317, %sfp
	leaq	(%r8,%rax), %r13	#, ivtmp.321
	movq	%r13, 240(%rsp)	# ivtmp.321, %sfp
	leaq	(%r9,%rax), %r13	#, ivtmp.325
	movq	%r13, 224(%rsp)	# ivtmp.325, %sfp
	leaq	(%r10,%rax), %r13	#, ivtmp.329
	movq	%r13, 216(%rsp)	# ivtmp.329, %sfp
	leaq	(%r11,%rax), %r13	#, ivtmp.333
	movq	%r13, 208(%rsp)	# ivtmp.333, %sfp
	movq	184(%rsp), %r13	# %sfp, _72
	addq	%rax, %r13	# _1449, ivtmp.280
	movq	%r13, 96(%rsp)	# ivtmp.280, %sfp
	movq	176(%rsp), %r13	# %sfp, _83
	addq	%rax, %r13	# _1449, ivtmp.284
	movq	%r13, 104(%rsp)	# ivtmp.284, %sfp
	movq	168(%rsp), %r13	# %sfp, _86
	addq	%rax, %r13	# _1449, ivtmp.288
	movq	%r13, 112(%rsp)	# ivtmp.288, %sfp
	movq	160(%rsp), %r13	# %sfp, _89
	addq	%rax, %r13	# _1449, ivtmp.292
	movq	%r13, 136(%rsp)	# ivtmp.292, %sfp
	movq	152(%rsp), %r13	# %sfp, _92
	addq	%rax, %r13	# _1449, ivtmp.296
	movq	%r13, 128(%rsp)	# ivtmp.296, %sfp
	movq	144(%rsp), %r13	# %sfp, _95
	addq	%r13, %rax	# _95, ivtmp.300
	movq	%rax, 120(%rsp)	# ivtmp.300, %sfp
	movl	332(%rsp), %eax	# %sfp, nx
	movl	%eax, 360(%rsp)	# nx, %sfp
	movq	%rdx, 40(%rsp)	# _305, %sfp
	movq	%rdi, 32(%rsp)	# _1266, %sfp
	movq	%r10, 24(%rsp)	# _1263, %sfp
	movq	%r11, 16(%rsp)	# _1262, %sfp
.L90:
	movq	256(%rsp), %rax	# %sfp, ivtmp.339
# is.cc:276:                 const int n_inner = hx * hy;
	movl	328(%rsp), %ebx	# %sfp, ivtmp.311
	movl	%eax, 284(%rsp)	# ivtmp.339, %sfp
	movl	%eax, 340(%rsp)	# tmp1398, %sfp
	movl	200(%rsp), %eax	# %sfp, n_inner
	subl	%ebx, %eax	# ivtmp.311, n_inner
# is.cc:285:                     ? _mm512_div_pd(
	testl	%ebx, %ebx	# ivtmp.311
	jle	.L208	#,
# is.cc:285:                     ? _mm512_div_pd(
	vcvtsi2sdl	328(%rsp), %xmm26, %xmm7	# %sfp, tmp1200, tmp1203
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13878:   return (__m512d) ((__v8df)__M / (__v8df)__V);
	vdivsd	%xmm7, %xmm27, %xmm7	# _491, tmp1159, _1251
	vbroadcastsd	%xmm7, %zmm7	# _1251, iftmp.5_3
.L119:
# is.cc:280:                 const __m512d v_inv_n_inner = _mm512_div_pd(
	vcvtsi2sdl	%eax, %xmm26, %xmm6	# n_inner, tmp1200, tmp1201
	movq	256(%rsp), %rax	# %sfp, ivtmp.339
	movq	184(%rsp), %r13	# %sfp, _72
	movq	168(%rsp), %r11	# %sfp, _86
	movq	176(%rsp), %r14	# %sfp, _83
	movq	144(%rsp), %r10	# %sfp, _95
	movq	160(%rsp), %rbx	# %sfp, _89
	movq	152(%rsp), %r12	# %sfp, _92
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13878:   return (__m512d) ((__v8df)__M / (__v8df)__V);
	movq	232(%rsp), %rdx	# %sfp, ivtmp.281
	movq	208(%rsp), %r9	# %sfp, ivtmp.301
	vdivsd	%xmm6, %xmm27, %xmm5	# _59, tmp1159, _1250
	movq	216(%rsp), %r8	# %sfp, ivtmp.297
	movq	248(%rsp), %rcx	# %sfp, ivtmp.285
	salq	$3, %rax	#, _1392
	leaq	0(%r13,%rax), %rsi	#, ivtmp.283
	leaq	(%r11,%rax), %rdi	#, ivtmp.291
	movq	%r10, %r15	# ivtmp.302, ivtmp.302
	movq	%rsi, 776(%rsp)	# ivtmp.283, %sfp
	leaq	(%r14,%rax), %rsi	#, ivtmp.287
	movq	%rdi, 640(%rsp)	# ivtmp.291, %sfp
	leaq	(%r12,%rax), %rdi	#, ivtmp.299
	movq	%rsi, 800(%rsp)	# ivtmp.287, %sfp
	leaq	(%rbx,%rax), %rsi	#, ivtmp.295
	addq	%r10, %rax	# _95, ivtmp.303
	movq	%rdi, 384(%rsp)	# ivtmp.299, %sfp
	movq	%rax, 704(%rsp)	# ivtmp.303, %sfp
	movq	120(%rsp), %rax	# %sfp, ivtmp.300
	movq	%rsi, 512(%rsp)	# ivtmp.295, %sfp
	movq	224(%rsp), %rdi	# %sfp, ivtmp.293
	movq	240(%rsp), %rsi	# %sfp, ivtmp.289
	movq	%rax, 808(%rsp)	# ivtmp.300, %sfp
	movq	128(%rsp), %rax	# %sfp, ivtmp.296
	vbroadcastsd	%xmm5, %zmm5	# _1250, _145
	movq	%rax, 448(%rsp)	# ivtmp.296, %sfp
	movq	136(%rsp), %rax	# %sfp, ivtmp.292
	movq	%rax, 576(%rsp)	# ivtmp.292, %sfp
	movq	112(%rsp), %rax	# %sfp, ivtmp.288
	movq	%rax, 792(%rsp)	# ivtmp.288, %sfp
	movq	104(%rsp), %rax	# %sfp, ivtmp.284
	movq	%rax, 784(%rsp)	# ivtmp.284, %sfp
	movq	96(%rsp), %rax	# %sfp, ivtmp.280
	movq	%rax, 768(%rsp)	# ivtmp.280, %sfp
	movl	280(%rsp), %eax	# %sfp, hy
	movl	%eax, 364(%rsp)	# hy, %sfp
	movl	204(%rsp), %eax	# %sfp, _1255
	movq	%r11, 376(%rsp)	# ivtmp.290, %sfp
# is.cc:291:                 for (int y0 = 0; y0 + hy <= ny; ++y0) {
	movl	$0, 372(%rsp)	#, %sfp
	movq	%rdx, 352(%rsp)	# ivtmp.281, %sfp
	movq	88(%rsp), %r11	# %sfp, _1340
	andl	$-8, %eax	#, _1255
	movl	%eax, 288(%rsp)	# _1255, %sfp
	.p2align 4
	.p2align 3
.L89:
# is.cc:328:                     for (; x0 + 7 < x_limit; x0 += 8) {
	cmpl	$7, 360(%rsp)	#, %sfp
	jle	.L209	#,
	movl	328(%rsp), %edx	# %sfp,
# is.cc:296:                         _mm512_set1_pd(std::numeric_limits<double>::infinity());
	vmovq	%r11, %xmm17	# _1340, _1340
	movq	%rcx, 320(%rsp)	# ivtmp.285, %sfp
	movq	352(%rsp), %r11	# %sfp, ivtmp.281
# is.cc:325:                     const double *sq2_row_y0 =
	movl	$7, %eax	#, ivtmp.210
# is.cc:296:                         _mm512_set1_pd(std::numeric_limits<double>::infinity());
	movq	%r15, 352(%rsp)	# ivtmp.302, %sfp
# is.cc:297:                     __m512i v_row_best_x0 = _mm512_setzero_si512();
	vpxord	%xmm19, %xmm19, %xmm19	# v_row_best_x0
# is.cc:296:                         _mm512_set1_pd(std::numeric_limits<double>::infinity());
	vmovapd	%zmm25, %zmm3	# v_row_best_err, v_row_best_err
	testl	%edx, %edx	#
	jle	.L115	#,
	.p2align 4
	.p2align 3
.L114:
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	movq	776(%rsp), %r15	# %sfp, ivtmp.283
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:9335:   return *(__m512d_u *)__P;
	vmovupd	-56(%r13,%rax,8), %zmm0	# MEM[(__m512d_u * {ref-all})sum0_row_y0_81 + -56B + ivtmp.248_511 * 8], _202
	vmovupd	-56(%r11,%rax,8), %zmm1	# MEM[(__m512d_u * {ref-all})_526 + -56B + ivtmp.248_511 * 8], _199
# is.cc:118:     return _mm512_setr_epi64(
	leaq	-3(%rax), %rdx	#, _519
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	movq	800(%rsp), %r10	# %sfp, ivtmp.287
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:9335:   return *(__m512d_u *)__P;
	movq	320(%rsp), %rcx	# %sfp, ivtmp.285
	vmovupd	-56(%rdi,%rax,8), %zmm8	# MEM[(__m512d_u * {ref-all})_594 + -56B + ivtmp.248_511 * 8], _186
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	-56(%r15,%rax,8), %zmm0, %zmm0	# MEM[(__m512d_u * {ref-all})_611 + -56B + ivtmp.248_511 * 8], _202, _208
	movq	768(%rsp), %r15	# %sfp, ivtmp.280
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:9335:   return *(__m512d_u *)__P;
	vmovupd	-56(%rcx,%rax,8), %zmm2	# MEM[(__m512d_u * {ref-all})_608 + -56B + ivtmp.248_511 * 8], _211
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	-56(%r15,%rax,8), %zmm1, %zmm1	# MEM[(__m512d_u * {ref-all})sum0_row_y1_77 + -56B + ivtmp.248_511 * 8], _199, _209
	movq	784(%rsp), %r15	# %sfp, ivtmp.284
	vsubpd	-56(%r15,%rax,8), %zmm2, %zmm2	# MEM[(__m512d_u * {ref-all})sq0_row_y1_84 + -56B + ivtmp.248_511 * 8], _211, _207
	movq	640(%rsp), %r15	# %sfp, ivtmp.291
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13698:   return (__m512d) ((__v8df)__A + (__v8df)__B);
	vaddpd	%zmm1, %zmm0, %zmm0	# _209, _208, _210
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:9335:   return *(__m512d_u *)__P;
	vmovupd	-56(%r14,%rax,8), %zmm1	# MEM[(__m512d_u * {ref-all})sq0_row_y0_85 + -56B + ivtmp.248_511 * 8], _205
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	-56(%r10,%rax,8), %zmm1, %zmm1	# MEM[(__m512d_u * {ref-all})_320 + -56B + ivtmp.248_511 * 8], _205, _206
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:9335:   return *(__m512d_u *)__P;
	movq	376(%rsp), %r10	# %sfp, ivtmp.290
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13818:   return (__m512d) ((__v8df)__A * (__v8df)__B);
	vmulpd	%zmm0, %zmm5, %zmm22	# _210, _145, _175
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13698:   return (__m512d) ((__v8df)__A + (__v8df)__B);
	vaddpd	%zmm2, %zmm1, %zmm1	# _207, _206, _174
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:14500:   return (__m512d) __builtin_ia32_vfnmaddpd512_mask ((__v8df) __A,
	vfnmadd132pd	%zmm0, %zmm1, %zmm22	# _210, _174, tmp1044
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	%zmm0, %zmm16, %zmm0	# _210, _146, _34
	vsubpd	%zmm1, %zmm13, %zmm1	# _174, _63, _36
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13818:   return (__m512d) ((__v8df)__A * (__v8df)__B);
	vmulpd	%zmm0, %zmm7, %zmm2	# _34, iftmp.5_3, _39
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:14500:   return (__m512d) __builtin_ia32_vfnmaddpd512_mask ((__v8df) __A,
	vfnmadd132pd	%zmm2, %zmm1, %zmm0	# _39, _36, tmp1050
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:9335:   return *(__m512d_u *)__P;
	vmovupd	-56(%r10,%rax,8), %zmm1	# MEM[(__m512d_u * {ref-all})sum1_row_y0_88 + -56B + ivtmp.248_511 * 8], _178
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	movq	792(%rsp), %r10	# %sfp, ivtmp.288
	vsubpd	-56(%r15,%rax,8), %zmm1, %zmm1	# MEM[(__m512d_u * {ref-all})_598 + -56B + ivtmp.248_511 * 8], _178, _180
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:9335:   return *(__m512d_u *)__P;
	vmovupd	-56(%rsi,%rax,8), %zmm2	# MEM[(__m512d_u * {ref-all})_600 + -56B + ivtmp.248_511 * 8], _171
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	movq	512(%rsp), %r15	# %sfp, ivtmp.295
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13698:   return (__m512d) ((__v8df)__A + (__v8df)__B);
	vaddpd	%zmm22, %zmm0, %zmm0	# tmp1044, tmp1050, _43
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	-56(%r10,%rax,8), %zmm2, %zmm2	# MEM[(__m512d_u * {ref-all})sum1_row_y1_87 + -56B + ivtmp.248_511 * 8], _171, _182
	movq	576(%rsp), %r10	# %sfp, ivtmp.292
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13698:   return (__m512d) ((__v8df)__A + (__v8df)__B);
	vaddpd	%zmm11, %zmm0, %zmm0	# iftmp.5_3, _43, _170
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	-56(%r10,%rax,8), %zmm8, %zmm8	# MEM[(__m512d_u * {ref-all})sq1_row_y1_90 + -56B + ivtmp.248_511 * 8], _186, _193
	movq	448(%rsp), %r10	# %sfp, ivtmp.296
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13698:   return (__m512d) ((__v8df)__A + (__v8df)__B);
	vaddpd	%zmm2, %zmm1, %zmm1	# _182, _180, _184
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:9335:   return *(__m512d_u *)__P;
	vmovupd	-56(%rbx,%rax,8), %zmm2	# MEM[(__m512d_u * {ref-all})sq1_row_y0_91 + -56B + ivtmp.248_511 * 8], _189
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	-56(%r15,%rax,8), %zmm2, %zmm2	# MEM[(__m512d_u * {ref-all})_330 + -56B + ivtmp.248_511 * 8], _189, _191
	movq	384(%rsp), %r15	# %sfp, ivtmp.299
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13818:   return (__m512d) ((__v8df)__A * (__v8df)__B);
	vmulpd	%zmm1, %zmm5, %zmm21	# _184, _145, _197
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13698:   return (__m512d) ((__v8df)__A + (__v8df)__B);
	vaddpd	%zmm8, %zmm2, %zmm2	# _193, _191, _195
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:14500:   return (__m512d) __builtin_ia32_vfnmaddpd512_mask ((__v8df) __A,
	vfnmadd132pd	%zmm1, %zmm2, %zmm21	# _184, _195, tmp1069
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	%zmm1, %zmm15, %zmm1	# _184, _147, _60
	vsubpd	%zmm2, %zmm12, %zmm2	# _195, _64, _61
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13818:   return (__m512d) ((__v8df)__A * (__v8df)__B);
	vmulpd	%zmm1, %zmm7, %zmm18	# _60, iftmp.5_3, _69
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:14500:   return (__m512d) __builtin_ia32_vfnmaddpd512_mask ((__v8df) __A,
	vfnmadd132pd	%zmm1, %zmm2, %zmm18	# _60, _61, tmp1075
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:9335:   return *(__m512d_u *)__P;
	vmovupd	-56(%r12,%rax,8), %zmm1	# MEM[(__m512d_u * {ref-all})sum2_row_y0_94 + -56B + ivtmp.248_511 * 8], _149
	vmovupd	-56(%r8,%rax,8), %zmm2	# MEM[(__m512d_u * {ref-all})_584 + -56B + ivtmp.248_511 * 8], _142
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	-56(%r15,%rax,8), %zmm1, %zmm1	# MEM[(__m512d_u * {ref-all})_593 + -56B + ivtmp.248_511 * 8], _149, _151
	vsubpd	-56(%r10,%rax,8), %zmm2, %zmm2	# MEM[(__m512d_u * {ref-all})sum2_row_y1_93 + -56B + ivtmp.248_511 * 8], _142, _153
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:9335:   return *(__m512d_u *)__P;
	movq	352(%rsp), %rcx	# %sfp, ivtmp.302
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	movq	704(%rsp), %r15	# %sfp, ivtmp.303
	movq	808(%rsp), %r10	# %sfp, ivtmp.300
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:9335:   return *(__m512d_u *)__P;
	vmovupd	-56(%r9,%rax,8), %zmm8	# MEM[(__m512d_u * {ref-all})_582 + -56B + ivtmp.248_511 * 8], _157
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13698:   return (__m512d) ((__v8df)__A + (__v8df)__B);
	vaddpd	%zmm21, %zmm18, %zmm18	# tmp1069, tmp1075, _110
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	-56(%r10,%rax,8), %zmm8, %zmm8	# MEM[(__m512d_u * {ref-all})sq2_row_y1_96 + -56B + ivtmp.248_511 * 8], _157, _164
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13698:   return (__m512d) ((__v8df)__A + (__v8df)__B);
	vaddpd	%zmm18, %zmm0, %zmm0	# _110, _170, _141
# is.cc:118:     return _mm512_setr_epi64(
	leaq	-5(%rax), %r10	#, _516
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13698:   return (__m512d) ((__v8df)__A + (__v8df)__B);
	vaddpd	%zmm2, %zmm1, %zmm1	# _153, _151, _155
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:9335:   return *(__m512d_u *)__P;
	vmovupd	-56(%rcx,%rax,8), %zmm2	# MEM[(__m512d_u * {ref-all})sq2_row_y0_97 + -56B + ivtmp.248_511 * 8], _160
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	-56(%r15,%rax,8), %zmm2, %zmm2	# MEM[(__m512d_u * {ref-all})_16 + -56B + ivtmp.248_511 * 8], _160, _162
# is.cc:118:     return _mm512_setr_epi64(
	leaq	-1(%rax), %rcx	#, _522
# is.cc:331:                             iota_epi64(static_cast<std::int64_t>(x0));
	leaq	-7(%rax), %r15	#, _513
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13818:   return (__m512d) ((__v8df)__A * (__v8df)__B);
	vmulpd	%zmm1, %zmm5, %zmm20	# _155, _145, _168
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13698:   return (__m512d) ((__v8df)__A + (__v8df)__B);
	vaddpd	%zmm8, %zmm2, %zmm2	# _164, _162, _166
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:14500:   return (__m512d) __builtin_ia32_vfnmaddpd512_mask ((__v8df) __A,
	vfnmadd132pd	%zmm1, %zmm2, %zmm20	# _155, _166, tmp1094
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	%zmm1, %zmm14, %zmm1	# _155, _148, _118
	vsubpd	%zmm2, %zmm10, %zmm2	# _166, _222, _123
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13818:   return (__m512d) ((__v8df)__A * (__v8df)__B);
	vmulpd	%zmm1, %zmm7, %zmm8	# _118, iftmp.5_3, _127
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:14500:   return (__m512d) __builtin_ia32_vfnmaddpd512_mask ((__v8df) __A,
	vfnmadd132pd	%zmm1, %zmm2, %zmm8	# _118, _123, tmp1100
# is.cc:118:     return _mm512_setr_epi64(
	vmovq	%r10, %xmm2	# _516, _516
	vmovq	%rdx, %xmm1	# _519, _519
	leaq	-4(%rax), %r10	#, _518
	leaq	-2(%rax), %rdx	#, _521
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:3860: 	 { __H, __G, __F, __E, __D, __C, __B, __A };
	vpinsrq	$1, %r10, %xmm2, %xmm2	# _518, _516, tmp1132
	vpinsrq	$1, %rdx, %xmm1, %xmm1	# _521, _519, tmp1130
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13698:   return (__m512d) ((__v8df)__A + (__v8df)__B);
	vaddpd	%zmm20, %zmm8, %zmm8	# tmp1094, tmp1100, _131
	vaddpd	%zmm8, %zmm0, %zmm0	# _131, _141, _132
# is.cc:118:     return _mm512_setr_epi64(
	vmovq	%rcx, %xmm8	# _522, _522
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:3860: 	 { __H, __G, __F, __E, __D, __C, __B, __A };
	vpinsrq	$1, %rax, %xmm8, %xmm8	# ivtmp.248, _522, tmp1129
	vinserti64x2	$0x1, %xmm8, %ymm1, %ymm1	# tmp1129, tmp1130, tmp1128
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:15609:   return (__mmask8) __builtin_ia32_cmppd512_mask ((__v8df) __X,
	vcmppd	$1, %zmm3, %zmm0, %k1	#, v_row_best_err, _132, tmp1113
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4128:   return (__m512d) __builtin_ia32_movapd512_mask ((__v8df) __A,
	vmovapd	%zmm0, %zmm3{%k1}	# _132, v_row_best_err, tmp1113, v_row_best_err
# is.cc:331:                             iota_epi64(static_cast<std::int64_t>(x0));
	vmovq	%r15, %xmm0	# _513, _513
# is.cc:118:     return _mm512_setr_epi64(
	leaq	-6(%rax), %r15	#, _515
# is.cc:328:                     for (; x0 + 7 < x_limit; x0 += 8) {
	addq	$8, %rax	#, ivtmp.248
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:3860: 	 { __H, __G, __F, __E, __D, __C, __B, __A };
	vpinsrq	$1, %r15, %xmm0, %xmm0	# _515, _513, tmp1133
	vinserti64x2	$0x1, %xmm2, %ymm0, %ymm0	# tmp1132, tmp1133, tmp1131
	vinserti64x4	$0x1, %ymm1, %zmm0, %zmm0	# tmp1128, tmp1131, _242
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4248:   return (__m512i) __builtin_ia32_movdqa64_512_mask ((__v8di) __A,
	vmovdqa64	%zmm0, %zmm19{%k1}	# _242, v_row_best_x0, tmp1113, v_row_best_x0
# is.cc:328:                     for (; x0 + 7 < x_limit; x0 += 8) {
	cmpl	%eax, 360(%rsp)	# ivtmp.248, %sfp
	jg	.L114	#,
.L190:
	movl	288(%rsp), %eax	# %sfp, _1255
	movq	320(%rsp), %rcx	# %sfp, ivtmp.285
# is.cc:529:                         const int cand_x0 =
	vmovq	%xmm19, %r10	# tmp1138, _116
	movq	352(%rsp), %r15	# %sfp, ivtmp.302
	vmovdqa64	%ymm19, %ymm2	# v_row_best_x0, tmp1150
	movq	%r11, 352(%rsp)	# ivtmp.281, %sfp
	vmovdqa64	%xmm19, %xmm18	# tmp1150, tmp1138
	vmovapd	%ymm3, %ymm1	# v_row_best_err, tmp1152
	vmovq	%xmm17, %r11	# _1340, _1340
	vmovd	%xmm19, 304(%rsp)	# _116, %sfp
	vmovapd	%xmm3, %xmm8	# tmp1152, tmp1140
	vmovapd	%xmm3, %xmm0	# tmp1140, thread_best_error
	addl	$8, %eax	#, x0
	movl	%eax, 320(%rsp)	# x0, %sfp
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	movl	340(%rsp), %eax	# %sfp, hx
	addl	%r10d, %eax	# _116, cand_x1
# is.cc:99:     if (err < best_err) {
	vcomisd	%xmm3, %xmm4	# thread_best_error, thread_best_error
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	movl	%eax, 296(%rsp)	# cand_x1, %sfp
# is.cc:99:     if (err < best_err) {
	ja	.L210	#,
.L118:
# is.cc:102:     if (err > best_err) {
	vcomisd	%xmm4, %xmm0	# thread_best_error, thread_best_error
	ja	.L30	#,
# is.cc:105:     if (y0 != best.y0) {
	movl	372(%rsp), %edx	# %sfp, y0
	cmpl	%edx, 368(%rsp)	# y0, %sfp
	jne	.L31	#,
# is.cc:108:     if (x0 != best.x0) {
	movl	304(%rsp), %edx	# %sfp, cand_x0
	cmpl	%edx, 348(%rsp)	# cand_x0, %sfp
	jne	.L31	#,
# is.cc:111:     if (y1 != best.y1) {
	movl	364(%rsp), %edx	# %sfp, ivtmp.279
	cmpl	%edx, 344(%rsp)	# ivtmp.279, %sfp
	jne	.L31	#,
# is.cc:114:     return x1 < best.x1;
	movl	296(%rsp), %edx	# %sfp, cand_x1
	cmpl	%edx, 336(%rsp)	# cand_x1, %sfp
	setg	%al	#, _1131
	.p2align 4
	.p2align 3
.L36:
# is.cc:533:                         if (better_result(
	testb	%al, %al	# _1131
	je	.L30	#,
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	movl	340(%rsp), %edx	# %sfp, hx
# is.cc:529:                         const int cand_x0 =
	vpextrq	$1, %xmm2, %rax	# tmp732, _1091
	vunpckhpd	%xmm1, %xmm1, %xmm8	# tmp734, _260
	movl	%eax, 312(%rsp)	# _1091, %sfp
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	addl	%edx, %eax	# hx, cand_x1
# is.cc:99:     if (err < best_err) {
	vcomisd	%xmm8, %xmm0	# _260, thread_best_error
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	movl	%eax, 300(%rsp)	# cand_x1, %sfp
# is.cc:99:     if (err < best_err) {
	ja	.L37	#,
# is.cc:102:     if (err > best_err) {
	vcomisd	%xmm0, %xmm8	# thread_best_error, _260
	ja	.L129	#,
.L182:
# is.cc:544:                             thread_best.y0 = y0;
	movl	372(%rsp), %eax	# %sfp, y0
# is.cc:108:     if (x0 != best.x0) {
	movl	312(%rsp), %edx	# %sfp, cand_x0
# is.cc:544:                             thread_best.y0 = y0;
	movl	%eax, 368(%rsp)	# y0, %sfp
# is.cc:546:                             thread_best.y1 = y1;
	movl	364(%rsp), %eax	# %sfp, ivtmp.279
	movl	%eax, 344(%rsp)	# ivtmp.279, %sfp
# is.cc:108:     if (x0 != best.x0) {
	cmpl	304(%rsp), %edx	# %sfp, cand_x0
	jne	.L42	#,
.L219:
# is.cc:111:     if (y1 != best.y1) {
	movl	364(%rsp), %r10d	# %sfp, ivtmp.279
	cmpl	%r10d, 344(%rsp)	# ivtmp.279, %sfp
	jne	.L43	#,
# is.cc:114:     return x1 < best.x1;
	movl	296(%rsp), %r10d	# %sfp, cand_x1
	movl	%edx, 348(%rsp)	# cand_x0, %sfp
	cmpl	%r10d, 300(%rsp)	# cand_x1, %sfp
	movl	%r10d, 336(%rsp)	# cand_x1, %sfp
	setl	%al	#, _1098
	.p2align 4
	.p2align 3
.L44:
# is.cc:533:                         if (better_result(
	testb	%al, %al	# _1098
	jne	.L37	#,
.L38:
# is.cc:529:                         const int cand_x0 =
	vextracti64x2	$1, %ymm2, %xmm4	#, tmp1150, _313
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	movl	340(%rsp), %edx	# %sfp, hx
# is.cc:529:                         const int cand_x0 =
	vmovq	%xmm4, %rax	# _313, _313
	movl	%eax, %r10d	# _313, thread_best$x0
	vextractf64x2	$1, %ymm1, %xmm4	#, tmp1152, _332
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	addl	%edx, %eax	# hx, cand_x1
# is.cc:99:     if (err < best_err) {
	vcomisd	%xmm4, %xmm0	# _332, thread_best_error
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	movl	%eax, 304(%rsp)	# cand_x1, %sfp
# is.cc:99:     if (err < best_err) {
	ja	.L45	#,
# is.cc:102:     if (err > best_err) {
	vcomisd	%xmm0, %xmm4	# thread_best_error, _332
	ja	.L46	#,
# is.cc:106:         return y0 < best.y0;
	movl	372(%rsp), %edx	# %sfp, y0
	movl	368(%rsp), %eax	# %sfp, thread_best$y0
	cmpl	%eax, %edx	# thread_best$y0, y0
	setl	296(%rsp)	#, %sfp
# is.cc:105:     if (y0 != best.y0) {
	je	.L211	#,
.L52:
# is.cc:533:                         if (better_result(
	cmpb	$0, 296(%rsp)	#, %sfp
	jne	.L45	#,
.L46:
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	movl	340(%rsp), %edx	# %sfp, hx
# is.cc:529:                         const int cand_x0 =
	valignq	$3, %ymm2, %ymm2, %ymm4	#, tmp1150, _327
	valignq	$3, %ymm1, %ymm1, %ymm1	#, tmp1152, _247
	vmovq	%xmm4, %rax	# _327, _327
	vmovd	%xmm4, 312(%rsp)	# _327, %sfp
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	addl	%edx, %eax	# hx, thread_best$x1
# is.cc:99:     if (err < best_err) {
	vcomisd	%xmm1, %xmm0	# _247, thread_best_error
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	movl	%eax, 300(%rsp)	# thread_best$x1, %sfp
# is.cc:99:     if (err < best_err) {
	ja	.L53	#,
# is.cc:102:     if (err > best_err) {
	vcomisd	%xmm0, %xmm1	# thread_best_error, _247
	ja	.L54	#,
# is.cc:106:         return y0 < best.y0;
	movl	372(%rsp), %edx	# %sfp, y0
	movl	368(%rsp), %r10d	# %sfp, thread_best$y0
	cmpl	%r10d, %edx	# thread_best$y0, y0
	setl	%al	#, _1040
# is.cc:105:     if (y0 != best.y0) {
	je	.L212	#,
.L60:
# is.cc:533:                         if (better_result(
	testb	%al, %al	# _1040
	jne	.L53	#,
.L54:
# is.cc:529:                         const int cand_x0 =
	vextracti64x2	$2, %zmm19, %xmm4	#, v_row_best_x0, _219
	vextracti64x4	$0x1, %zmm19, %ymm2	# v_row_best_x0, tmp1151
	vmovq	%xmm4, %r10	# _219, _219
	vmovd	%xmm4, 304(%rsp)	# _219, %sfp
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	addl	340(%rsp), %r10d	# %sfp, thread_best$x1
	vextractf64x4	$0x1, %zmm3, %ymm4	# v_row_best_err, tmp1153
	vextractf64x2	$2, %zmm3, %xmm3	#, v_row_best_err, _226
# is.cc:99:     if (err < best_err) {
	vcomisd	%xmm3, %xmm0	# _226, thread_best_error
	ja	.L61	#,
# is.cc:102:     if (err > best_err) {
	vcomisd	%xmm0, %xmm3	# thread_best_error, _226
	ja	.L138	#,
# is.cc:105:     if (y0 != best.y0) {
	movl	368(%rsp), %edx	# %sfp, thread_best$y0
	cmpl	%edx, 372(%rsp)	# thread_best$y0, %sfp
	je	.L213	#,
# is.cc:106:         return y0 < best.y0;
	movl	%r10d, 296(%rsp)	# thread_best$x1, %sfp
	movl	336(%rsp), %r10d	# %sfp, thread_best$x1
	setl	%al	#, _406
.L68:
# is.cc:533:                         if (better_result(
	testb	%al, %al	# _406
	je	.L62	#,
.L65:
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	movl	340(%rsp), %edx	# %sfp, hx
# is.cc:529:                         const int cand_x0 =
	vpextrq	$1, %xmm2, %rax	# tmp808, _874
	vunpckhpd	%xmm4, %xmm4, %xmm1	# tmp810, _365
	movl	%eax, 312(%rsp)	# _874, %sfp
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	addl	%edx, %eax	# hx, cand_x1
# is.cc:99:     if (err < best_err) {
	vcomisd	%xmm1, %xmm3	# _365, _226
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	movl	%eax, 336(%rsp)	# cand_x1, %sfp
# is.cc:99:     if (err < best_err) {
	ja	.L81	#,
# is.cc:102:     if (err > best_err) {
	vcomisd	%xmm3, %xmm1	# _226, _365
	ja	.L139	#,
# is.cc:546:                             thread_best.y1 = y1;
	movl	364(%rsp), %eax	# %sfp, ivtmp.279
# is.cc:545:                             thread_best.x1 = cand_x1;
	movl	296(%rsp), %r10d	# %sfp, thread_best$x1
# is.cc:546:                             thread_best.y1 = y1;
	movl	%eax, 344(%rsp)	# ivtmp.279, %sfp
# is.cc:544:                             thread_best.y0 = y0;
	movl	372(%rsp), %eax	# %sfp, y0
	movl	%eax, 368(%rsp)	# y0, %sfp
.L71:
# is.cc:108:     if (x0 != best.x0) {
	movl	304(%rsp), %edx	# %sfp, thread_best$x0
	cmpl	%edx, 312(%rsp)	# thread_best$x0, %sfp
	jne	.L78	#,
.L224:
# is.cc:111:     if (y1 != best.y1) {
	movl	364(%rsp), %edx	# %sfp, ivtmp.279
	cmpl	%edx, 344(%rsp)	# ivtmp.279, %sfp
	jne	.L79	#,
# is.cc:114:     return x1 < best.x1;
	cmpl	336(%rsp), %r10d	# %sfp, thread_best$x1
	setg	%al	#, _106
.L80:
# is.cc:533:                         if (better_result(
	testb	%al, %al	# _106
	jne	.L81	#,
	movl	304(%rsp), %eax	# %sfp, thread_best$x0
	vmovapd	%xmm3, %xmm0	# _226, thread_best_error
	movl	%eax, 348(%rsp)	# thread_best$x0, %sfp
.L70:
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	movl	340(%rsp), %edx	# %sfp, hx
# is.cc:529:                         const int cand_x0 =
	vextracti64x2	$1, %ymm2, %xmm3	#, tmp1151, _367
	vmovq	%xmm3, %rax	# _367, _367
	vmovd	%xmm3, 304(%rsp)	# _367, %sfp
	vextractf64x2	$1, %ymm4, %xmm3	#, tmp1153, _369
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	addl	%edx, %eax	# hx, cand_x1
# is.cc:99:     if (err < best_err) {
	vcomisd	%xmm3, %xmm0	# _369, thread_best_error
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	movl	%eax, 300(%rsp)	# cand_x1, %sfp
# is.cc:99:     if (err < best_err) {
	ja	.L74	#,
# is.cc:102:     if (err > best_err) {
	vcomisd	%xmm0, %xmm3	# thread_best_error, _369
	ja	.L144	#,
# is.cc:106:         return y0 < best.y0;
	movl	372(%rsp), %edx	# %sfp, y0
	movl	348(%rsp), %eax	# %sfp, thread_best$x0
	cmpl	368(%rsp), %edx	# %sfp, y0
	movl	%eax, 312(%rsp)	# thread_best$x0, %sfp
	setl	296(%rsp)	#, %sfp
# is.cc:105:     if (y0 != best.y0) {
	cmpl	368(%rsp), %edx	# %sfp, y0
	je	.L214	#,
.L85:
# is.cc:533:                         if (better_result(
	cmpb	$0, 296(%rsp)	#, %sfp
	jne	.L74	#,
.L75:
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	movl	340(%rsp), %eax	# %sfp, hx
# is.cc:529:                         const int cand_x0 =
	valignq	$3, %ymm2, %ymm2, %ymm2	#, tmp1151, _371
	valignq	$3, %ymm4, %ymm4, %ymm4	#, tmp1153, thread_best_error
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	vmovd	%xmm2, %edx	# _371, tmp1632
# is.cc:529:                         const int cand_x0 =
	vmovd	%xmm2, 348(%rsp)	# _371, %sfp
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	addl	%edx, %eax	# tmp1632, thread_best$x1
# is.cc:99:     if (err < best_err) {
	vcomisd	%xmm4, %xmm0	# thread_best_error, thread_best_error
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	movl	%eax, 336(%rsp)	# thread_best$x1, %sfp
# is.cc:99:     if (err < best_err) {
	ja	.L149	#,
# is.cc:102:     if (err > best_err) {
	vcomisd	%xmm0, %xmm4	# thread_best_error, thread_best_error
	ja	.L158	#,
# is.cc:105:     if (y0 != best.y0) {
	movl	368(%rsp), %edx	# %sfp, thread_best$y0
	cmpl	%edx, 372(%rsp)	# thread_best$y0, %sfp
	je	.L159	#,
# is.cc:106:         return y0 < best.y0;
	movl	312(%rsp), %edx	# %sfp, cand_x0
	vmovapd	%xmm4, %xmm1	# thread_best_error, _111
	setl	%al	#, _694
	vmovd	%xmm2, 304(%rsp)	# _371, %sfp
	vmovapd	%xmm0, %xmm4	# thread_best_error, thread_best_error
	movl	%edx, 348(%rsp)	# cand_x0, %sfp
	movl	336(%rsp), %edx	# %sfp, thread_best$x1
	movl	%r10d, 336(%rsp)	# thread_best$x1, %sfp
	movl	%edx, 312(%rsp)	# thread_best$x1, %sfp
.L110:
# is.cc:533:                         if (better_result(
	testb	%al, %al	# _694
	je	.L86	#,
# is.cc:545:                             thread_best.x1 = cand_x1;
	movl	312(%rsp), %eax	# %sfp, cand_x1
# is.cc:542:                             thread_best_error = row_best_err_arr[lane];
	vmovapd	%xmm1, %xmm4	# _111, thread_best_error
# is.cc:545:                             thread_best.x1 = cand_x1;
	movl	%eax, 336(%rsp)	# cand_x1, %sfp
# is.cc:546:                             thread_best.y1 = y1;
	movl	364(%rsp), %eax	# %sfp, ivtmp.279
	movl	%eax, 344(%rsp)	# ivtmp.279, %sfp
# is.cc:543:                             thread_best.x0 = cand_x0;
	movl	304(%rsp), %eax	# %sfp, cand_x0
	movl	%eax, 348(%rsp)	# cand_x0, %sfp
# is.cc:544:                             thread_best.y0 = y0;
	movl	372(%rsp), %eax	# %sfp, y0
	movl	%eax, 368(%rsp)	# y0, %sfp
.L86:
# is.cc:550:                     for (; x0 < x_limit; ++x0) {
	movl	360(%rsp), %r10d	# %sfp, ivtmp.312
	cmpl	%r10d, 320(%rsp)	# ivtmp.312, %sfp
	jge	.L103	#,
	movl	328(%rsp), %r10d	# %sfp,
	testl	%r10d, %r10d	#
	jle	.L215	#,
	movq	272(%rsp), %rax	# %sfp, _101
	movq	264(%rsp), %r10	# %sfp, _102
	movq	%r11, 304(%rsp)	# _1340, %sfp
	vmovq	%xmm24, 312(%rsp)	# _890, %sfp
	movq	%r15, %r11	# ivtmp.302, ivtmp.302
	vcvtsi2sdl	328(%rsp), %xmm26, %xmm8	# %sfp, tmp1200, tmp1202
	vmovsd	16(%rax), %xmm22	# MEM[(const double *)_101 + 16B], D__lsm0.117
	vmovsd	8(%rax), %xmm20	# MEM[(const double *)_101 + 8B], D__lsm0.119
	vmovsd	(%rax), %xmm18	# MEM[(const double *)_101], D__lsm0.121
	movslq	320(%rsp), %rax	# %sfp,
	vmovsd	16(%r10), %xmm21	# MEM[(const double *)_102 + 16B], D__lsm0.118
	vmovsd	8(%r10), %xmm19	# MEM[(const double *)_102 + 8B], D__lsm0.120
	vmovsd	(%r10), %xmm17	# MEM[(const double *)_102], D__lsm0.122
	movq	%rcx, 320(%rsp)	# ivtmp.285, %sfp
	movq	%rax, %r10	#,
	addl	284(%rsp), %r10d	# %sfp, ivtmp.197
	jmp	.L102	#
	.p2align 4
	.p2align 3
.L217:
# is.cc:102:     if (err > best_err) {
	vcomisd	%xmm4, %xmm0	# thread_best_error, err
	ja	.L104	#,
# is.cc:105:     if (y0 != best.y0) {
	movl	368(%rsp), %ecx	# %sfp, thread_best$y0
	cmpl	%ecx, 372(%rsp)	# thread_best$y0, %sfp
	jne	.L188	#,
# is.cc:108:     if (x0 != best.x0) {
	cmpl	348(%rsp), %eax	# %sfp, x0
	jne	.L188	#,
# is.cc:111:     if (y1 != best.y1) {
	movl	344(%rsp), %edx	# %sfp, thread_best$y1
	cmpl	%edx, 364(%rsp)	# thread_best$y1, %sfp
	jne	.L187	#,
# is.cc:114:     return x1 < best.x1;
	cmpl	336(%rsp), %r10d	# %sfp, ivtmp.197
.L187:
	setl	%cl	#, _759
# is.cc:168:     if (better_result(err, y0, x0, y1, x1, best_error, best)) {
	testb	%cl, %cl	# _759
	je	.L104	#,
.L156:
# is.cc:173:         best.y1 = y1;
	movl	364(%rsp), %ecx	# %sfp, ivtmp.279
# is.cc:172:         best.x1 = x1;
	movl	%r10d, 336(%rsp)	# ivtmp.197, %sfp
# is.cc:170:         best.x0 = x0;
	movl	%r15d, 348(%rsp)	# x0, %sfp
# is.cc:169:         best_error = err;
	vmovapd	%xmm0, %xmm4	# err, thread_best_error
# is.cc:173:         best.y1 = y1;
	movl	%ecx, 344(%rsp)	# ivtmp.279, %sfp
# is.cc:171:         best.y0 = y0;
	movl	372(%rsp), %ecx	# %sfp, y0
	movl	%ecx, 368(%rsp)	# y0, %sfp
.L104:
# is.cc:550:                     for (; x0 < x_limit; ++x0) {
	incq	%rax	# ivtmp.170
	cmpl	%r10d, 332(%rsp)	# ivtmp.197, %sfp
	je	.L216	#,
.L157:
	incl	%r10d	# ivtmp.197
.L102:
# is.cc:85:         - plane[static_cast<std::size_t>(y1) * stride + x0]
	movq	352(%rsp), %rcx	# %sfp, ivtmp.281
	movq	768(%rsp), %rdx	# %sfp, ivtmp.280
	movl	%eax, %r15d	# ivtmp.170, x0
	vmovsd	(%rcx,%rax,8), %xmm0	# MEM[(const double *)_1015 + ivtmp.170_1019 * 8], MEM[(const double *)_1015 + ivtmp.170_1019 * 8]
	vsubsd	(%rdx,%rax,8), %xmm0, %xmm0	# MEM[(const double *)_1013 + ivtmp.170_1019 * 8], MEM[(const double *)_1015 + ivtmp.170_1019 * 8], _556
# is.cc:86:         - plane[static_cast<std::size_t>(y0) * stride + x1]
	movq	776(%rsp), %rdx	# %sfp, ivtmp.283
# is.cc:85:         - plane[static_cast<std::size_t>(y1) * stride + x0]
	movq	320(%rsp), %rcx	# %sfp, ivtmp.285
# is.cc:86:         - plane[static_cast<std::size_t>(y0) * stride + x1]
	vsubsd	(%rdx,%rax,8), %xmm0, %xmm0	# MEM[(const double *)_257 + ivtmp.170_1019 * 8], _556, _551
# is.cc:85:         - plane[static_cast<std::size_t>(y1) * stride + x0]
	movq	784(%rsp), %rdx	# %sfp, ivtmp.284
# is.cc:87:         + plane[static_cast<std::size_t>(y0) * stride + x0];
	vaddsd	0(%r13,%rax,8), %xmm0, %xmm0	# MEM[(const double *)_733 + ivtmp.170_1019 * 8], _551, _546
# is.cc:85:         - plane[static_cast<std::size_t>(y1) * stride + x0]
	vmovsd	(%rcx,%rax,8), %xmm2	# MEM[(const double *)_232 + ivtmp.170_1019 * 8], MEM[(const double *)_232 + ivtmp.170_1019 * 8]
	vsubsd	(%rdx,%rax,8), %xmm2, %xmm2	# MEM[(const double *)_724 + ivtmp.170_1019 * 8], MEM[(const double *)_232 + ivtmp.170_1019 * 8], _541
# is.cc:86:         - plane[static_cast<std::size_t>(y0) * stride + x1]
	movq	800(%rsp), %rdx	# %sfp, ivtmp.287
# is.cc:157:             const double sum_outer = sum_total[c] - sum_inner;
	vsubsd	%xmm0, %xmm17, %xmm1	# _546, D__lsm0.122, sum_outer
# is.cc:153:             - (sum_inner * sum_inner) / static_cast<double>(n_inner);
	vmulsd	%xmm0, %xmm0, %xmm0	# _546, _546, _534
# is.cc:86:         - plane[static_cast<std::size_t>(y0) * stride + x1]
	vsubsd	(%rdx,%rax,8), %xmm2, %xmm2	# MEM[(const double *)_501 + ivtmp.170_1019 * 8], _541, _538
# is.cc:85:         - plane[static_cast<std::size_t>(y1) * stride + x0]
	movq	792(%rsp), %rdx	# %sfp, ivtmp.288
# is.cc:87:         + plane[static_cast<std::size_t>(y0) * stride + x0];
	vaddsd	(%r14,%rax,8), %xmm2, %xmm2	# MEM[(const double *)_710 + ivtmp.170_1019 * 8], _538, _535
# is.cc:153:             - (sum_inner * sum_inner) / static_cast<double>(n_inner);
	vdivsd	%xmm6, %xmm0, %xmm0	# _59, _534, _533
# is.cc:162:                 - (sum_outer * sum_outer) / static_cast<double>(n_outer);
	vmulsd	%xmm1, %xmm1, %xmm1	# sum_outer, sum_outer, _495
# is.cc:162:                 - (sum_outer * sum_outer) / static_cast<double>(n_outer);
	vdivsd	%xmm8, %xmm1, %xmm1	# _491, _495, _490
# is.cc:158:             const double square_sum_outer =
	vsubsd	%xmm2, %xmm18, %xmm3	# _535, D__lsm0.121, square_sum_outer_496
# is.cc:152:         const double sse_inner = square_sum_inner
	vsubsd	%xmm0, %xmm2, %xmm2	# _533, _535, sse_inner_532
# is.cc:85:         - plane[static_cast<std::size_t>(y1) * stride + x0]
	vmovsd	(%rsi,%rax,8), %xmm0	# MEM[(const double *)_705 + ivtmp.170_1019 * 8], MEM[(const double *)_705 + ivtmp.170_1019 * 8]
	vsubsd	(%rdx,%rax,8), %xmm0, %xmm0	# MEM[(const double *)_703 + ivtmp.170_1019 * 8], MEM[(const double *)_705 + ivtmp.170_1019 * 8], _653
# is.cc:86:         - plane[static_cast<std::size_t>(y0) * stride + x1]
	movq	640(%rsp), %rdx	# %sfp, ivtmp.291
	vsubsd	(%rdx,%rax,8), %xmm0, %xmm0	# MEM[(const double *)_687 + ivtmp.170_1019 * 8], _653, _656
# is.cc:87:         + plane[static_cast<std::size_t>(y0) * stride + x0];
	movq	376(%rsp), %rdx	# %sfp, ivtmp.290
# is.cc:161:             sse_outer = square_sum_outer
	vsubsd	%xmm1, %xmm3, %xmm1	# _490, square_sum_outer_496, sse_outer_489
# is.cc:85:         - plane[static_cast<std::size_t>(y1) * stride + x0]
	vmovsd	(%rdi,%rax,8), %xmm3	# MEM[(const double *)_531 + ivtmp.170_1019 * 8], MEM[(const double *)_531 + ivtmp.170_1019 * 8]
# is.cc:165:         err += sse_inner + sse_outer;
	vaddsd	%xmm2, %xmm1, %xmm1	# sse_inner_532, sse_outer_489, _647
# is.cc:87:         + plane[static_cast<std::size_t>(y0) * stride + x0];
	vaddsd	(%rdx,%rax,8), %xmm0, %xmm0	# MEM[(const double *)_1158 + ivtmp.170_1019 * 8], _656, _660
# is.cc:85:         - plane[static_cast<std::size_t>(y1) * stride + x0]
	movq	576(%rsp), %rdx	# %sfp, ivtmp.292
# is.cc:165:         err += sse_inner + sse_outer;
	vaddsd	%xmm9, %xmm1, %xmm1	# tmp1180, _647, err
# is.cc:85:         - plane[static_cast<std::size_t>(y1) * stride + x0]
	vsubsd	(%rdx,%rax,8), %xmm3, %xmm3	# MEM[(const double *)_666 + ivtmp.170_1019 * 8], MEM[(const double *)_531 + ivtmp.170_1019 * 8], _659
# is.cc:86:         - plane[static_cast<std::size_t>(y0) * stride + x1]
	movq	512(%rsp), %rdx	# %sfp, ivtmp.295
# is.cc:157:             const double sum_outer = sum_total[c] - sum_inner;
	vsubsd	%xmm0, %xmm19, %xmm2	# _660, D__lsm0.120, sum_outer
# is.cc:153:             - (sum_inner * sum_inner) / static_cast<double>(n_inner);
	vmulsd	%xmm0, %xmm0, %xmm0	# _660, _660, _675
# is.cc:86:         - plane[static_cast<std::size_t>(y0) * stride + x1]
	vsubsd	(%rdx,%rax,8), %xmm3, %xmm3	# MEM[(const double *)_769 + ivtmp.170_1019 * 8], _659, _671
# is.cc:85:         - plane[static_cast<std::size_t>(y1) * stride + x0]
	movq	448(%rsp), %rdx	# %sfp, ivtmp.296
# is.cc:162:                 - (sum_outer * sum_outer) / static_cast<double>(n_outer);
	vmulsd	%xmm2, %xmm2, %xmm2	# sum_outer, sum_outer, _680
# is.cc:153:             - (sum_inner * sum_inner) / static_cast<double>(n_inner);
	vdivsd	%xmm6, %xmm0, %xmm0	# _59, _675, _668
# is.cc:87:         + plane[static_cast<std::size_t>(y0) * stride + x0];
	vaddsd	(%rbx,%rax,8), %xmm3, %xmm3	# MEM[(const double *)_1207 + ivtmp.170_1019 * 8], _671, _674
# is.cc:162:                 - (sum_outer * sum_outer) / static_cast<double>(n_outer);
	vdivsd	%xmm8, %xmm2, %xmm2	# _491, _680, _676
# is.cc:158:             const double square_sum_outer =
	vsubsd	%xmm3, %xmm20, %xmm24	# _674, D__lsm0.119, square_sum_outer_679
# is.cc:152:         const double sse_inner = square_sum_inner
	vsubsd	%xmm0, %xmm3, %xmm3	# _668, _674, sse_inner_667
# is.cc:161:             sse_outer = square_sum_outer
	vsubsd	%xmm2, %xmm24, %xmm2	# _676, square_sum_outer_679, sse_outer_681
# is.cc:165:         err += sse_inner + sse_outer;
	vaddsd	%xmm3, %xmm2, %xmm2	# sse_inner_667, sse_outer_681, _682
# is.cc:165:         err += sse_inner + sse_outer;
	vaddsd	%xmm1, %xmm2, %xmm2	# err, _682, err
# is.cc:85:         - plane[static_cast<std::size_t>(y1) * stride + x0]
	vmovsd	(%r8,%rax,8), %xmm1	# MEM[(const double *)_379 + ivtmp.170_1019 * 8], MEM[(const double *)_379 + ivtmp.170_1019 * 8]
	vsubsd	(%rdx,%rax,8), %xmm1, %xmm1	# MEM[(const double *)_381 + ivtmp.170_1019 * 8], MEM[(const double *)_379 + ivtmp.170_1019 * 8], _792
# is.cc:86:         - plane[static_cast<std::size_t>(y0) * stride + x1]
	movq	384(%rsp), %rdx	# %sfp, ivtmp.299
	vsubsd	(%rdx,%rax,8), %xmm1, %xmm1	# MEM[(const double *)_385 + ivtmp.170_1019 * 8], _792, _789
# is.cc:87:         + plane[static_cast<std::size_t>(y0) * stride + x0];
	vaddsd	(%r12,%rax,8), %xmm1, %xmm1	# MEM[(const double *)_387 + ivtmp.170_1019 * 8], _789, _786
# is.cc:85:         - plane[static_cast<std::size_t>(y1) * stride + x0]
	movq	808(%rsp), %rdx	# %sfp, ivtmp.300
	vmovsd	(%r9,%rax,8), %xmm3	# MEM[(const double *)_393 + ivtmp.170_1019 * 8], MEM[(const double *)_393 + ivtmp.170_1019 * 8]
	vsubsd	(%rdx,%rax,8), %xmm3, %xmm3	# MEM[(const double *)_396 + ivtmp.170_1019 * 8], MEM[(const double *)_393 + ivtmp.170_1019 * 8], _781
# is.cc:86:         - plane[static_cast<std::size_t>(y0) * stride + x1]
	movq	704(%rsp), %rdx	# %sfp, ivtmp.303
# is.cc:157:             const double sum_outer = sum_total[c] - sum_inner;
	vsubsd	%xmm1, %xmm21, %xmm0	# _786, D__lsm0.118, sum_outer
# is.cc:153:             - (sum_inner * sum_inner) / static_cast<double>(n_inner);
	vmulsd	%xmm1, %xmm1, %xmm1	# _786, _786, _774
# is.cc:86:         - plane[static_cast<std::size_t>(y0) * stride + x1]
	vsubsd	(%rdx,%rax,8), %xmm3, %xmm3	# MEM[(const double *)_400 + ivtmp.170_1019 * 8], _781, _778
# is.cc:162:                 - (sum_outer * sum_outer) / static_cast<double>(n_outer);
	vmulsd	%xmm0, %xmm0, %xmm0	# sum_outer, sum_outer, _767
# is.cc:153:             - (sum_inner * sum_inner) / static_cast<double>(n_inner);
	vdivsd	%xmm6, %xmm1, %xmm1	# _59, _774, _773
# is.cc:87:         + plane[static_cast<std::size_t>(y0) * stride + x0];
	vaddsd	(%r11,%rax,8), %xmm3, %xmm3	# MEM[(const double *)_403 + ivtmp.170_1019 * 8], _778, _775
# is.cc:162:                 - (sum_outer * sum_outer) / static_cast<double>(n_outer);
	vdivsd	%xmm8, %xmm0, %xmm0	# _491, _767, _765
# is.cc:158:             const double square_sum_outer =
	vsubsd	%xmm3, %xmm22, %xmm24	# _775, D__lsm0.117, square_sum_outer_768
# is.cc:152:         const double sse_inner = square_sum_inner
	vsubsd	%xmm1, %xmm3, %xmm3	# _773, _775, sse_inner_772
# is.cc:161:             sse_outer = square_sum_outer
	vsubsd	%xmm0, %xmm24, %xmm0	# _765, square_sum_outer_768, sse_outer_764
# is.cc:165:         err += sse_inner + sse_outer;
	vaddsd	%xmm3, %xmm0, %xmm0	# sse_inner_772, sse_outer_764, _763
# is.cc:165:         err += sse_inner + sse_outer;
	vaddsd	%xmm2, %xmm0, %xmm0	# err, _763, err
# is.cc:99:     if (err < best_err) {
	vcomisd	%xmm0, %xmm4	# err, thread_best_error
	jbe	.L217	#,
# is.cc:173:         best.y1 = y1;
	movl	364(%rsp), %ecx	# %sfp, ivtmp.279
# is.cc:170:         best.x0 = x0;
	movl	%eax, 348(%rsp)	# ivtmp.170, %sfp
# is.cc:172:         best.x1 = x1;
	movl	%r10d, 336(%rsp)	# ivtmp.197, %sfp
# is.cc:169:         best_error = err;
	vmovapd	%xmm0, %xmm4	# err, thread_best_error
# is.cc:550:                     for (; x0 < x_limit; ++x0) {
	incq	%rax	# ivtmp.170
# is.cc:173:         best.y1 = y1;
	movl	%ecx, 344(%rsp)	# ivtmp.279, %sfp
# is.cc:171:         best.y0 = y0;
	movl	372(%rsp), %ecx	# %sfp, y0
	movl	%ecx, 368(%rsp)	# y0, %sfp
# is.cc:550:                     for (; x0 < x_limit; ++x0) {
	cmpl	%r10d, 332(%rsp)	# ivtmp.197, %sfp
	jne	.L157	#,
.L216:
	vmovq	312(%rsp), %xmm24	# %sfp, _890
	movq	%r11, %r15	# ivtmp.302, ivtmp.302
	movq	320(%rsp), %rcx	# %sfp, ivtmp.285
	movq	304(%rsp), %r11	# %sfp, _1340
.L103:
# is.cc:291:                 for (int y0 = 0; y0 + hy <= ny; ++y0) {
	incl	364(%rsp)	# %sfp
# is.cc:291:                 for (int y0 = 0; y0 + hy <= ny; ++y0) {
	incl	372(%rsp)	# %sfp
# is.cc:291:                 for (int y0 = 0; y0 + hy <= ny; ++y0) {
	addq	%r11, 768(%rsp)	# _1340, %sfp
	addq	%r11, %r13	# _1340, ivtmp.282
	movl	364(%rsp), %eax	# %sfp, ivtmp.279
	addq	%r11, 352(%rsp)	# _1340, %sfp
	addq	%r11, 776(%rsp)	# _1340, %sfp
	addq	%r11, %rcx	# _1340, ivtmp.285
	addq	%r11, %r14	# _1340, ivtmp.286
	addq	%r11, 784(%rsp)	# _1340, %sfp
	addq	%r11, %rsi	# _1340, ivtmp.289
	addq	%r11, %rdi	# _1340, ivtmp.293
	addq	%r11, %rbx	# _1340, ivtmp.294
	addq	%r11, 800(%rsp)	# _1340, %sfp
	addq	%r11, 792(%rsp)	# _1340, %sfp
	addq	%r11, 376(%rsp)	# _1340, %sfp
	addq	%r11, %r8	# _1340, ivtmp.297
	addq	%r11, 640(%rsp)	# _1340, %sfp
	addq	%r11, 576(%rsp)	# _1340, %sfp
	addq	%r11, %r12	# _1340, ivtmp.298
	addq	%r11, %r9	# _1340, ivtmp.301
	addq	%r11, %r15	# _1340, ivtmp.302
	addq	%r11, 512(%rsp)	# _1340, %sfp
	addq	%r11, 448(%rsp)	# _1340, %sfp
	addq	%r11, 384(%rsp)	# _1340, %sfp
	addq	%r11, 808(%rsp)	# _1340, %sfp
	addq	%r11, 704(%rsp)	# _1340, %sfp
	cmpl	%eax, 292(%rsp)	# ivtmp.279, %sfp
	jge	.L89	#,
	movl	280(%rsp), %esi	# %sfp, hy
# is.cc:275:             for (int hx = 1; hx <= nx; ++hx) {
	incq	256(%rsp)	# %sfp
	movq	80(%rsp), %rdi	# %sfp, _1388
	subl	%esi, 328(%rsp)	# hy, %sfp
	decl	360(%rsp)	# %sfp
	addq	$8, 232(%rsp)	#, %sfp
	addq	$8, 248(%rsp)	#, %sfp
	addq	$8, 240(%rsp)	#, %sfp
	addq	$8, 224(%rsp)	#, %sfp
	addq	$8, 216(%rsp)	#, %sfp
	addq	$8, 208(%rsp)	#, %sfp
	decl	204(%rsp)	# %sfp
	cmpq	%rdi, 256(%rsp)	# _1388, %sfp
	jne	.L90	#,
	movq	64(%rsp), %rcx	# %sfp, ivtmp.355
	vmovq	%xmm24, %r14	# _890, _890
	vmovd	%xmm30, %esi	# _1300, _1300
	incl	280(%rsp)	# %sfp
	vmovq	272(%rsp), %xmm24	# %sfp, _101
	vmovq	%xmm31, %r8	# _1265, _1265
	vmovq	%xmm29, %r9	# _1264, _1264
	vmovq	264(%rsp), %xmm30	# %sfp, _102
	movq	56(%rsp), %r15	# %sfp, tmp1154
	movl	52(%rsp), %ebx	# %sfp, ivtmp.338
	movl	48(%rsp), %r12d	# %sfp, _266
	movq	40(%rsp), %rdx	# %sfp, _305
	movq	32(%rsp), %rdi	# %sfp, _1266
	movq	24(%rsp), %r10	# %sfp, _1263
	movq	16(%rsp), %r11	# %sfp, _1262
	addq	%r14, %rcx	# _890, ivtmp.355
	cmpl	%esi, 280(%rsp)	# _1300, %sfp
	jle	.L23	#,
.L25:
	movq	72(%rsp), %rsi	# %sfp,
	vmovsd	%xmm4, 808(%rsp)	# thread_best_error, %sfp
	movq	%r15, %rdi	# tmp1154,
	vmovapd	%zmm10, 384(%rsp)	# _222, %sfp
	vmovapd	%zmm14, 448(%rsp)	# _148, %sfp
	vmovapd	%zmm15, 512(%rsp)	# _147, %sfp
	vmovapd	%zmm16, 576(%rsp)	# _146, %sfp
	vmovapd	%zmm12, 640(%rsp)	# _64, %sfp
	vmovapd	%zmm13, 704(%rsp)	# _63, %sfp
	vzeroupper
	call	GOMP_loop_nonmonotonic_dynamic_next@PLT	#
	vmovapd	704(%rsp), %zmm13	# %sfp, _63
	vmovapd	640(%rsp), %zmm12	# %sfp, _64
	testb	%al, %al	# _56
	vmovapd	576(%rsp), %zmm16	# %sfp, _146
	vmovapd	512(%rsp), %zmm15	# %sfp, _147
	vxorps	%xmm26, %xmm26, %xmm26	# tmp1200
	vmovapd	448(%rsp), %zmm14	# %sfp, _148
	vmovapd	384(%rsp), %zmm10	# %sfp, _222
	vmovsd	808(%rsp), %xmm4	# %sfp, thread_best_error
	vmovapd	.LC2(%rip), %zmm25	#, v_row_best_err
	vmovapd	.LC5(%rip), %ymm28	#, tmp1194
	jne	.L26	#,
	movq	192(%rsp), %r13	# %sfp, .omp_data_i
	vmovsd	%xmm4, 704(%rsp)	# thread_best_error, %sfp
	vzeroupper
	call	GOMP_loop_end@PLT	#
# is.cc:571: #pragma omp critical
	call	GOMP_critical_start@PLT	#
# is.cc:99:     if (err < best_err) {
	vmovsd	704(%rsp), %xmm4	# %sfp, thread_best_error
# is.cc:573:             if (better_result(
	vmovsd	8(%r13), %xmm0	# *.omp_data_i_23(D).best_error, _221
# is.cc:580:                     result
	movq	0(%r13), %rax	# *.omp_data_i_23(D).result, _220
# is.cc:99:     if (err < best_err) {
	vcomisd	%xmm4, %xmm0	# thread_best_error, _221
	jbe	.L120	#,
.L121:
# is.cc:583:                 result = thread_best;
	movl	368(%rsp), %esi	# %sfp, thread_best$y0
	movl	348(%rsp), %edi	# %sfp, thread_best$x0
	movq	$0, 32(%rax)	#, MEM <vector(2) float> [(struct Result *)_427 + 32B]
	vxorps	%xmm0, %xmm0, %xmm0	# tmp1148
# is.cc:582:                 best_error = thread_best_error;
	vmovsd	%xmm4, 8(%r13)	# thread_best_error, *.omp_data_i_23(D).best_error
# is.cc:583:                 result = thread_best;
	vmovups	%xmm0, 16(%rax)	# tmp1148, MEM <vector(4) float> [(struct Result *)_427 + 16B]
	movl	%esi, (%rax)	# thread_best$y0, *_427.y0
	movl	%edi, 4(%rax)	# thread_best$x0, *_427.x0
	movl	344(%rsp), %esi	# %sfp, thread_best$y1
	movl	336(%rsp), %edi	# %sfp, thread_best$x1
	movl	%esi, 8(%rax)	# thread_best$y1, MEM <int> [(struct Result *)_427 + 8B]
	movl	%edi, 12(%rax)	# thread_best$x1, MEM <int> [(struct Result *)_427 + 12B]
.L122:
# is.cc:571: #pragma omp critical
	call	GOMP_critical_end@PLT	#
# is.cc:254: #pragma omp parallel
	leaq	-40(%rbp), %rsp	#,
	popq	%rbx	#
	popq	%r12	#
	popq	%r13	#
	popq	%r14	#
	popq	%r15	#
	popq	%rbp	#
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret	
	.p2align 4
	.p2align 3
.L115:
	.cfi_restore_state
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	movq	768(%rsp), %r15	# %sfp, ivtmp.280
	movq	776(%rsp), %r10	# %sfp, ivtmp.283
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:9335:   return *(__m512d_u *)__P;
	vmovupd	-56(%r11,%rax,8), %zmm1	# MEM[(__m512d_u * {ref-all})_447 + -56B + ivtmp.210_434 * 8], _996
# is.cc:118:     return _mm512_setr_epi64(
	leaq	-3(%rax), %rdx	#, _442
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:9335:   return *(__m512d_u *)__P;
	vmovupd	-56(%r13,%rax,8), %zmm0	# MEM[(__m512d_u * {ref-all})sum0_row_y0_81 + -56B + ivtmp.210_434 * 8], _988
	movq	320(%rsp), %rcx	# %sfp, ivtmp.285
	vmovupd	-56(%r14,%rax,8), %zmm8	# MEM[(__m512d_u * {ref-all})sq0_row_y0_85 + -56B + ivtmp.210_434 * 8], _977
	vmovupd	-56(%rbx,%rax,8), %zmm18	# MEM[(__m512d_u * {ref-all})sq1_row_y0_91 + -56B + ivtmp.210_434 * 8], _946
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	-56(%r10,%rax,8), %zmm0, %zmm0	# MEM[(__m512d_u * {ref-all})_450 + -56B + ivtmp.210_434 * 8], _988, _987
	vsubpd	-56(%r15,%rax,8), %zmm1, %zmm1	# MEM[(__m512d_u * {ref-all})sum0_row_y1_77 + -56B + ivtmp.210_434 * 8], _996, _986
	movq	800(%rsp), %r10	# %sfp, ivtmp.287
	movq	784(%rsp), %r15	# %sfp, ivtmp.284
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:9335:   return *(__m512d_u *)__P;
	vmovupd	-56(%rcx,%rax,8), %zmm2	# MEM[(__m512d_u * {ref-all})_455 + -56B + ivtmp.210_434 * 8], _983
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	-56(%r10,%rax,8), %zmm8, %zmm8	# MEM[(__m512d_u * {ref-all})_459 + -56B + ivtmp.210_434 * 8], _977, _976
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:9335:   return *(__m512d_u *)__P;
	movq	376(%rsp), %r10	# %sfp, ivtmp.290
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	-56(%r15,%rax,8), %zmm2, %zmm2	# MEM[(__m512d_u * {ref-all})sq0_row_y1_84 + -56B + ivtmp.210_434 * 8], _983, _975
	movq	792(%rsp), %r15	# %sfp, ivtmp.288
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13698:   return (__m512d) ((__v8df)__A + (__v8df)__B);
	vaddpd	%zmm0, %zmm1, %zmm1	# _987, _986, _985
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13818:   return (__m512d) ((__v8df)__A * (__v8df)__B);
	vmulpd	%zmm1, %zmm5, %zmm0	# _985, _145, _973
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13698:   return (__m512d) ((__v8df)__A + (__v8df)__B);
	vaddpd	%zmm8, %zmm2, %zmm2	# _976, _975, _974
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:14500:   return (__m512d) __builtin_ia32_vfnmaddpd512_mask ((__v8df) __A,
	vfnmadd132pd	%zmm1, %zmm2, %zmm0	# _985, _974, tmp955
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:9335:   return *(__m512d_u *)__P;
	vmovupd	-56(%rsi,%rax,8), %zmm1	# MEM[(__m512d_u * {ref-all})_463 + -56B + ivtmp.210_434 * 8], _963
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	-56(%r15,%rax,8), %zmm1, %zmm1	# MEM[(__m512d_u * {ref-all})sum1_row_y1_87 + -56B + ivtmp.210_434 * 8], _963, _955
	movq	640(%rsp), %r15	# %sfp, ivtmp.291
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:9335:   return *(__m512d_u *)__P;
	vmovupd	-56(%r10,%rax,8), %zmm2	# MEM[(__m512d_u * {ref-all})sum1_row_y0_88 + -56B + ivtmp.210_434 * 8], _957
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	movq	576(%rsp), %r10	# %sfp, ivtmp.292
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13698:   return (__m512d) ((__v8df)__A + (__v8df)__B);
	vaddpd	%zmm11, %zmm0, %zmm0	# iftmp.5_3, tmp955, _965
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	-56(%r15,%rax,8), %zmm2, %zmm2	# MEM[(__m512d_u * {ref-all})_480 + -56B + ivtmp.210_434 * 8], _957, _956
	movq	512(%rsp), %r15	# %sfp, ivtmp.295
	vsubpd	-56(%r15,%rax,8), %zmm18, %zmm18	# MEM[(__m512d_u * {ref-all})_493 + -56B + ivtmp.210_434 * 8], _946, _945
	movq	384(%rsp), %r15	# %sfp, ivtmp.299
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13698:   return (__m512d) ((__v8df)__A + (__v8df)__B);
	vaddpd	%zmm2, %zmm1, %zmm1	# _956, _955, _954
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:9335:   return *(__m512d_u *)__P;
	vmovupd	-56(%rdi,%rax,8), %zmm2	# MEM[(__m512d_u * {ref-all})_486 + -56B + ivtmp.210_434 * 8], _952
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	-56(%r10,%rax,8), %zmm2, %zmm2	# MEM[(__m512d_u * {ref-all})sq1_row_y1_90 + -56B + ivtmp.210_434 * 8], _952, _944
	movq	448(%rsp), %r10	# %sfp, ivtmp.296
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13818:   return (__m512d) ((__v8df)__A * (__v8df)__B);
	vmulpd	%zmm1, %zmm5, %zmm8	# _954, _145, _942
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13698:   return (__m512d) ((__v8df)__A + (__v8df)__B);
	vaddpd	%zmm18, %zmm2, %zmm2	# _945, _944, _943
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:14500:   return (__m512d) __builtin_ia32_vfnmaddpd512_mask ((__v8df) __A,
	vfnmadd132pd	%zmm1, %zmm2, %zmm8	# _954, _943, tmp974
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:9335:   return *(__m512d_u *)__P;
	vmovupd	-56(%r8,%rax,8), %zmm2	# MEM[(__m512d_u * {ref-all})_498 + -56B + ivtmp.210_434 * 8], _932
	vmovupd	-56(%r12,%rax,8), %zmm1	# MEM[(__m512d_u * {ref-all})sum2_row_y0_94 + -56B + ivtmp.210_434 * 8], _926
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	-56(%r10,%rax,8), %zmm2, %zmm2	# MEM[(__m512d_u * {ref-all})sum2_row_y1_93 + -56B + ivtmp.210_434 * 8], _932, _924
	vsubpd	-56(%r15,%rax,8), %zmm1, %zmm1	# MEM[(__m512d_u * {ref-all})_503 + -56B + ivtmp.210_434 * 8], _926, _925
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13698:   return (__m512d) ((__v8df)__A + (__v8df)__B);
	vaddpd	%zmm8, %zmm0, %zmm0	# tmp974, _965, _934
	vaddpd	%zmm1, %zmm2, %zmm2	# _925, _924, _923
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:9335:   return *(__m512d_u *)__P;
	vmovupd	-56(%r9,%rax,8), %zmm1	# MEM[(__m512d_u * {ref-all})_506 + -56B + ivtmp.210_434 * 8], _921
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	movq	808(%rsp), %r10	# %sfp, ivtmp.300
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:9335:   return *(__m512d_u *)__P;
	movq	352(%rsp), %rcx	# %sfp, ivtmp.302
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	movq	704(%rsp), %r15	# %sfp, ivtmp.303
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13818:   return (__m512d) ((__v8df)__A * (__v8df)__B);
	vmulpd	%zmm2, %zmm5, %zmm20	# _923, _145, _911
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	-56(%r10,%rax,8), %zmm1, %zmm1	# MEM[(__m512d_u * {ref-all})sq2_row_y1_96 + -56B + ivtmp.210_434 * 8], _921, _913
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:9335:   return *(__m512d_u *)__P;
	vmovupd	-56(%rcx,%rax,8), %zmm18	# MEM[(__m512d_u * {ref-all})sq2_row_y0_97 + -56B + ivtmp.210_434 * 8], _915
# is.cc:331:                             iota_epi64(static_cast<std::int64_t>(x0));
	leaq	-7(%rax), %r10	#, _436
# is.cc:118:     return _mm512_setr_epi64(
	leaq	-1(%rax), %rcx	#, _444
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	-56(%r15,%rax,8), %zmm18, %zmm18	# MEM[(__m512d_u * {ref-all})_509 + -56B + ivtmp.210_434 * 8], _915, _914
# is.cc:118:     return _mm512_setr_epi64(
	vmovq	%rcx, %xmm8	# _444, _444
	leaq	-6(%rax), %r15	#, _439
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:3860: 	 { __H, __G, __F, __E, __D, __C, __B, __A };
	vpinsrq	$1, %rax, %xmm8, %xmm8	# ivtmp.210, _444, tmp1025
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13698:   return (__m512d) ((__v8df)__A + (__v8df)__B);
	vaddpd	%zmm18, %zmm1, %zmm1	# _914, _913, _912
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:14500:   return (__m512d) __builtin_ia32_vfnmaddpd512_mask ((__v8df) __A,
	vfnmadd231pd	%zmm2, %zmm20, %zmm1	# _923, _911, tmp993
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13698:   return (__m512d) ((__v8df)__A + (__v8df)__B);
	vaddpd	%zmm1, %zmm0, %zmm0	# tmp993, _934, _903
# is.cc:118:     return _mm512_setr_epi64(
	vmovq	%rdx, %xmm1	# _442, _442
	leaq	-2(%rax), %rdx	#, _443
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:3860: 	 { __H, __G, __F, __E, __D, __C, __B, __A };
	vpinsrq	$1, %rdx, %xmm1, %xmm1	# _443, _442, tmp1026
	vinserti64x2	$0x1, %xmm8, %ymm1, %ymm1	# tmp1025, tmp1026, tmp1024
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:15609:   return (__mmask8) __builtin_ia32_cmppd512_mask ((__v8df) __X,
	vcmppd	$1, %zmm3, %zmm0, %k1	#, v_row_best_err, _903, tmp1009
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4128:   return (__m512d) __builtin_ia32_movapd512_mask ((__v8df) __A,
	vmovapd	%zmm0, %zmm3{%k1}	# _903, v_row_best_err, tmp1009, v_row_best_err
# is.cc:331:                             iota_epi64(static_cast<std::int64_t>(x0));
	vmovq	%r10, %xmm0	# _436, _436
# is.cc:118:     return _mm512_setr_epi64(
	leaq	-5(%rax), %r10	#, _440
	vmovq	%r10, %xmm2	# _440, _440
	leaq	-4(%rax), %r10	#, _441
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:3860: 	 { __H, __G, __F, __E, __D, __C, __B, __A };
	vpinsrq	$1, %r15, %xmm0, %xmm0	# _439, _436, tmp1029
# is.cc:328:                     for (; x0 + 7 < x_limit; x0 += 8) {
	addq	$8, %rax	#, ivtmp.210
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:3860: 	 { __H, __G, __F, __E, __D, __C, __B, __A };
	vpinsrq	$1, %r10, %xmm2, %xmm2	# _441, _440, tmp1028
	vinserti64x2	$0x1, %xmm2, %ymm0, %ymm0	# tmp1028, tmp1029, tmp1027
	vinserti64x4	$0x1, %ymm1, %zmm0, %zmm0	# tmp1024, tmp1027, _1001
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4248:   return (__m512i) __builtin_ia32_movdqa64_512_mask ((__v8di) __A,
	vmovdqa64	%zmm0, %zmm19{%k1}	# _1001, v_row_best_x0, tmp1009, v_row_best_x0
# is.cc:328:                     for (; x0 + 7 < x_limit; x0 += 8) {
	cmpl	%eax, 360(%rsp)	# ivtmp.210, %sfp
	jg	.L115	#,
	jmp	.L190	#
	.p2align 4
	.p2align 3
.L188:
# is.cc:109:         return x0 < best.x0;
	setl	%cl	#, _756
# is.cc:168:     if (better_result(err, y0, x0, y1, x1, best_error, best)) {
	testb	%cl, %cl	# _756
	je	.L104	#,
	jmp	.L156	#
	.p2align 4
	.p2align 3
.L74:
# is.cc:529:                         const int cand_x0 =
	valignq	$3, %ymm2, %ymm2, %ymm2	#, tmp1151, _1035
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	movl	340(%rsp), %edx	# %sfp, hx
# is.cc:529:                         const int cand_x0 =
	vmovq	%xmm2, %rax	# _1035, _1035
	vmovd	%xmm2, 348(%rsp)	# _1035, %sfp
	valignq	$3, %ymm4, %ymm4, %ymm4	#, tmp1153, thread_best_error
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	addl	%edx, %eax	# hx, thread_best$x1
# is.cc:99:     if (err < best_err) {
	vcomisd	%xmm4, %xmm3	# thread_best_error, _369
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	movl	%eax, 336(%rsp)	# thread_best$x1, %sfp
# is.cc:99:     if (err < best_err) {
	ja	.L149	#,
# is.cc:102:     if (err > best_err) {
	vcomisd	%xmm3, %xmm4	# _369, thread_best_error
	ja	.L148	#,
	movl	372(%rsp), %eax	# %sfp, y0
	movl	%eax, 368(%rsp)	# y0, %sfp
	movl	364(%rsp), %eax	# %sfp, ivtmp.279
	movl	%eax, 344(%rsp)	# ivtmp.279, %sfp
.L87:
# is.cc:108:     if (x0 != best.x0) {
	movl	348(%rsp), %edx	# %sfp, thread_best$x0
	movl	304(%rsp), %r10d	# %sfp, cand_x0
	cmpl	%r10d, %edx	# cand_x0, thread_best$x0
	je	.L111	#,
# is.cc:109:         return x0 < best.x0;
	movl	%edx, 304(%rsp)	# thread_best$x0, %sfp
	movl	%r10d, 348(%rsp)	# cand_x0, %sfp
	setl	%al	#, _694
.L193:
# is.cc:112:         return y1 < best.y1;
	movl	336(%rsp), %edx	# %sfp, thread_best$x1
	vmovapd	%xmm4, %xmm1	# thread_best_error, _111
	vmovapd	%xmm3, %xmm4	# _369, thread_best_error
	movl	%edx, 312(%rsp)	# thread_best$x1, %sfp
	movl	300(%rsp), %edx	# %sfp, cand_x1
	movl	%edx, 336(%rsp)	# cand_x1, %sfp
	jmp	.L110	#
	.p2align 4
	.p2align 3
.L53:
# is.cc:529:                         const int cand_x0 =
	vextracti64x2	$2, %zmm19, %xmm4	#, v_row_best_x0, _581
	vextracti64x4	$0x1, %zmm19, %ymm2	# v_row_best_x0, tmp1151
	vmovq	%xmm4, %r10	# _581, _581
	vmovd	%xmm4, 304(%rsp)	# _581, %sfp
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	addl	340(%rsp), %r10d	# %sfp, thread_best$x1
	vextractf64x4	$0x1, %zmm3, %ymm4	# v_row_best_err, tmp1153
	vextractf64x2	$2, %zmm3, %xmm3	#, v_row_best_err, _226
# is.cc:99:     if (err < best_err) {
	vcomisd	%xmm3, %xmm1	# _226, _247
	ja	.L61	#,
# is.cc:102:     if (err > best_err) {
	vcomisd	%xmm1, %xmm3	# _247, _226
	ja	.L137	#,
	movl	372(%rsp), %eax	# %sfp, y0
	movl	%eax, 368(%rsp)	# y0, %sfp
	movl	364(%rsp), %eax	# %sfp, ivtmp.279
	movl	%eax, 344(%rsp)	# ivtmp.279, %sfp
.L63:
# is.cc:108:     if (x0 != best.x0) {
	movl	312(%rsp), %eax	# %sfp, thread_best$x0
	cmpl	%eax, 304(%rsp)	# thread_best$x0, %sfp
	jne	.L66	#,
# is.cc:111:     if (y1 != best.y1) {
	movl	344(%rsp), %edx	# %sfp, thread_best$y1
	cmpl	%edx, 364(%rsp)	# thread_best$y1, %sfp
	jne	.L67	#,
# is.cc:114:     return x1 < best.x1;
	cmpl	300(%rsp), %r10d	# %sfp, thread_best$x1
.L67:
# is.cc:112:         return y1 < best.y1;
	movl	304(%rsp), %edx	# %sfp, thread_best$x0
	setl	%al	#, _406
	movl	%r10d, 296(%rsp)	# thread_best$x1, %sfp
	vmovapd	%xmm1, %xmm0	# _247, thread_best_error
	movl	300(%rsp), %r10d	# %sfp, thread_best$x1
	movl	%edx, 348(%rsp)	# thread_best$x0, %sfp
# is.cc:533:                         if (better_result(
	testb	%al, %al	# _406
	jne	.L65	#,
	.p2align 4
	.p2align 3
.L62:
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	movl	340(%rsp), %edx	# %sfp, hx
# is.cc:529:                         const int cand_x0 =
	vpextrq	$1, %xmm2, %rax	# tmp818, _344
	vunpckhpd	%xmm4, %xmm4, %xmm1	# tmp820, _365
	movl	%eax, 312(%rsp)	# _344, %sfp
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	addl	%edx, %eax	# hx, cand_x1
# is.cc:99:     if (err < best_err) {
	vcomisd	%xmm1, %xmm0	# _365, thread_best_error
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	movl	%eax, 336(%rsp)	# cand_x1, %sfp
# is.cc:99:     if (err < best_err) {
	ja	.L81	#,
# is.cc:102:     if (err > best_err) {
	vcomisd	%xmm0, %xmm1	# thread_best_error, _365
	ja	.L70	#,
# is.cc:105:     if (y0 != best.y0) {
	movl	372(%rsp), %edx	# %sfp, y0
	cmpl	%edx, 368(%rsp)	# y0, %sfp
	je	.L218	#,
# is.cc:533:                         if (better_result(
	jle	.L70	#,
	.p2align 4
	.p2align 3
.L81:
# is.cc:529:                         const int cand_x0 =
	vextracti64x2	$1, %ymm2, %xmm3	#, tmp1151, _799
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	movl	340(%rsp), %edx	# %sfp, hx
# is.cc:529:                         const int cand_x0 =
	vmovq	%xmm3, %rax	# _799, _799
	vmovd	%xmm3, 304(%rsp)	# _799, %sfp
	vextractf64x2	$1, %ymm4, %xmm3	#, tmp1153, _369
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	addl	%edx, %eax	# hx, cand_x1
# is.cc:99:     if (err < best_err) {
	vcomisd	%xmm3, %xmm1	# _369, _365
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	movl	%eax, 300(%rsp)	# cand_x1, %sfp
# is.cc:99:     if (err < best_err) {
	ja	.L74	#,
# is.cc:102:     if (err > best_err) {
	vcomisd	%xmm1, %xmm3	# _365, _369
	ja	.L143	#,
# is.cc:544:                             thread_best.y0 = y0;
	movl	372(%rsp), %eax	# %sfp, y0
	movl	%eax, 368(%rsp)	# y0, %sfp
# is.cc:546:                             thread_best.y1 = y1;
	movl	364(%rsp), %eax	# %sfp, ivtmp.279
	movl	%eax, 344(%rsp)	# ivtmp.279, %sfp
.L76:
# is.cc:108:     if (x0 != best.x0) {
	movl	312(%rsp), %edx	# %sfp, cand_x0
	cmpl	%edx, 304(%rsp)	# cand_x0, %sfp
	jne	.L83	#,
# is.cc:111:     if (y1 != best.y1) {
	movl	344(%rsp), %edx	# %sfp, thread_best$y1
	cmpl	%edx, 364(%rsp)	# thread_best$y1, %sfp
	jne	.L83	#,
# is.cc:114:     return x1 < best.x1;
	movl	336(%rsp), %r10d	# %sfp, cand_x1
	vmovapd	%xmm1, %xmm0	# _365, thread_best_error
	cmpl	%r10d, 300(%rsp)	# cand_x1, %sfp
	setl	296(%rsp)	#, %sfp
	jmp	.L85	#
	.p2align 4
	.p2align 3
.L37:
# is.cc:529:                         const int cand_x0 =
	vextracti64x2	$1, %ymm2, %xmm4	#, tmp1150, _1049
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	movl	340(%rsp), %edx	# %sfp, hx
# is.cc:529:                         const int cand_x0 =
	vmovq	%xmm4, %rax	# _1049, _1049
	movl	%eax, %r10d	# _1049, thread_best$x0
	vextractf64x2	$1, %ymm1, %xmm4	#, tmp1152, _332
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	addl	%edx, %eax	# hx, cand_x1
# is.cc:99:     if (err < best_err) {
	vcomisd	%xmm4, %xmm8	# _332, _260
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	movl	%eax, 304(%rsp)	# cand_x1, %sfp
# is.cc:99:     if (err < best_err) {
	ja	.L45	#,
# is.cc:102:     if (err > best_err) {
	vcomisd	%xmm8, %xmm4	# _260, _332
	ja	.L133	#,
	movl	372(%rsp), %eax	# %sfp, y0
	movl	%eax, 368(%rsp)	# y0, %sfp
	movl	364(%rsp), %eax	# %sfp, ivtmp.279
	movl	%eax, 344(%rsp)	# ivtmp.279, %sfp
.L47:
# is.cc:108:     if (x0 != best.x0) {
	cmpl	312(%rsp), %r10d	# %sfp, thread_best$x0
	jne	.L50	#,
# is.cc:111:     if (y1 != best.y1) {
	movl	364(%rsp), %edx	# %sfp, ivtmp.279
	cmpl	%edx, 344(%rsp)	# ivtmp.279, %sfp
	jne	.L51	#,
# is.cc:114:     return x1 < best.x1;
	movl	300(%rsp), %eax	# %sfp, cand_x1
	movl	%r10d, 348(%rsp)	# thread_best$x0, %sfp
	vmovapd	%xmm8, %xmm0	# _260, thread_best_error
	cmpl	%eax, 304(%rsp)	# cand_x1, %sfp
	movl	%eax, 336(%rsp)	# cand_x1, %sfp
	setl	296(%rsp)	#, %sfp
# is.cc:533:                         if (better_result(
	cmpb	$0, 296(%rsp)	#, %sfp
	je	.L46	#,
	.p2align 4
	.p2align 3
.L45:
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	movl	340(%rsp), %edx	# %sfp, hx
# is.cc:529:                         const int cand_x0 =
	valignq	$3, %ymm2, %ymm2, %ymm2	#, tmp1150, _230
	valignq	$3, %ymm1, %ymm1, %ymm1	#, tmp1152, _247
	vmovq	%xmm2, %rax	# _230, _230
	vmovd	%xmm2, 312(%rsp)	# _230, %sfp
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	addl	%edx, %eax	# hx, thread_best$x1
# is.cc:99:     if (err < best_err) {
	vcomisd	%xmm1, %xmm4	# _247, _332
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	movl	%eax, 300(%rsp)	# thread_best$x1, %sfp
# is.cc:99:     if (err < best_err) {
	ja	.L53	#,
# is.cc:102:     if (err > best_err) {
	vcomisd	%xmm4, %xmm1	# _332, _247
	ja	.L135	#,
	movl	372(%rsp), %eax	# %sfp, y0
	movl	%eax, 368(%rsp)	# y0, %sfp
	movl	364(%rsp), %eax	# %sfp, ivtmp.279
	movl	%eax, 344(%rsp)	# ivtmp.279, %sfp
.L55:
# is.cc:108:     if (x0 != best.x0) {
	movl	312(%rsp), %edx	# %sfp, thread_best$x0
	cmpl	%r10d, %edx	# thread_best$x0, thread_best$x0
	jne	.L58	#,
# is.cc:111:     if (y1 != best.y1) {
	movl	364(%rsp), %r10d	# %sfp, ivtmp.279
	cmpl	%r10d, 344(%rsp)	# ivtmp.279, %sfp
	jne	.L59	#,
# is.cc:114:     return x1 < best.x1;
	movl	304(%rsp), %r10d	# %sfp, cand_x1
	movl	%edx, 348(%rsp)	# thread_best$x0, %sfp
	vmovapd	%xmm4, %xmm0	# _332, thread_best_error
	cmpl	300(%rsp), %r10d	# %sfp, cand_x1
	movl	%r10d, 336(%rsp)	# cand_x1, %sfp
	setg	%al	#, _1040
	jmp	.L60	#
	.p2align 4
	.p2align 3
.L30:
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	movl	340(%rsp), %edx	# %sfp, hx
# is.cc:529:                         const int cand_x0 =
	vpextrq	$1, %xmm2, %rax	# tmp742, _410
	vunpckhpd	%xmm1, %xmm1, %xmm8	# tmp744, _260
	movl	%eax, 312(%rsp)	# _410, %sfp
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	addl	%edx, %eax	# hx, cand_x1
# is.cc:99:     if (err < best_err) {
	vcomisd	%xmm8, %xmm4	# _260, thread_best_error
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	movl	%eax, 300(%rsp)	# cand_x1, %sfp
# is.cc:99:     if (err < best_err) {
	ja	.L37	#,
# is.cc:102:     if (err > best_err) {
	vcomisd	%xmm4, %xmm8	# thread_best_error, _260
	ja	.L131	#,
# is.cc:106:         return y0 < best.y0;
	movl	368(%rsp), %edx	# %sfp, thread_best$y0
	movl	372(%rsp), %r10d	# %sfp, y0
	vmovapd	%xmm4, %xmm0	# thread_best_error, thread_best_error
	cmpl	%r10d, %edx	# y0, thread_best$y0
	setg	%al	#, _1098
# is.cc:105:     if (y0 != best.y0) {
	jne	.L44	#,
	movl	348(%rsp), %eax	# %sfp, thread_best$x0
# is.cc:108:     if (x0 != best.x0) {
	movl	312(%rsp), %edx	# %sfp, cand_x0
# is.cc:105:     if (y0 != best.y0) {
	movl	%eax, 304(%rsp)	# thread_best$x0, %sfp
	movl	336(%rsp), %eax	# %sfp, thread_best$x1
	movl	%eax, 296(%rsp)	# thread_best$x1, %sfp
# is.cc:108:     if (x0 != best.x0) {
	cmpl	304(%rsp), %edx	# %sfp, cand_x0
	je	.L219	#,
.L42:
# is.cc:109:         return x0 < best.x0;
	movl	304(%rsp), %edx	# %sfp, cand_x0
	setl	%al	#, _1098
	movl	%edx, 348(%rsp)	# cand_x0, %sfp
	movl	296(%rsp), %edx	# %sfp, cand_x1
	movl	%edx, 336(%rsp)	# cand_x1, %sfp
	jmp	.L44	#
	.p2align 4
	.p2align 3
.L31:
# is.cc:106:         return y0 < best.y0;
	setg	%al	#, _1131
	jmp	.L36	#
	.p2align 4
	.p2align 3
.L215:
	movslq	320(%rsp), %rax	# %sfp,
	vmovq	%r11, %xmm3	# _1340, _1340
	movq	%rcx, 320(%rsp)	# ivtmp.285, %sfp
	movq	%r15, %r11	# ivtmp.302, ivtmp.302
	movq	%rax, %r10	#,
	addl	284(%rsp), %r10d	# %sfp, ivtmp.166
	jmp	.L100	#
	.p2align 4
	.p2align 3
.L222:
# is.cc:102:     if (err > best_err) {
	vcomisd	%xmm4, %xmm0	# thread_best_error, err
	ja	.L92	#,
# is.cc:105:     if (y0 != best.y0) {
	movl	372(%rsp), %ecx	# %sfp, y0
	cmpl	%ecx, 368(%rsp)	# y0, %sfp
	je	.L220	#,
# is.cc:106:         return y0 < best.y0;
	setg	%cl	#, _627
.L99:
# is.cc:168:     if (better_result(err, y0, x0, y1, x1, best_error, best)) {
	testb	%cl, %cl	# _627
	jne	.L152	#,
.L92:
# is.cc:550:                     for (; x0 < x_limit; ++x0) {
	incq	%rax	# ivtmp.139
	cmpl	%r10d, 332(%rsp)	# ivtmp.166, %sfp
	je	.L221	#,
.L153:
	incl	%r10d	# ivtmp.166
.L100:
# is.cc:85:         - plane[static_cast<std::size_t>(y1) * stride + x0]
	movq	352(%rsp), %rcx	# %sfp, ivtmp.281
	movq	768(%rsp), %rdx	# %sfp, ivtmp.280
	vmovsd	(%rsi,%rax,8), %xmm0	# MEM[(const double *)_323 + ivtmp.139_363 * 8], MEM[(const double *)_323 + ivtmp.139_363 * 8]
	movl	%eax, %r15d	# ivtmp.139, x0
	vmovsd	(%rcx,%rax,8), %xmm2	# MEM[(const double *)_1240 + ivtmp.139_363 * 8], MEM[(const double *)_1240 + ivtmp.139_363 * 8]
	vsubsd	(%rdx,%rax,8), %xmm2, %xmm2	# MEM[(const double *)_1282 + ivtmp.139_363 * 8], MEM[(const double *)_1240 + ivtmp.139_363 * 8], _114
# is.cc:86:         - plane[static_cast<std::size_t>(y0) * stride + x1]
	movq	776(%rsp), %rdx	# %sfp, ivtmp.283
# is.cc:85:         - plane[static_cast<std::size_t>(y1) * stride + x0]
	movq	320(%rsp), %rcx	# %sfp, ivtmp.285
# is.cc:86:         - plane[static_cast<std::size_t>(y0) * stride + x1]
	vsubsd	(%rdx,%rax,8), %xmm2, %xmm2	# MEM[(const double *)_709 + ivtmp.139_363 * 8], _114, _19
# is.cc:85:         - plane[static_cast<std::size_t>(y1) * stride + x0]
	movq	792(%rsp), %rdx	# %sfp, ivtmp.288
# is.cc:87:         + plane[static_cast<std::size_t>(y0) * stride + x0];
	vaddsd	0(%r13,%rax,8), %xmm2, %xmm2	# MEM[(const double *)_1017 + ivtmp.139_363 * 8], _19, _1191
# is.cc:85:         - plane[static_cast<std::size_t>(y1) * stride + x0]
	vmovsd	(%rcx,%rax,8), %xmm1	# MEM[(const double *)_1122 + ivtmp.139_363 * 8], MEM[(const double *)_1122 + ivtmp.139_363 * 8]
	vsubsd	(%rdx,%rax,8), %xmm0, %xmm0	# MEM[(const double *)_275 + ivtmp.139_363 * 8], MEM[(const double *)_323 + ivtmp.139_363 * 8], _1212
# is.cc:86:         - plane[static_cast<std::size_t>(y0) * stride + x1]
	movq	640(%rsp), %rdx	# %sfp, ivtmp.291
# is.cc:153:             - (sum_inner * sum_inner) / static_cast<double>(n_inner);
	vmulsd	%xmm2, %xmm2, %xmm2	# _1191, _1191, _1203
# is.cc:86:         - plane[static_cast<std::size_t>(y0) * stride + x1]
	vsubsd	(%rdx,%rax,8), %xmm0, %xmm0	# MEM[(const double *)_100 + ivtmp.139_363 * 8], _1212, _1215
# is.cc:87:         + plane[static_cast<std::size_t>(y0) * stride + x0];
	movq	376(%rsp), %rdx	# %sfp, ivtmp.290
# is.cc:153:             - (sum_inner * sum_inner) / static_cast<double>(n_inner);
	vdivsd	%xmm6, %xmm2, %xmm2	# _59, _1203, _1204
# is.cc:87:         + plane[static_cast<std::size_t>(y0) * stride + x0];
	vaddsd	(%rdx,%rax,8), %xmm0, %xmm0	# MEM[(const double *)_1149 + ivtmp.139_363 * 8], _1215, _1218
# is.cc:85:         - plane[static_cast<std::size_t>(y1) * stride + x0]
	movq	784(%rsp), %rdx	# %sfp, ivtmp.284
	vsubsd	(%rdx,%rax,8), %xmm1, %xmm1	# MEM[(const double *)_1148 + ivtmp.139_363 * 8], MEM[(const double *)_1122 + ivtmp.139_363 * 8], _1196
# is.cc:86:         - plane[static_cast<std::size_t>(y0) * stride + x1]
	movq	800(%rsp), %rdx	# %sfp, ivtmp.287
# is.cc:153:             - (sum_inner * sum_inner) / static_cast<double>(n_inner);
	vmulsd	%xmm0, %xmm0, %xmm0	# _1218, _1218, _1230
# is.cc:86:         - plane[static_cast<std::size_t>(y0) * stride + x1]
	vsubsd	(%rdx,%rax,8), %xmm1, %xmm1	# MEM[(const double *)_368 + ivtmp.139_363 * 8], _1196, _1199
# is.cc:85:         - plane[static_cast<std::size_t>(y1) * stride + x0]
	movq	576(%rsp), %rdx	# %sfp, ivtmp.292
# is.cc:87:         + plane[static_cast<std::size_t>(y0) * stride + x0];
	vaddsd	(%r14,%rax,8), %xmm1, %xmm1	# MEM[(const double *)_364 + ivtmp.139_363 * 8], _1199, _1202
# is.cc:153:             - (sum_inner * sum_inner) / static_cast<double>(n_inner);
	vdivsd	%xmm6, %xmm0, %xmm0	# _59, _1230, _1231
# is.cc:152:         const double sse_inner = square_sum_inner
	vsubsd	%xmm2, %xmm1, %xmm1	# _1204, _1202, sse_inner_1205
# is.cc:85:         - plane[static_cast<std::size_t>(y1) * stride + x0]
	vmovsd	(%rdi,%rax,8), %xmm2	# MEM[(const double *)_1141 + ivtmp.139_363 * 8], MEM[(const double *)_1141 + ivtmp.139_363 * 8]
	vsubsd	(%rdx,%rax,8), %xmm2, %xmm2	# MEM[(const double *)_1139 + ivtmp.139_363 * 8], MEM[(const double *)_1141 + ivtmp.139_363 * 8], _1223
# is.cc:86:         - plane[static_cast<std::size_t>(y0) * stride + x1]
	movq	512(%rsp), %rdx	# %sfp, ivtmp.295
# is.cc:165:         err += sse_inner + sse_outer;
	vaddsd	%xmm9, %xmm1, %xmm1	# tmp1180, sse_inner_1205, _1206
# is.cc:86:         - plane[static_cast<std::size_t>(y0) * stride + x1]
	vsubsd	(%rdx,%rax,8), %xmm2, %xmm2	# MEM[(const double *)_1123 + ivtmp.139_363 * 8], _1223, _1226
# is.cc:85:         - plane[static_cast<std::size_t>(y1) * stride + x0]
	movq	448(%rsp), %rdx	# %sfp, ivtmp.296
# is.cc:87:         + plane[static_cast<std::size_t>(y0) * stride + x0];
	vaddsd	(%rbx,%rax,8), %xmm2, %xmm2	# MEM[(const double *)_1120 + ivtmp.139_363 * 8], _1226, _1229
# is.cc:152:         const double sse_inner = square_sum_inner
	vsubsd	%xmm0, %xmm2, %xmm0	# _1231, _1229, sse_inner_1232
# is.cc:85:         - plane[static_cast<std::size_t>(y1) * stride + x0]
	vmovsd	(%r8,%rax,8), %xmm2	# MEM[(const double *)_1116 + ivtmp.139_363 * 8], MEM[(const double *)_1116 + ivtmp.139_363 * 8]
	vsubsd	(%rdx,%rax,8), %xmm2, %xmm2	# MEM[(const double *)_1112 + ivtmp.139_363 * 8], MEM[(const double *)_1116 + ivtmp.139_363 * 8], _451
# is.cc:86:         - plane[static_cast<std::size_t>(y0) * stride + x1]
	movq	384(%rsp), %rdx	# %sfp, ivtmp.299
# is.cc:165:         err += sse_inner + sse_outer;
	vaddsd	%xmm9, %xmm0, %xmm0	# tmp1180, sse_inner_1232, _1233
# is.cc:86:         - plane[static_cast<std::size_t>(y0) * stride + x1]
	vsubsd	(%rdx,%rax,8), %xmm2, %xmm2	# MEM[(const double *)_1087 + ivtmp.139_363 * 8], _451, _478
# is.cc:87:         + plane[static_cast<std::size_t>(y0) * stride + x0];
	vaddsd	(%r12,%rax,8), %xmm2, %xmm2	# MEM[(const double *)_1085 + ivtmp.139_363 * 8], _478, _483
# is.cc:85:         - plane[static_cast<std::size_t>(y1) * stride + x0]
	movq	808(%rsp), %rdx	# %sfp, ivtmp.300
# is.cc:165:         err += sse_inner + sse_outer;
	vaddsd	%xmm0, %xmm1, %xmm1	# _1233, _1206, err
# is.cc:85:         - plane[static_cast<std::size_t>(y1) * stride + x0]
	vmovsd	(%r9,%rax,8), %xmm0	# MEM[(const double *)_1081 + ivtmp.139_363 * 8], MEM[(const double *)_1081 + ivtmp.139_363 * 8]
	vsubsd	(%rdx,%rax,8), %xmm0, %xmm0	# MEM[(const double *)_1058 + ivtmp.139_363 * 8], MEM[(const double *)_1081 + ivtmp.139_363 * 8], _642
# is.cc:86:         - plane[static_cast<std::size_t>(y0) * stride + x1]
	movq	704(%rsp), %rdx	# %sfp, ivtmp.303
# is.cc:153:             - (sum_inner * sum_inner) / static_cast<double>(n_inner);
	vmulsd	%xmm2, %xmm2, %xmm2	# _483, _483, _637
# is.cc:86:         - plane[static_cast<std::size_t>(y0) * stride + x1]
	vsubsd	(%rdx,%rax,8), %xmm0, %xmm0	# MEM[(const double *)_1053 + ivtmp.139_363 * 8], _642, _645
# is.cc:153:             - (sum_inner * sum_inner) / static_cast<double>(n_inner);
	vdivsd	%xmm6, %xmm2, %xmm2	# _59, _637, _636
# is.cc:87:         + plane[static_cast<std::size_t>(y0) * stride + x0];
	vaddsd	(%r11,%rax,8), %xmm0, %xmm0	# MEM[(const double *)_1051 + ivtmp.139_363 * 8], _645, _638
# is.cc:152:         const double sse_inner = square_sum_inner
	vsubsd	%xmm2, %xmm0, %xmm0	# _636, _638, sse_inner_635
# is.cc:165:         err += sse_inner + sse_outer;
	vaddsd	%xmm9, %xmm0, %xmm0	# tmp1180, sse_inner_635, _634
# is.cc:165:         err += sse_inner + sse_outer;
	vaddsd	%xmm1, %xmm0, %xmm0	# err, _634, err
# is.cc:99:     if (err < best_err) {
	vcomisd	%xmm0, %xmm4	# err, thread_best_error
	jbe	.L222	#,
# is.cc:173:         best.y1 = y1;
	movl	364(%rsp), %ecx	# %sfp, ivtmp.279
# is.cc:170:         best.x0 = x0;
	movl	%eax, 348(%rsp)	# ivtmp.139, %sfp
# is.cc:172:         best.x1 = x1;
	movl	%r10d, 336(%rsp)	# ivtmp.166, %sfp
# is.cc:169:         best_error = err;
	vmovapd	%xmm0, %xmm4	# err, thread_best_error
# is.cc:550:                     for (; x0 < x_limit; ++x0) {
	incq	%rax	# ivtmp.139
# is.cc:173:         best.y1 = y1;
	movl	%ecx, 344(%rsp)	# ivtmp.279, %sfp
# is.cc:171:         best.y0 = y0;
	movl	372(%rsp), %ecx	# %sfp, y0
	movl	%ecx, 368(%rsp)	# y0, %sfp
# is.cc:550:                     for (; x0 < x_limit; ++x0) {
	cmpl	%r10d, 332(%rsp)	# ivtmp.166, %sfp
	jne	.L153	#,
.L221:
	movq	%r11, %r15	# ivtmp.302, ivtmp.302
	movq	320(%rsp), %rcx	# %sfp, ivtmp.285
	vmovq	%xmm3, %r11	# _1340, _1340
	jmp	.L103	#
	.p2align 4
	.p2align 3
.L220:
# is.cc:108:     if (x0 != best.x0) {
	cmpl	%eax, 348(%rsp)	# ivtmp.139, %sfp
	jne	.L95	#,
# is.cc:111:     if (y1 != best.y1) {
	movl	364(%rsp), %edx	# %sfp, ivtmp.279
	cmpl	%edx, 344(%rsp)	# ivtmp.279, %sfp
	je	.L223	#,
# is.cc:112:         return y1 < best.y1;
	setg	%cl	#, _628
.L98:
# is.cc:168:     if (better_result(err, y0, x0, y1, x1, best_error, best)) {
	testb	%cl, %cl	# _628
	je	.L92	#,
.L152:
# is.cc:173:         best.y1 = y1;
	movl	364(%rsp), %ecx	# %sfp, ivtmp.279
# is.cc:172:         best.x1 = x1;
	movl	%r10d, 336(%rsp)	# ivtmp.166, %sfp
# is.cc:170:         best.x0 = x0;
	movl	%r15d, 348(%rsp)	# x0, %sfp
# is.cc:169:         best_error = err;
	vmovapd	%xmm0, %xmm4	# err, thread_best_error
# is.cc:173:         best.y1 = y1;
	movl	%ecx, 344(%rsp)	# ivtmp.279, %sfp
# is.cc:171:         best.y0 = y0;
	movl	372(%rsp), %ecx	# %sfp, y0
	movl	%ecx, 368(%rsp)	# y0, %sfp
	jmp	.L92	#
	.p2align 4
	.p2align 3
.L149:
# is.cc:546:                             thread_best.y1 = y1;
	movl	364(%rsp), %eax	# %sfp, ivtmp.279
	movl	%eax, 344(%rsp)	# ivtmp.279, %sfp
# is.cc:544:                             thread_best.y0 = y0;
	movl	372(%rsp), %eax	# %sfp, y0
	movl	%eax, 368(%rsp)	# y0, %sfp
	jmp	.L86	#
	.p2align 4
	.p2align 3
.L61:
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	movl	340(%rsp), %edx	# %sfp, hx
# is.cc:529:                         const int cand_x0 =
	vpextrq	$1, %xmm2, %rax	# tmp813, _1401
	vunpckhpd	%xmm4, %xmm4, %xmm1	# tmp815, _365
	movl	%eax, 312(%rsp)	# _1401, %sfp
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	addl	%edx, %eax	# hx, cand_x1
# is.cc:99:     if (err < best_err) {
	vcomisd	%xmm1, %xmm3	# _365, _226
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	movl	%eax, 336(%rsp)	# cand_x1, %sfp
# is.cc:99:     if (err < best_err) {
	ja	.L81	#,
# is.cc:102:     if (err > best_err) {
	movl	364(%rsp), %eax	# %sfp, ivtmp.279
	vcomisd	%xmm3, %xmm1	# _226, _365
	movl	%eax, 344(%rsp)	# ivtmp.279, %sfp
	ja	.L140	#,
	movl	372(%rsp), %eax	# %sfp, y0
# is.cc:108:     if (x0 != best.x0) {
	movl	304(%rsp), %edx	# %sfp, thread_best$x0
# is.cc:102:     if (err > best_err) {
	movl	%eax, 368(%rsp)	# y0, %sfp
# is.cc:108:     if (x0 != best.x0) {
	cmpl	%edx, 312(%rsp)	# thread_best$x0, %sfp
	je	.L224	#,
.L78:
# is.cc:109:         return x0 < best.x0;
	setl	%al	#, _106
	jmp	.L80	#
	.p2align 4
	.p2align 3
.L210:
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	movl	340(%rsp), %edx	# %sfp, hx
# is.cc:529:                         const int cand_x0 =
	vpextrq	$1, %xmm18, %rax	# tmp1138, _1453
	vunpckhpd	%xmm8, %xmm8, %xmm8	# tmp1140, _260
	movl	%eax, 312(%rsp)	# _1453, %sfp
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	addl	%edx, %eax	# hx, cand_x1
# is.cc:99:     if (err < best_err) {
	vcomisd	%xmm8, %xmm0	# _260, thread_best_error
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	movl	%eax, 300(%rsp)	# cand_x1, %sfp
# is.cc:99:     if (err < best_err) {
	ja	.L37	#,
# is.cc:102:     if (err > best_err) {
	vcomisd	%xmm0, %xmm8	# thread_best_error, _260
	jbe	.L182	#,
# is.cc:545:                             thread_best.x1 = cand_x1;
	movl	296(%rsp), %eax	# %sfp, cand_x1
# is.cc:543:                             thread_best.x0 = cand_x0;
	movl	%r10d, 348(%rsp)	# _116, %sfp
# is.cc:545:                             thread_best.x1 = cand_x1;
	movl	%eax, 336(%rsp)	# cand_x1, %sfp
# is.cc:546:                             thread_best.y1 = y1;
	movl	364(%rsp), %eax	# %sfp, ivtmp.279
	movl	%eax, 344(%rsp)	# ivtmp.279, %sfp
# is.cc:544:                             thread_best.y0 = y0;
	movl	372(%rsp), %eax	# %sfp, y0
	movl	%eax, 368(%rsp)	# y0, %sfp
	jmp	.L38	#
	.p2align 4
	.p2align 3
.L95:
# is.cc:109:         return x0 < best.x0;
	cmpl	%eax, 348(%rsp)	# x0, %sfp
	setg	%cl	#, _627
	jmp	.L99	#
.L83:
	movl	336(%rsp), %r10d	# %sfp, thread_best$x1
	setl	296(%rsp)	#, %sfp
	vmovapd	%xmm1, %xmm0	# _365, thread_best_error
	jmp	.L85	#
.L223:
# is.cc:114:     return x1 < best.x1;
	cmpl	336(%rsp), %r10d	# %sfp, ivtmp.166
	setl	%cl	#, _628
	jmp	.L98	#
.L143:
# is.cc:546:                             thread_best.y1 = y1;
	movl	364(%rsp), %eax	# %sfp, ivtmp.279
# is.cc:545:                             thread_best.x1 = cand_x1;
	movl	336(%rsp), %r10d	# %sfp, thread_best$x1
# is.cc:542:                             thread_best_error = row_best_err_arr[lane];
	vmovapd	%xmm1, %xmm0	# _365, thread_best_error
# is.cc:546:                             thread_best.y1 = y1;
	movl	%eax, 344(%rsp)	# ivtmp.279, %sfp
# is.cc:544:                             thread_best.y0 = y0;
	movl	372(%rsp), %eax	# %sfp, y0
	movl	%eax, 368(%rsp)	# y0, %sfp
	jmp	.L75	#
.L135:
# is.cc:102:     if (err > best_err) {
	movl	304(%rsp), %eax	# %sfp, cand_x1
	movl	%r10d, 348(%rsp)	# thread_best$x0, %sfp
	vmovapd	%xmm4, %xmm0	# _332, thread_best_error
	movl	%eax, 336(%rsp)	# cand_x1, %sfp
	movl	364(%rsp), %eax	# %sfp, ivtmp.279
	movl	%eax, 344(%rsp)	# ivtmp.279, %sfp
	movl	372(%rsp), %eax	# %sfp, y0
	movl	%eax, 368(%rsp)	# y0, %sfp
	jmp	.L54	#
.L137:
	movl	364(%rsp), %eax	# %sfp, ivtmp.279
	movl	300(%rsp), %r10d	# %sfp, thread_best$x1
	vmovapd	%xmm1, %xmm0	# _247, thread_best_error
	movl	%eax, 344(%rsp)	# ivtmp.279, %sfp
	movl	312(%rsp), %eax	# %sfp, thread_best$x0
	movl	%eax, 348(%rsp)	# thread_best$x0, %sfp
	movl	372(%rsp), %eax	# %sfp, y0
	movl	%eax, 368(%rsp)	# y0, %sfp
	jmp	.L62	#
.L148:
	movl	300(%rsp), %eax	# %sfp, cand_x1
	vmovapd	%xmm3, %xmm4	# _369, thread_best_error
	movl	%eax, 336(%rsp)	# cand_x1, %sfp
	movl	364(%rsp), %eax	# %sfp, ivtmp.279
	movl	%eax, 344(%rsp)	# ivtmp.279, %sfp
	movl	304(%rsp), %eax	# %sfp, cand_x0
	movl	%eax, 348(%rsp)	# cand_x0, %sfp
	movl	372(%rsp), %eax	# %sfp, y0
	movl	%eax, 368(%rsp)	# y0, %sfp
	jmp	.L86	#
.L133:
	movl	300(%rsp), %eax	# %sfp, cand_x1
	vmovapd	%xmm8, %xmm0	# _260, thread_best_error
	movl	%eax, 336(%rsp)	# cand_x1, %sfp
	movl	364(%rsp), %eax	# %sfp, ivtmp.279
	movl	%eax, 344(%rsp)	# ivtmp.279, %sfp
	movl	312(%rsp), %eax	# %sfp, cand_x0
	movl	%eax, 348(%rsp)	# cand_x0, %sfp
	movl	372(%rsp), %eax	# %sfp, y0
	movl	%eax, 368(%rsp)	# y0, %sfp
	jmp	.L46	#
.L139:
# is.cc:546:                             thread_best.y1 = y1;
	movl	364(%rsp), %eax	# %sfp, ivtmp.279
# is.cc:545:                             thread_best.x1 = cand_x1;
	movl	296(%rsp), %r10d	# %sfp, thread_best$x1
# is.cc:546:                             thread_best.y1 = y1;
	movl	%eax, 344(%rsp)	# ivtmp.279, %sfp
.L140:
# is.cc:102:     if (err > best_err) {
	movl	304(%rsp), %eax	# %sfp, thread_best$x0
	vmovapd	%xmm3, %xmm0	# _226, thread_best_error
	movl	%eax, 348(%rsp)	# thread_best$x0, %sfp
	movl	372(%rsp), %eax	# %sfp, y0
	movl	%eax, 368(%rsp)	# y0, %sfp
	jmp	.L70	#
.L111:
# is.cc:111:     if (y1 != best.y1) {
	movl	344(%rsp), %edx	# %sfp, thread_best$y1
	cmpl	%edx, 364(%rsp)	# thread_best$y1, %sfp
	je	.L112	#,
# is.cc:112:         return y1 < best.y1;
	movl	348(%rsp), %edx	# %sfp, thread_best$x0
	setl	%al	#, _694
	movl	%edx, 304(%rsp)	# thread_best$x0, %sfp
	jmp	.L193	#
.L50:
# is.cc:109:         return x0 < best.x0;
	movl	312(%rsp), %eax	# %sfp, cand_x0
	setl	296(%rsp)	#, %sfp
	vmovapd	%xmm8, %xmm0	# _260, thread_best_error
	movl	%eax, 348(%rsp)	# cand_x0, %sfp
	movl	300(%rsp), %eax	# %sfp, cand_x1
	movl	%eax, 336(%rsp)	# cand_x1, %sfp
	jmp	.L52	#
.L209:
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	movl	340(%rsp), %eax	# %sfp, hx
# is.cc:328:                     for (; x0 + 7 < x_limit; x0 += 8) {
	vmovsd	.LC1(%rip), %xmm0	#, thread_best_error
# is.cc:529:                         const int cand_x0 =
	movl	$0, 304(%rsp)	#, %sfp
# is.cc:296:                         _mm512_set1_pd(std::numeric_limits<double>::infinity());
	vmovapd	%zmm25, %zmm3	# v_row_best_err, v_row_best_err
# is.cc:299:                     int x0 = 0;
	movl	$0, 320(%rsp)	#, %sfp
# is.cc:297:                     __m512i v_row_best_x0 = _mm512_setzero_si512();
	vpxord	%xmm19, %xmm19, %xmm19	# v_row_best_x0
	vpxor	%xmm2, %xmm2, %xmm2	# tmp1150
	vmovapd	%ymm28, %ymm1	# tmp1194, tmp1152
# is.cc:531:                         const int cand_x1 = cand_x0 + hx;
	movl	%eax, 296(%rsp)	# hx, %sfp
	jmp	.L118	#
.L58:
# is.cc:109:         return x0 < best.x0;
	movl	304(%rsp), %edx	# %sfp, cand_x1
	movl	%r10d, 348(%rsp)	# thread_best$x0, %sfp
	setl	%al	#, _1040
	vmovapd	%xmm4, %xmm0	# _332, thread_best_error
	movl	%edx, 336(%rsp)	# cand_x1, %sfp
	jmp	.L60	#
.L66:
	movl	%eax, %edx	# thread_best$x0, thread_best$x0
	movl	%r10d, 296(%rsp)	# thread_best$x1, %sfp
	setl	%al	#, _406
	movl	300(%rsp), %r10d	# %sfp, thread_best$x1
	movl	%edx, 348(%rsp)	# thread_best$x0, %sfp
	vmovapd	%xmm1, %xmm0	# _247, thread_best_error
	jmp	.L68	#
.L131:
# is.cc:102:     if (err > best_err) {
	vmovapd	%xmm4, %xmm0	# thread_best_error, thread_best_error
	jmp	.L38	#
.L138:
	movl	336(%rsp), %r10d	# %sfp, thread_best$x1
	jmp	.L62	#
.L158:
	movl	312(%rsp), %eax	# %sfp, cand_x0
	movl	%r10d, 336(%rsp)	# thread_best$x1, %sfp
	vmovapd	%xmm0, %xmm4	# thread_best_error, thread_best_error
	movl	%eax, 348(%rsp)	# cand_x0, %sfp
	jmp	.L86	#
.L144:
	movl	348(%rsp), %eax	# %sfp, thread_best$x0
	movl	%eax, 312(%rsp)	# thread_best$x0, %sfp
	jmp	.L75	#
.L59:
# is.cc:112:         return y1 < best.y1;
	movl	%edx, 348(%rsp)	# thread_best$x0, %sfp
	movl	304(%rsp), %edx	# %sfp, cand_x1
	setg	%al	#, _1040
	vmovapd	%xmm4, %xmm0	# _332, thread_best_error
	movl	%edx, 336(%rsp)	# cand_x1, %sfp
	jmp	.L60	#
.L79:
	setg	%al	#, _106
	jmp	.L80	#
.L43:
	movl	%edx, 348(%rsp)	# cand_x0, %sfp
	movl	296(%rsp), %edx	# %sfp, cand_x1
	setg	%al	#, _1098
	movl	%edx, 336(%rsp)	# cand_x1, %sfp
	jmp	.L44	#
.L51:
	movl	300(%rsp), %eax	# %sfp, cand_x1
	movl	%r10d, 348(%rsp)	# thread_best$x0, %sfp
	setg	296(%rsp)	#, %sfp
	vmovapd	%xmm8, %xmm0	# _260, thread_best_error
	movl	%eax, 336(%rsp)	# cand_x1, %sfp
	jmp	.L52	#
.L112:
# is.cc:114:     return x1 < best.x1;
	movl	348(%rsp), %edx	# %sfp, thread_best$x0
	movl	300(%rsp), %r10d	# %sfp, cand_x1
	vmovapd	%xmm4, %xmm1	# thread_best_error, _111
	vmovapd	%xmm3, %xmm4	# _369, thread_best_error
	cmpl	%r10d, 336(%rsp)	# cand_x1, %sfp
	movl	%edx, 304(%rsp)	# thread_best$x0, %sfp
	movl	336(%rsp), %edx	# %sfp, thread_best$x1
	movl	%r10d, 336(%rsp)	# cand_x1, %sfp
	setl	%al	#, _694
	movl	%edx, 312(%rsp)	# thread_best$x1, %sfp
	jmp	.L110	#
.L129:
# is.cc:545:                             thread_best.x1 = cand_x1;
	movl	296(%rsp), %eax	# %sfp, cand_x1
	movl	%eax, 336(%rsp)	# cand_x1, %sfp
# is.cc:546:                             thread_best.y1 = y1;
	movl	364(%rsp), %eax	# %sfp, ivtmp.279
	movl	%eax, 344(%rsp)	# ivtmp.279, %sfp
# is.cc:543:                             thread_best.x0 = cand_x0;
	movl	304(%rsp), %eax	# %sfp, cand_x0
	movl	%eax, 348(%rsp)	# cand_x0, %sfp
# is.cc:544:                             thread_best.y0 = y0;
	movl	372(%rsp), %eax	# %sfp, y0
	movl	%eax, 368(%rsp)	# y0, %sfp
	jmp	.L38	#
.L208:
# is.cc:285:                     ? _mm512_div_pd(
	vxorpd	%xmm7, %xmm7, %xmm7	# iftmp.5_3
	jmp	.L119	#
.L214:
# is.cc:105:     if (y0 != best.y0) {
	movl	%r10d, 336(%rsp)	# thread_best$x1, %sfp
	vmovapd	%xmm0, %xmm1	# thread_best_error, _365
	jmp	.L76	#
.L212:
	movl	336(%rsp), %eax	# %sfp, thread_best$x1
	movl	348(%rsp), %r10d	# %sfp, thread_best$x0
	vmovapd	%xmm0, %xmm4	# thread_best_error, _332
	movl	%eax, 304(%rsp)	# thread_best$x1, %sfp
	jmp	.L55	#
.L159:
	movl	312(%rsp), %eax	# %sfp, cand_x0
	movl	%r10d, 300(%rsp)	# thread_best$x1, %sfp
	vmovapd	%xmm0, %xmm3	# thread_best_error, _369
	movl	%eax, 304(%rsp)	# cand_x0, %sfp
	jmp	.L87	#
.L213:
	movl	348(%rsp), %eax	# %sfp, thread_best$x0
	vmovapd	%xmm0, %xmm1	# thread_best_error, _247
	movl	%eax, 312(%rsp)	# thread_best$x0, %sfp
	movl	336(%rsp), %eax	# %sfp, thread_best$x1
	movl	%eax, 300(%rsp)	# thread_best$x1, %sfp
	jmp	.L63	#
.L218:
	movl	348(%rsp), %eax	# %sfp, thread_best$x0
	vmovapd	%xmm0, %xmm3	# thread_best_error, _226
	movl	%eax, 304(%rsp)	# thread_best$x0, %sfp
	jmp	.L71	#
.L211:
	movl	348(%rsp), %eax	# %sfp, thread_best$x0
	vmovapd	%xmm0, %xmm8	# thread_best_error, _260
	movl	%eax, 312(%rsp)	# thread_best$x0, %sfp
	movl	336(%rsp), %eax	# %sfp, thread_best$x1
	movl	%eax, 300(%rsp)	# thread_best$x1, %sfp
	jmp	.L47	#
.L22:
	leal	1(%rax), %edx	#, hy_896
	cmpl	%esi, %edx	# _1300, hy_896
	jg	.L25	#,
	addl	$2, %eax	#, hy
	cmpl	%esi, %eax	# _1300, hy
	jle	.L22	#,
	jmp	.L25	#
.L20:
	call	GOMP_loop_end@PLT	#
# is.cc:571: #pragma omp critical
	call	GOMP_critical_start@PLT	#
# is.cc:573:             if (better_result(
	vmovsd	8(%r13), %xmm0	# *.omp_data_i_23(D).best_error, _221
# is.cc:267:         double thread_best_error = std::numeric_limits<double>::infinity();
	vmovsd	.LC1(%rip), %xmm4	#, thread_best_error
# is.cc:580:                     result
	movq	0(%r13), %rax	# *.omp_data_i_23(D).result, _220
# is.cc:573:             if (better_result(
	movl	$0, 348(%rsp)	#, %sfp
	movl	$0, 344(%rsp)	#, %sfp
	movl	$0, 336(%rsp)	#, %sfp
# is.cc:268:         Result thread_best {0, 0, 0, 0, {0, 0, 0}, {0, 0, 0}};
	movl	$0, 368(%rsp)	#, %sfp
.L120:
# is.cc:102:     if (err > best_err) {
	vcomisd	%xmm0, %xmm4	# _221, thread_best_error
	ja	.L122	#,
# is.cc:105:     if (y0 != best.y0) {
	movl	368(%rsp), %esi	# %sfp, thread_best$y0
	cmpl	%esi, (%rax)	# thread_best$y0, MEM[(const struct Result &)_426].y0
	jne	.L192	#,
# is.cc:108:     if (x0 != best.x0) {
	movl	348(%rsp), %edi	# %sfp, thread_best$x0
	cmpl	%edi, 4(%rax)	# thread_best$x0, MEM[(const struct Result &)_426].x0
	jne	.L192	#,
# is.cc:111:     if (y1 != best.y1) {
	movl	344(%rsp), %esi	# %sfp, thread_best$y1
	cmpl	%esi, 8(%rax)	# thread_best$y1, MEM[(int *)_426 + 8B]
	jne	.L192	#,
# is.cc:114:     return x1 < best.x1;
	movl	336(%rsp), %edi	# %sfp, thread_best$x1
	cmpl	%edi, 12(%rax)	# thread_best$x1, MEM[(int *)_426 + 12B]
.L192:
	setg	%dl	#, _1280
# is.cc:573:             if (better_result(
	testb	%dl, %dl	# _1280
	jne	.L121	#,
	jmp	.L122	#
	.cfi_endproc
.LFE7578:
	.size	_Z7segmentiiPKf._omp_fn.0, .-_Z7segmentiiPKf._omp_fn.0
	.p2align 4
	.globl	_Z20prefix_sums_borderediiiPKfPPdS2_
	.type	_Z20prefix_sums_borderediiiPKfPPdS2_, @function
_Z20prefix_sums_borderediiiPKfPPdS2_:
.LFB7570:
	.cfi_startproc
	pushq	%rbp	#
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
# is.cc:55: #pragma omp parallel for schedule(static)
	vmovq	%rcx, %xmm2	# data, data
	vmovd	%edi, %xmm3	# ny, ny
	xorl	%ecx, %ecx	#
# is.cc:54: ) {
	movq	%rsp, %rbp	#,
	.cfi_def_cfa_register 6
# is.cc:55: #pragma omp parallel for schedule(static)
	vpinsrd	$1, %esi, %xmm3, %xmm0	# nx, ny, _16
# is.cc:54: ) {
	subq	$48, %rsp	#,
# is.cc:55: #pragma omp parallel for schedule(static)
	vpinsrq	$1, %r8, %xmm2, %xmm1	# sum, data, _20
	movl	%edx, -16(%rbp)	# stride, .omp_data_o.2.stride
	leaq	-48(%rbp), %rsi	#, tmp110
	xorl	%edx, %edx	#
	leaq	_Z20prefix_sums_borderediiiPKfPPdS2_._omp_fn.0(%rip), %rdi	#,
	movq	%r9, -32(%rbp)	# square_sum, .omp_data_o.2.square_sum
	vmovdqa	%xmm1, -48(%rbp)	# _20, MEM <vector(2) long unsigned int> [(void *)&.omp_data_o.2]
	vmovq	%xmm0, -24(%rbp)	# _16, MEM <vector(2) int> [(int *)&.omp_data_o.2 + 24B]
	call	GOMP_parallel@PLT	#
# is.cc:80: }
	leave	
	.cfi_def_cfa 7, 8
	ret	
	.cfi_endproc
.LFE7570:
	.size	_Z20prefix_sums_borderediiiPKfPPdS2_, .-_Z20prefix_sums_borderediiiPKfPPdS2_
	.section	.text.unlikely
.LCOLDB8:
	.text
.LHOTB8:
	.p2align 4
	.globl	_Z7segmentiiPKf
	.type	_Z7segmentiiPKf, @function
_Z7segmentiiPKf:
.LFB7576:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA7576
	pushq	%rbp	#
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
# is.cc:25:     return ((nx + doubles_per_64b - 1) / doubles_per_64b) * doubles_per_64b;
	leal	15(%rdx), %eax	#, tmp282
# is.cc:220:     Result result {0, 0, 0, 0, {0, 0, 0}, {0, 0, 0}};
	vpxor	%xmm0, %xmm0, %xmm0	# tmp278
# is.cc:219: Result segment(int ny, int nx, const float *data) {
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
	movl	%edx, %ebx	# nx, nx
# is.cc:224:     const int rows = ny + 1;
	leal	1(%rsi), %r12d	#, rows_32
# is.cc:219: Result segment(int ny, int nx, const float *data) {
	andq	$-64, %rsp	#,
# is.cc:30:         static_cast<std::size_t>(rows) * static_cast<std::size_t>(stride);
	movslq	%r12d, %r12	# rows_32, _87
# is.cc:219: Result segment(int ny, int nx, const float *data) {
	movq	%rdi, %r15	# .result_ptr, .result_ptr
	subq	$320, %rsp	#,
# is.cc:25:     return ((nx + doubles_per_64b - 1) / doubles_per_64b) * doubles_per_64b;
	addl	$8, %ebx	#, _30
# is.cc:220:     Result result {0, 0, 0, 0, {0, 0, 0}, {0, 0, 0}};
	movq	$0, 32(%rdi)	#, <retval>
	vmovdqu8	%ymm0, (%rdi)	# tmp278, <retval>
# is.cc:25:     return ((nx + doubles_per_64b - 1) / doubles_per_64b) * doubles_per_64b;
	cmovns	%ebx, %eax	# tmp282,, _30, _30
# is.cc:219: Result segment(int ny, int nx, const float *data) {
	movl	%esi, 60(%rsp)	# ny, %sfp
	movl	%edx, 40(%rsp)	# nx, %sfp
	movq	%rcx, 32(%rsp)	# data, %sfp
# is.cc:25:     return ((nx + doubles_per_64b - 1) / doubles_per_64b) * doubles_per_64b;
	andl	$-8, %eax	#, _30
# is.cc:226:     double *sum[3] = {nullptr, nullptr, nullptr};
	movq	$0, 64(%rsp)	#, sum[0]
	movq	$0, 72(%rsp)	#, sum[1]
	movq	$0, 80(%rsp)	#, sum[2]
# is.cc:25:     return ((nx + doubles_per_64b - 1) / doubles_per_64b) * doubles_per_64b;
	movl	%eax, 56(%rsp)	# _78, %sfp
# is.cc:30:         static_cast<std::size_t>(rows) * static_cast<std::size_t>(stride);
	cltq
# is.cc:227:     double *square_sum[3] = {nullptr, nullptr, nullptr};
	movq	$0, 192(%rsp)	#, square_sum[0]
	movq	$0, 200(%rsp)	#, square_sum[1]
	movq	$0, 208(%rsp)	#, square_sum[2]
# is.cc:30:         static_cast<std::size_t>(rows) * static_cast<std::size_t>(stride);
	movq	%rax, 48(%rsp)	# _88, %sfp
# is.cc:31:     const std::size_t bytes = elems * sizeof(double);
	xorl	%r14d, %r14d	# ivtmp.431
	leaq	64(%rsp), %rbx	#, tmp397
	leaq	192(%rsp), %r13	#, tmp396
	imulq	%rax, %r12	# _88, _261
	salq	$3, %r12	#, bytes
	vzeroupper
.L230:
# is.cc:33:     void *ptr = std::aligned_alloc(64, bytes);
	movq	%r12, %rsi	# bytes,
	movl	$64, %edi	#,
	call	aligned_alloc@PLT	#
# is.cc:34:     if (!ptr) {
	testq	%rax, %rax	#
	je	.L246	#,
# is.cc:38:     std::memset(ptr, 0, bytes);
	xorl	%esi, %esi	#
	movq	%rax, %rdi	#,
	movq	%r12, %rdx	# bytes,
	call	memset@PLT	#
# is.cc:33:     void *ptr = std::aligned_alloc(64, bytes);
	movq	%r12, %rsi	# bytes,
	movl	$64, %edi	#,
# is.cc:231:             sum[c] = alloc_aligned_plane(rows, stride);
	movq	%rax, (%rbx,%r14)	#, MEM[(double * *)&sum + ivtmp.431_298 * 1]
# is.cc:33:     void *ptr = std::aligned_alloc(64, bytes);
	call	aligned_alloc@PLT	#
# is.cc:34:     if (!ptr) {
	testq	%rax, %rax	#
	je	.L247	#,
# is.cc:38:     std::memset(ptr, 0, bytes);
	movq	%r12, %rdx	# bytes,
	xorl	%esi, %esi	#
	movq	%rax, %rdi	#,
	call	memset@PLT	#
# is.cc:232:             square_sum[c] = alloc_aligned_plane(rows, stride);
	movq	%rax, 0(%r13,%r14)	#, MEM[(double * *)&square_sum + ivtmp.431_298 * 1]
# is.cc:230:         for (int c = 0; c < 3; ++c) {
	addq	$8, %r14	#, ivtmp.431
	cmpq	$24, %r14	#, ivtmp.431
	jne	.L230	#,
# is.cc:55: #pragma omp parallel for schedule(static)
	movl	56(%rsp), %eax	# %sfp, _78
	vmovq	32(%rsp), %xmm6	# %sfp, data
	vmovd	60(%rsp), %xmm7	# %sfp, ny
	xorl	%ecx, %ecx	#
	movl	40(%rsp), %r12d	# %sfp, nx
	movq	%r13, 272(%rsp)	# tmp396, MEM[(struct .omp_data_s.1 *)_144].square_sum
	xorl	%edx, %edx	#
	leaq	256(%rsp), %rsi	#,
	leaq	_Z20prefix_sums_borderediiiPKfPPdS2_._omp_fn.0(%rip), %rdi	#,
	movl	%eax, 288(%rsp)	# _78, MEM[(struct .omp_data_s.1 *)_144].stride
	vpinsrd	$1, %r12d, %xmm7, %xmm1	# nx, ny, tmp305
	vpinsrq	$1, %rbx, %xmm6, %xmm0	# tmp397, data, _244
	vmovdqa	%xmm0, 256(%rsp)	# _244, MEM <vector(2) long unsigned int> [(void *)_144]
	vmovq	%xmm1, 280(%rsp)	# tmp305, MEM <vector(2) int> [(int *)_144 + 24B]
	vmovq	%xmm1, 40(%rsp)	# tmp305, %sfp
	call	GOMP_parallel@PLT	#
# is.cc:247:         sum_total[c] = sum[c][static_cast<std::size_t>(ny) * stride + nx];
	movslq	60(%rsp), %rax	# %sfp,
# is.cc:247:         sum_total[c] = sum[c][static_cast<std::size_t>(ny) * stride + nx];
	movslq	%r12d, %rdx	# nx, _8
# is.cc:254: #pragma omp parallel
	vmovd	56(%rsp), %xmm3	# %sfp, _78
	vmovq	40(%rsp), %xmm1	# %sfp, tmp305
	vmovq	%rbx, %xmm7	# tmp397, tmp397
	xorl	%ecx, %ecx	#
	leaq	256(%rsp), %rsi	#,
# is.cc:247:         sum_total[c] = sum[c][static_cast<std::size_t>(ny) * stride + nx];
	movq	%rax, %rdi	#,
# is.cc:247:         sum_total[c] = sum[c][static_cast<std::size_t>(ny) * stride + nx];
	imulq	48(%rsp), %rax	# %sfp, _7
# is.cc:252:     const int n_pixels = nx * ny;
	imull	%r12d, %edi	# nx, ny
	movl	%edi, %r12d	# ny, n_pixels
# is.cc:247:         sum_total[c] = sum[c][static_cast<std::size_t>(ny) * stride + nx];
	addq	%rdx, %rax	# _8, _9
# is.cc:247:         sum_total[c] = sum[c][static_cast<std::size_t>(ny) * stride + nx];
	movq	64(%rsp), %rdx	# sum[0], sum[0]
	vmovsd	(%rdx,%rax,8), %xmm0	# *_305, _306
# is.cc:249:             square_sum[c][static_cast<std::size_t>(ny) * stride + nx];
	movq	192(%rsp), %rdx	# square_sum[0], square_sum[0]
# is.cc:247:         sum_total[c] = sum[c][static_cast<std::size_t>(ny) * stride + nx];
	vmovsd	%xmm0, 128(%rsp)	# _306, sum_total[0]
# is.cc:249:             square_sum[c][static_cast<std::size_t>(ny) * stride + nx];
	vmovsd	(%rdx,%rax,8), %xmm0	# *_309, _310
# is.cc:247:         sum_total[c] = sum[c][static_cast<std::size_t>(ny) * stride + nx];
	movq	72(%rsp), %rdx	# sum[1], sum[1]
# is.cc:248:         square_sum_total[c] =
	vmovsd	%xmm0, 224(%rsp)	# _310, square_sum_total[0]
# is.cc:247:         sum_total[c] = sum[c][static_cast<std::size_t>(ny) * stride + nx];
	vmovsd	(%rdx,%rax,8), %xmm0	# *_318, _319
# is.cc:249:             square_sum[c][static_cast<std::size_t>(ny) * stride + nx];
	movq	200(%rsp), %rdx	# square_sum[1], square_sum[1]
# is.cc:247:         sum_total[c] = sum[c][static_cast<std::size_t>(ny) * stride + nx];
	vmovsd	%xmm0, 136(%rsp)	# _319, sum_total[1]
# is.cc:249:             square_sum[c][static_cast<std::size_t>(ny) * stride + nx];
	vmovsd	(%rdx,%rax,8), %xmm0	# *_322, _323
# is.cc:247:         sum_total[c] = sum[c][static_cast<std::size_t>(ny) * stride + nx];
	movq	80(%rsp), %rdx	# sum[2], sum[2]
# is.cc:248:         square_sum_total[c] =
	vmovsd	%xmm0, 232(%rsp)	# _323, square_sum_total[1]
# is.cc:247:         sum_total[c] = sum[c][static_cast<std::size_t>(ny) * stride + nx];
	vmovsd	(%rdx,%rax,8), %xmm0	# *_11, _12
# is.cc:249:             square_sum[c][static_cast<std::size_t>(ny) * stride + nx];
	movq	208(%rsp), %rdx	# square_sum[2], square_sum[2]
# is.cc:247:         sum_total[c] = sum[c][static_cast<std::size_t>(ny) * stride + nx];
	vmovsd	%xmm0, 144(%rsp)	# _12, sum_total[2]
# is.cc:249:             square_sum[c][static_cast<std::size_t>(ny) * stride + nx];
	vmovsd	(%rdx,%rax,8), %xmm0	# *_14, _15
# is.cc:254: #pragma omp parallel
	movq	.LC1(%rip), %rax	#, tmp427
	movq	%r15, 256(%rsp)	# .result_ptr, MEM[(struct .omp_data_s.10 *)_144].result
	vmovq	%xmm1, 304(%rsp)	# tmp305, MEM <vector(2) int> [(int *)_144 + 48B]
	xorl	%edx, %edx	#
	movq	%rax, 264(%rsp)	# tmp427, MEM[(struct .omp_data_s.10 *)_144].best_error
	leaq	128(%rsp), %rax	#, _275
# is.cc:248:         square_sum_total[c] =
	vmovsd	%xmm0, 240(%rsp)	# _15, square_sum_total[2]
# is.cc:254: #pragma omp parallel
	vmovq	%rax, %xmm1	# _275, _275
	vpinsrd	$1, %edi, %xmm3, %xmm0	# n_pixels, _78, _269
	leaq	224(%rsp), %rax	#, _274
	vpinsrq	$1, %rax, %xmm1, %xmm1	# _274, _275, tmp326
	vmovq	%xmm0, 312(%rsp)	# _269, MEM <const vector(2) int> [(int *)_144 + 56B]
	vpinsrq	$1, %r13, %xmm7, %xmm0	# tmp396, tmp397, tmp327
	leaq	_Z7segmentiiPKf._omp_fn.0(%rip), %rdi	#,
	vinserti64x2	$0x1, %xmm1, %ymm0, %ymm0	# tmp326, tmp327, _295
	vmovdqu	%ymm0, 272(%rsp)	# _295, MEM <vector(4) long unsigned int> [(void *)_144 + 16B]
	vzeroupper
	call	GOMP_parallel@PLT	#
# is.cc:184:     const int width = result.x1 - result.x0;
	movslq	12(%r15), %r8	# <retval>.x1,
# is.cc:185:     const int height = result.y1 - result.y0;
	movslq	8(%r15), %rax	# <retval>.y1,
# is.cc:184:     const int width = result.x1 - result.x0;
	movslq	4(%r15), %rdx	# <retval>.x0,
# is.cc:185:     const int height = result.y1 - result.y0;
	movslq	(%r15), %rcx	# <retval>.y0,
# is.cc:184:     const int width = result.x1 - result.x0;
	movl	%r8d, %edi	# _97, width_99
# is.cc:185:     const int height = result.y1 - result.y0;
	movl	%eax, %esi	# _100, height_102
# is.cc:184:     const int width = result.x1 - result.x0;
	subl	%edx, %edi	# _98, width_99
# is.cc:185:     const int height = result.y1 - result.y0;
	subl	%ecx, %esi	# _101, height_102
# is.cc:186:     const int n_inner = width * height;
	imull	%esi, %edi	# height_102, n_inner
# is.cc:188:     if (n_inner <= 0 || n_pixels <= 0) {
	testl	%edi, %edi	# n_inner
	jle	.L242	#,
	testl	%r12d, %r12d	# n_pixels
	jle	.L242	#,
# is.cc:84:     return plane[static_cast<std::size_t>(y1) * stride + x1]
	movq	48(%rsp), %r10	# %sfp, _88
	vxorps	%xmm1, %xmm1, %xmm1	# tmp406
# is.cc:194:     const int n_outer = n_pixels - n_inner;
	movl	%r12d, %esi	# n_pixels, n_pixels
# is.cc:207:             static_cast<float>(sum_inner / static_cast<double>(n_inner));
	vcvtsi2sdl	%edi, %xmm1, %xmm5	# n_inner, tmp406, tmp407
# is.cc:194:     const int n_outer = n_pixels - n_inner;
	subl	%edi, %esi	# n_inner, n_pixels
	vmovddup	%xmm5, %xmm6	# _195, tmp344
# is.cc:86:         - plane[static_cast<std::size_t>(y0) * stride + x1]
	imulq	%r10, %rcx	# _88, _130
# is.cc:84:     return plane[static_cast<std::size_t>(y1) * stride + x1]
	imulq	%r10, %rax	# _88, _117
# is.cc:84:     return plane[static_cast<std::size_t>(y1) * stride + x1]
	leaq	(%rax,%r8), %r9	#, _119
# is.cc:85:         - plane[static_cast<std::size_t>(y1) * stride + x0]
	addq	%rdx, %rax	# _123, _124
# is.cc:86:         - plane[static_cast<std::size_t>(y0) * stride + x1]
	addq	%rcx, %r8	# _130, _131
# is.cc:87:         + plane[static_cast<std::size_t>(y0) * stride + x0];
	addq	%rcx, %rdx	# _130, _136
# is.cc:197:         const double sum_inner = get_rect(
	movq	64(%rsp), %rcx	# MEM[(double * const *)&sum], _161
# is.cc:85:         - plane[static_cast<std::size_t>(y1) * stride + x0]
	vmovsd	(%rcx,%r9,8), %xmm0	#* _161, *_165
	testl	%esi, %esi	# n_outer
	jle	.L250	#,
	vsubsd	(%rcx,%rax,8), %xmm0, %xmm2	# *_250, *_248, _252
# is.cc:210:             const double sum_outer = sum_total[c] - sum_inner;
	vmovsd	128(%rsp), %xmm0	# MEM[(const double *)&sum_total], MEM[(const double *)&sum_total]
# is.cc:212:                 static_cast<float>(sum_outer / static_cast<double>(n_outer));
	vcvtsi2sdl	%esi, %xmm1, %xmm1	# n_outer, tmp406, tmp408
# is.cc:210:             const double sum_outer = sum_total[c] - sum_inner;
	vmovsd	136(%rsp), %xmm4	# MEM[(const double *)&sum_total + 8B], MEM[(const double *)&sum_total + 8B]
# is.cc:86:         - plane[static_cast<std::size_t>(y0) * stride + x1]
	vsubsd	(%rcx,%r8,8), %xmm2, %xmm2	# *_253, _252, _255
# is.cc:87:         + plane[static_cast<std::size_t>(y0) * stride + x0];
	vaddsd	(%rcx,%rdx,8), %xmm2, %xmm2	# *_256, _255, _258
# is.cc:197:         const double sum_inner = get_rect(
	movq	72(%rsp), %rcx	# MEM[(double * const *)&sum + 8B], _277
# is.cc:212:                 static_cast<float>(sum_outer / static_cast<double>(n_outer));
	vmovapd	%xmm1, %xmm3	# tmp408, _265
# is.cc:210:             const double sum_outer = sum_total[c] - sum_inner;
	vsubsd	%xmm2, %xmm0, %xmm0	# _258, MEM[(const double *)&sum_total], sum_outer_264
# is.cc:207:             static_cast<float>(sum_inner / static_cast<double>(n_inner));
	vdivsd	%xmm5, %xmm2, %xmm2	# _195, _258, _259
# is.cc:212:                 static_cast<float>(sum_outer / static_cast<double>(n_outer));
	vdivsd	%xmm1, %xmm0, %xmm1	# _265, sum_outer_264, _266
# is.cc:85:         - plane[static_cast<std::size_t>(y1) * stride + x0]
	vmovsd	(%rcx,%r9,8), %xmm0	# *_278, *_278
	vsubsd	(%rcx,%rax,8), %xmm0, %xmm0	# *_280, *_278, _282
# is.cc:86:         - plane[static_cast<std::size_t>(y0) * stride + x1]
	vsubsd	(%rcx,%r8,8), %xmm0, %xmm0	# *_283, _282, _285
# is.cc:87:         + plane[static_cast<std::size_t>(y0) * stride + x0];
	vaddsd	(%rcx,%rdx,8), %xmm0, %xmm0	# *_286, _285, _288
# is.cc:197:         const double sum_inner = get_rect(
	movq	80(%rsp), %rcx	# MEM[(double * const *)&sum + 16B], _114
# is.cc:210:             const double sum_outer = sum_total[c] - sum_inner;
	vsubsd	%xmm0, %xmm4, %xmm4	# _288, MEM[(const double *)&sum_total + 8B], sum_outer_294
# is.cc:212:                 static_cast<float>(sum_outer / static_cast<double>(n_outer));
	vdivsd	%xmm3, %xmm4, %xmm7	# _265, sum_outer_294, _296
# is.cc:85:         - plane[static_cast<std::size_t>(y1) * stride + x0]
	vmovsd	(%rcx,%r9,8), %xmm4	# *_121, *_121
	vsubsd	(%rcx,%rax,8), %xmm4, %xmm4	# *_126, *_121, _128
# is.cc:86:         - plane[static_cast<std::size_t>(y0) * stride + x1]
	vsubsd	(%rcx,%r8,8), %xmm4, %xmm4	# *_133, _128, _135
# is.cc:87:         + plane[static_cast<std::size_t>(y0) * stride + x0];
	vaddsd	(%rcx,%rdx,8), %xmm4, %xmm4	# *_138, _135, _140
# is.cc:207:             static_cast<float>(sum_inner / static_cast<double>(n_inner));
	vunpcklpd	%xmm4, %xmm0, %xmm0	# _140, _288, _113
	vdivpd	%xmm6, %xmm0, %xmm0	# tmp344, _113, vect__289.395_147
# is.cc:207:             static_cast<float>(sum_inner / static_cast<double>(n_inner));
	vcvtpd2psx	%xmm0, %xmm0	# vect__289.395_147, vect__290.396_150
# is.cc:206:         result.inner[c] =
	vmovlps	%xmm0, 32(%r15)	# vect__290.396_150, MEM <vector(2) float> [(float *)&<retval> + 32B]
# is.cc:210:             const double sum_outer = sum_total[c] - sum_inner;
	vmovsd	144(%rsp), %xmm0	# MEM[(const double *)&sum_total + 16B], MEM[(const double *)&sum_total + 16B]
	vsubsd	%xmm4, %xmm0, %xmm0	# _140, MEM[(const double *)&sum_total + 16B], sum_outer_146
# is.cc:212:                 static_cast<float>(sum_outer / static_cast<double>(n_outer));
	vdivsd	%xmm3, %xmm0, %xmm0	# _265, sum_outer_146, _148
# is.cc:212:                 static_cast<float>(sum_outer / static_cast<double>(n_outer));
	vunpcklpd	%xmm2, %xmm0, %xmm2	# _259, _148, tmp385
	vunpcklpd	%xmm7, %xmm1, %xmm0	# _296, _266, tmp386
	vinsertf64x2	$0x1, %xmm2, %ymm0, %ymm0	# tmp385, tmp386, _300
	vcvtpd2psy	%ymm0, %xmm0	# _300, vect__267.392_111
	vmovups	%xmm0, 16(%r15)	# vect__267.392_111, MEM <vector(4) float> [(float *)&<retval> + 16B]
	vzeroupper
.L236:
	leaq	88(%rsp), %r12	#, _94
.L233:
# is.cc:591:         std::free(sum[c]);
	movq	(%rbx), %rdi	# MEM[(double * *)_164], MEM[(double * *)_164]
# is.cc:590:     for (int c = 0; c < 3; ++c) {
	addq	$8, %rbx	#, ivtmp.420
	addq	$8, %r13	#, ivtmp.421
# is.cc:591:         std::free(sum[c]);
	call	free@PLT	#
# is.cc:592:         std::free(square_sum[c]);
	movq	-8(%r13), %rdi	# MEM[(double * *)_291], MEM[(double * *)_291]
	call	free@PLT	#
# is.cc:590:     for (int c = 0; c < 3; ++c) {
	cmpq	%rbx, %r12	# ivtmp.420, _94
	jne	.L233	#,
# is.cc:596: }
	leaq	-40(%rbp), %rsp	#,
	movq	%r15, %rax	# .result_ptr,
	popq	%rbx	#
	popq	%r12	#
	popq	%r13	#
	popq	%r14	#
	popq	%r15	#
	popq	%rbp	#
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret	
	.p2align 4
	.p2align 3
.L250:
	.cfi_restore_state
# is.cc:85:         - plane[static_cast<std::size_t>(y1) * stride + x0]
	vsubsd	(%rcx,%rax,8), %xmm0, %xmm0	# *_107, *_165, _92
# is.cc:86:         - plane[static_cast<std::size_t>(y0) * stride + x1]
	vsubsd	(%rcx,%r8,8), %xmm0, %xmm0	# *_68, _92, _53
# is.cc:87:         + plane[static_cast<std::size_t>(y0) * stride + x0];
	vaddsd	(%rcx,%rdx,8), %xmm0, %xmm0	# *_26, _53, _23
# is.cc:197:         const double sum_inner = get_rect(
	movq	72(%rsp), %rcx	# MEM[(double * const *)&sum + 8B], _223
# is.cc:207:             static_cast<float>(sum_inner / static_cast<double>(n_inner));
	vdivsd	%xmm5, %xmm0, %xmm0	# _195, _23, _22
# is.cc:207:             static_cast<float>(sum_inner / static_cast<double>(n_inner));
	vcvtsd2ss	%xmm0, %xmm0, %xmm0	# _22, tmp351
	vmovss	%xmm0, 28(%r15)	# tmp351, <retval>.inner[0]
# is.cc:85:         - plane[static_cast<std::size_t>(y1) * stride + x0]
	vmovsd	(%rcx,%r9,8), %xmm0	# *_224, *_224
	vsubsd	(%rcx,%rax,8), %xmm0, %xmm0	# *_226, *_224, _228
# is.cc:86:         - plane[static_cast<std::size_t>(y0) * stride + x1]
	vsubsd	(%rcx,%r8,8), %xmm0, %xmm0	# *_229, _228, _231
# is.cc:87:         + plane[static_cast<std::size_t>(y0) * stride + x0];
	vaddsd	(%rcx,%rdx,8), %xmm0, %xmm0	# *_232, _231, _234
# is.cc:197:         const double sum_inner = get_rect(
	movq	80(%rsp), %rcx	# MEM[(double * const *)&sum + 16B], _205
	movq	$0, 16(%r15)	#, MEM <vector(2) float> [(float *)&<retval> + 16B]
# is.cc:85:         - plane[static_cast<std::size_t>(y1) * stride + x0]
	vmovsd	(%rcx,%r9,8), %xmm1	# *_204, *_204
	vsubsd	(%rcx,%rax,8), %xmm1, %xmm1	# *_202, *_204, _200
# is.cc:86:         - plane[static_cast<std::size_t>(y0) * stride + x1]
	vsubsd	(%rcx,%r8,8), %xmm1, %xmm1	# *_199, _200, _197
# is.cc:87:         + plane[static_cast<std::size_t>(y0) * stride + x0];
	vaddsd	(%rcx,%rdx,8), %xmm1, %xmm1	# *_196, _197, _193
	movl	$0x00000000, 24(%r15)	#, <retval>.outer[2]
# is.cc:207:             static_cast<float>(sum_inner / static_cast<double>(n_inner));
	vunpcklpd	%xmm1, %xmm0, %xmm0	# _193, _234, _151
	vdivpd	%xmm6, %xmm0, %xmm0	# tmp344, _151, vect__235.401_153
# is.cc:207:             static_cast<float>(sum_inner / static_cast<double>(n_inner));
	vcvtpd2psx	%xmm0, %xmm0	# vect__235.401_153, vect__236.402_157
# is.cc:206:         result.inner[c] =
	vmovlps	%xmm0, 32(%r15)	# vect__236.402_157, MEM <vector(2) float> [(float *)&<retval> + 32B]
	jmp	.L236	#
	.p2align 4
	.p2align 3
.L242:
# is.cc:189:         std::memset(result.inner, 0, sizeof(result.inner));
	movq	$0, 28(%r15)	#, MEM <char[1:12]> [(void *)&<retval> + 28B]
	movl	$0, 36(%r15)	#, MEM <char[1:12]> [(void *)&<retval> + 28B]
# is.cc:190:         std::memset(result.outer, 0, sizeof(result.outer));
	movq	$0, 16(%r15)	#, MEM <char[1:12]> [(void *)&<retval> + 16B]
	movl	$0, 24(%r15)	#, MEM <char[1:12]> [(void *)&<retval> + 16B]
# is.cc:191:         return;
	jmp	.L236	#
	.section	.gcc_except_table,"a",@progbits
	.align 4
.LLSDA7576:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATT7576-.LLSDATTD7576
.LLSDATTD7576:
	.byte	0x1
	.uleb128 .LLSDACSE7576-.LLSDACSB7576
.LLSDACSB7576:
.LLSDACSE7576:
	.byte	0x1
	.byte	0
	.align 4
	.long	0

.LLSDATT7576:
	.text
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC7576
	.type	_Z7segmentiiPKf.cold, @function
_Z7segmentiiPKf.cold:
.LFSB7576:
.L247:
	.cfi_def_cfa 6, 16
	.cfi_offset 3, -56
	.cfi_offset 6, -16
	.cfi_offset 12, -48
	.cfi_offset 13, -40
	.cfi_offset 14, -32
	.cfi_offset 15, -24
.LEHB0:
	call	_ZL19alloc_aligned_planeii.part.0	#
.L246:
	call	_ZL19alloc_aligned_planeii.part.0	#
.LEHE0:
.L240:
# is.cc:234:     } catch (...) {
	movq	%rax, %rdi	# tmp404,
	vzeroupper
	xorl	%r12d, %r12d	# ivtmp.413
	call	__cxa_begin_catch@PLT	#
.L238:
# is.cc:236:             std::free(sum[c]);
	movq	(%rbx,%r12), %rdi	# MEM[(double * *)&sum + ivtmp.413_326 * 1], MEM[(double * *)&sum + ivtmp.413_326 * 1]
	call	free@PLT	#
# is.cc:237:             std::free(square_sum[c]);
	movq	0(%r13,%r12), %rdi	# MEM[(double * *)&square_sum + ivtmp.413_326 * 1], MEM[(double * *)&square_sum + ivtmp.413_326 * 1]
# is.cc:235:         for (int c = 0; c < 3; ++c) {
	addq	$8, %r12	#, ivtmp.413
# is.cc:237:             std::free(square_sum[c]);
	call	free@PLT	#
# is.cc:235:         for (int c = 0; c < 3; ++c) {
	cmpq	$24, %r12	#, ivtmp.413
	jne	.L238	#,
.LEHB1:
# is.cc:239:         throw;
	call	__cxa_rethrow@PLT	#
.LEHE1:
.L241:
# is.cc:240:     }
	movq	%rax, %rbx	#, tmp405
	vzeroupper
	call	__cxa_end_catch@PLT	#
	movq	%rbx, %rdi	# tmp405,
.LEHB2:
	call	_Unwind_Resume@PLT	#
.LEHE2:
	.cfi_endproc
.LFE7576:
	.section	.gcc_except_table
	.align 4
.LLSDAC7576:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATTC7576-.LLSDATTDC7576
.LLSDATTDC7576:
	.byte	0x1
	.uleb128 .LLSDACSEC7576-.LLSDACSBC7576
.LLSDACSBC7576:
	.uleb128 .LEHB0-.LCOLDB8
	.uleb128 .LEHE0-.LEHB0
	.uleb128 .L240-.LCOLDB8
	.uleb128 0x1
	.uleb128 .LEHB1-.LCOLDB8
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L241-.LCOLDB8
	.uleb128 0
	.uleb128 .LEHB2-.LCOLDB8
	.uleb128 .LEHE2-.LEHB2
	.uleb128 0
	.uleb128 0
.LLSDACSEC7576:
	.byte	0x1
	.byte	0
	.align 4
	.long	0

.LLSDATTC7576:
	.section	.text.unlikely
	.text
	.size	_Z7segmentiiPKf, .-_Z7segmentiiPKf
	.section	.text.unlikely
	.size	_Z7segmentiiPKf.cold, .-_Z7segmentiiPKf.cold
.LCOLDE8:
	.text
.LHOTE8:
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
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC3:
	.long	0
	.long	1072693248
	.set	.LC5,.LC2
	.hidden	DW.ref.__gxx_personality_v0
	.weak	DW.ref.__gxx_personality_v0
	.section	.data.rel.local.DW.ref.__gxx_personality_v0,"awG",@progbits,DW.ref.__gxx_personality_v0,comdat
	.align 8
	.type	DW.ref.__gxx_personality_v0, @object
	.size	DW.ref.__gxx_personality_v0, 8
DW.ref.__gxx_personality_v0:
	.quad	__gxx_personality_v0
	.globl	__gxx_personality_v0
	.ident	"GCC: (GNU) 15.2.0"
	.section	.note.GNU-stack,"",@progbits
