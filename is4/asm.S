# GNU C++20 (GCC) version 15.2.0 (x86_64-unknown-linux-gnu)
#	compiled by GNU C version 15.2.0, GMP version 6.3.0, MPFR version 4.2.2, MPC version 1.3.1, isl version isl-0.20-GMP

# GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
# options passed: -march=znver4 -mmmx -mpopcnt -msse -msse2 -msse3 -mssse3 -msse4.1 -msse4.2 -mavx -mavx2 -msse4a -mno-fma4 -mno-xop -mfma -mavx512f -mbmi -mbmi2 -maes -mpclmul -mavx512vl -mavx512bw -mavx512dq -mavx512cd -mavx512vbmi -mavx512ifma -mavx512vpopcntdq -mavx512vbmi2 -mgfni -mvpclmulqdq -mavx512vnni -mavx512bitalg -mavx512bf16 -mno-avx512vp2intersect -mno-3dnow -madx -mabm -mno-cldemote -mclflushopt -mclwb -mclzero -mcx16 -mno-enqcmd -mf16c -mfsgsbase -mfxsr -mno-hle -msahf -mno-lwp -mlzcnt -mmovbe -mno-movdir64b -mno-movdiri -mmwaitx -mno-pconfig -mpku -mprfchw -mno-ptwrite -mrdpid -mrdrnd -mrdseed -mno-rtm -mno-serialize -mno-sgx -msha -mshstk -mno-tbm -mno-tsxldtrk -mvaes -mno-waitpkg -mwbnoinvd -mxsave -mxsavec -mxsaveopt -mxsaves -mno-amx-tile -mno-amx-int8 -mno-amx-bf16 -mno-uintr -mno-hreset -mno-kl -mno-widekl -mno-avxvnni -mno-avx512fp16 -mno-avxifma -mno-avxvnniint8 -mno-avxneconvert -mno-cmpccxadd -mno-amx-fp16 -mno-prefetchi -mno-raoint -mno-amx-complex -mno-avxvnniint16 -mno-sm3 -mno-sha512 -mno-sm4 -mno-apxf -mno-usermsr -mno-avx10.2 -mno-amx-avx512 -mno-amx-tf32 -mno-amx-transpose -mno-amx-fp8 -mno-movrs -mno-amx-movrs --param=l1-cache-size=32 --param=l1-cache-line-size=64 --param=l2-cache-size=1024 -mtune=znver4 -mno-omit-leaf-frame-pointer -O3 -std=c++20 -fno-omit-frame-pointer -fopenmp -frandom-seed=mp0x07pblx
	.text
	.p2align 4
	.type	_Z11prefix_sumsiiiPKfPd._omp_fn.0, @function
_Z11prefix_sumsiiiPKfPd._omp_fn.0:
.LFB8771:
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
	movq	%rdi, %r13	# .omp_data_i, .omp_data_i
	subq	$24, %rsp	#,
	call	omp_get_num_threads@PLT	#
	movl	%eax, %ebx	# _19, _19
	call	omp_get_thread_num@PLT	#
	xorl	%edx, %edx	# tmp148
	movl	%eax, %ecx	#, _20
	movl	$3, %eax	#, q.5_21
	idivl	%ebx	# _19
# is.cc:38: #pragma omp parallel for schedule(static)
	cmpl	%edx, %ecx	# tmp148, _20
	leal	1(%rax), %r12d	#, tmp180
	cmovge	%eax, %r12d	# tmp180,, q.5_21, q.5_1
	movl	$0, %eax	#, tmp182
	cmovl	%eax, %edx	# tmp148,, tmp182, tt.6_2
	imull	%r12d, %ecx	# q.5_1, _24
	leal	(%rcx,%rdx), %eax	#, _25
	addl	%eax, %r12d	# _25, _26
	cmpl	%r12d, %eax	# _26, _25
	jge	.L14	#,
	movl	16(%r13), %r11d	# *.omp_data_i_13(D).ny, ny
	testl	%r11d, %r11d	# ny
	jle	.L14	#,
	movslq	20(%r13), %rdx	# *.omp_data_i_13(D).nx,
	testl	%edx, %edx	# nx
	jle	.L14	#,
	movl	24(%r13), %ebx	# *.omp_data_i_13(D).stride, ivtmp.83
	leaq	(%rdx,%rdx,2), %r10	#, _151
	movq	0(%r13), %rdx	# *.omp_data_i_13(D).data, *.omp_data_i_13(D).data
	movq	8(%r13), %rcx	# *.omp_data_i_13(D).sum, sum
	vmovd	24(%r13), %xmm5	# *.omp_data_i_13(D).stride, _63
	movl	%r12d, -60(%rbp)	# _26, %sfp
	vxorps	%xmm3, %xmm3, %xmm3	# tmp188
	imull	%eax, %ebx	# _25, ivtmp.83
	cltq
	leaq	8(%rcx), %r12	#, _11
	leaq	(%r10,%rax), %rsi	#, _152
	movq	%rax, %rcx	# ivtmp.85, ivtmp.85
	leaq	(%rdx,%rsi,4), %rdx	#, ivtmp.84
	movl	24(%r13), %esi	# *.omp_data_i_13(D).stride, _63
	salq	$2, %r10	#, tmp166
	leal	(%rsi,%rsi,2), %r14d	#, _108
	movslq	%r14d, %r15	# _108, _107
	.p2align 4
	.p2align 3
.L6:
	movslq	%ebx, %r14	# ivtmp.83, ivtmp.74
# is.cc:40:         for (int y = 0; y < ny; y++) {
	movq	%rcx, -56(%rbp)	# ivtmp.85, %sfp
# is.cc:38: #pragma omp parallel for schedule(static)
	movq	%rdx, %rdi	# ivtmp.84, ivtmp.75
# is.cc:40:         for (int y = 0; y < ny; y++) {
	movq	%rdx, %rcx	# ivtmp.84, ivtmp.84
	leaq	(%r14,%r15), %rax	#, ivtmp.74
	movq	%r14, %rsi	# ivtmp.74, ivtmp.74
	xorl	%r13d, %r13d	# y
	movq	%rax, %r14	# ivtmp.74, ivtmp.73
	movq	%rax, %rdx	# ivtmp.74, ivtmp.74
	.p2align 4
	.p2align 3
.L7:
	movq	%rdi, %rax	# ivtmp.75, ivtmp.56
# is.cc:42:             double row_c = 0.0;
	vxorpd	%xmm0, %xmm0, %xmm0	# row_c
# is.cc:53:                 sum[index(c, x + 1, y + 1, stride)] = above + row_sum;
	movq	%r14, %r9	# ivtmp.73, _124
# is.cc:40:         for (int y = 0; y < ny; y++) {
	incl	%r13d	# y
	subq	%r10, %rax	# tmp166, ivtmp.56
	leaq	(%r12,%rsi,8), %r8	#, ivtmp.57
# is.cc:41:             double row_sum = 0.0;
	vmovapd	%xmm0, %xmm2	#, t
# is.cc:53:                 sum[index(c, x + 1, y + 1, stride)] = above + row_sum;
	subq	%rsi, %r9	# ivtmp.74, _124
	.p2align 6
	.p2align 4
	.p2align 3
.L5:
# is.cc:45:                 const double v = data[input_index(c, x, y, nx)];
	vcvtss2sd	(%rax), %xmm3, %xmm1	# MEM[(const float *)_129], tmp188, tmp189
# is.cc:44:             for (int x = 0; x < nx; x++) {
	addq	$12, %rax	#, ivtmp.56
# is.cc:47:                 double y_val = v - row_c;
	vsubsd	%xmm0, %xmm1, %xmm0	# row_c, v_33, y_val
	vmovapd	%xmm2, %xmm1	# t, row_sum
# is.cc:48:                 double t = row_sum + y_val;
	vaddsd	%xmm0, %xmm2, %xmm2	# y_val, t, t
# is.cc:49:                 row_c = (t - row_sum) - y_val;
	vsubsd	%xmm1, %xmm2, %xmm1	# row_sum, t, _36
# is.cc:49:                 row_c = (t - row_sum) - y_val;
	vsubsd	%xmm0, %xmm1, %xmm0	# y_val, _36, row_c
# is.cc:53:                 sum[index(c, x + 1, y + 1, stride)] = above + row_sum;
	vaddsd	(%r8), %xmm2, %xmm1	# MEM[(double *)_128], t, _44
# is.cc:53:                 sum[index(c, x + 1, y + 1, stride)] = above + row_sum;
	vmovsd	%xmm1, (%r8,%r9,8)	# _44, MEM[(double *)_128 + _124 * 8]
# is.cc:44:             for (int x = 0; x < nx; x++) {
	addq	$8, %r8	#, ivtmp.57
	cmpq	%rax, %rdi	# ivtmp.56, ivtmp.75
	jne	.L5	#,
# is.cc:40:         for (int y = 0; y < ny; y++) {
	addq	%r15, %r14	# _107, ivtmp.73
	movq	%rdx, %rsi	# ivtmp.74, ivtmp.74
	addq	%r10, %rdi	# tmp166, ivtmp.75
	cmpl	%r13d, %r11d	# y, ny
	je	.L13	#,
	addq	%r15, %rdx	# _107, ivtmp.74
	jmp	.L7	#
	.p2align 4
	.p2align 3
.L13:
	leaq	4(%rcx), %rdx	#, ivtmp.84
	movq	-56(%rbp), %rcx	# %sfp, ivtmp.85
	vmovd	%xmm5, %eax	# _63, _63
	addl	%eax, %ebx	# _63, ivtmp.83
	incq	%rcx	# ivtmp.85
	cmpl	%ecx, -60(%rbp)	# ivtmp.85, %sfp
	jg	.L6	#,
.L14:
# is.cc:38: #pragma omp parallel for schedule(static)
	addq	$24, %rsp	#,
	popq	%rbx	#
	popq	%r12	#
	popq	%r13	#
	popq	%r14	#
	popq	%r15	#
	popq	%rbp	#
	.cfi_def_cfa 7, 8
	ret	
	.cfi_endproc
.LFE8771:
	.size	_Z11prefix_sumsiiiPKfPd._omp_fn.0, .-_Z11prefix_sumsiiiPKfPd._omp_fn.0
	.p2align 4
	.type	_Z7segmentiiPKf._omp_fn.0, @function
_Z7segmentiiPKf._omp_fn.0:
.LFB8772:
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
	movq	%rdi, %r12	# .omp_data_i, .omp_data_i
	andq	$-64, %rsp	#,
	addq	$-128, %rsp	#,
# is.cc:165: #pragma omp parallel
	movl	32(%rdi), %ecx	# *.omp_data_i_38(D).ny, ny
	movl	%ecx, 120(%rsp)	# ny, %sfp
	call	omp_get_num_threads@PLT	#
	movl	%eax, %ebx	# _43, _43
	call	omp_get_thread_num@PLT	#
	movl	120(%rsp), %ecx	# %sfp, ny
	movl	%eax, %esi	#, _44
	movl	%ecx, %eax	# ny, tmp298
	cltd
	idivl	%ebx	# _43
	cmpl	%edx, %esi	# tmp299, _44
	leal	1(%rax), %edi	#, tmp484
	cmovge	%eax, %edi	# tmp484,, tmp298, q.19_26
	movl	$0, %eax	#, tmp486
	cmovl	%eax, %edx	# tmp299,, tmp486, tt.20_27
	movl	%esi, %eax	# _44, _44
	imull	%edi, %eax	# q.19_26, _44
	addl	%edx, %eax	# tt.20_27, _49
	addl	%eax, %edi	# _49, _50
	cmpl	%edi, %eax	# _50, _49
	jge	.L19	#,
	movl	36(%r12), %esi	# *.omp_data_i_38(D).nx, nx
	incl	%eax	# hy
# is.cc:81:         (n_outer == 0) ? 0.0 : (-1.0 / (double)n_inner - 1.0 / (double)n_outer);
	vmovq	8(%r12), %xmm31	# *.omp_data_i_38(D).sum, sum
	vmovq	16(%r12), %xmm29	# *.omp_data_i_38(D).sum_total, _70
	movl	%eax, 92(%rsp)	# hy, %sfp
	movl	40(%r12), %eax	# *.omp_data_i_38(D).stride, _208
# is.cc:167:         double best_err = std::numeric_limits<double>::infinity();
	vmovsd	.LC1(%rip), %xmm20	#, best_err
# is.cc:169:         int best_y0 = -1;
	movl	$-1, %r13d	#, best_y0
# is.cc:81:         (n_outer == 0) ? 0.0 : (-1.0 / (double)n_inner - 1.0 / (double)n_outer);
	vmovsd	.LC3(%rip), %xmm25	#, tmp502
# is.cc:81:         (n_outer == 0) ? 0.0 : (-1.0 / (double)n_inner - 1.0 / (double)n_outer);
	vmovsd	.LC4(%rip), %xmm24	#, tmp503
# is.cc:171:         int best_y1 = -1;
	movl	$-1, 80(%rsp)	#, %sfp
	vxorps	%xmm22, %xmm22, %xmm22	# tmp513
# is.cc:85:         coeff2[c] = n_outer != 0 ? 2 * sum_total[c] / (double)n_outer : 0.0;
	vxorpd	%xmm26, %xmm26, %xmm26	# iftmp.21_136
# is.cc:81:         (n_outer == 0) ? 0.0 : (-1.0 / (double)n_inner - 1.0 / (double)n_outer);
	vmovq	%r12, %xmm30	# .omp_data_i, .omp_data_i
# is.cc:165: #pragma omp parallel
	movl	%esi, 112(%rsp)	# nx, %sfp
# is.cc:177:                 const int n_total = nx * ny;
	imull	%ecx, %esi	# ny, _518
	movl	%eax, 56(%rsp)	# _208, %sfp
	leal	(%rax,%rax,2), %eax	#, _565
# is.cc:81:         (n_outer == 0) ? 0.0 : (-1.0 / (double)n_inner - 1.0 / (double)n_outer);
	movl	%eax, 48(%rsp)	# _565, %sfp
# is.cc:170:         int best_x1 = -1;
	movl	$-1, %eax	#, best_x1
# is.cc:177:                 const int n_total = nx * ny;
	movl	%esi, 84(%rsp)	# _518, %sfp
# is.cc:170:         int best_x1 = -1;
	vmovd	%eax, %xmm21	# best_x1, best_x1
	leal	1(%rdi), %esi	#, _529
# is.cc:168:         int best_x0 = -1;
	vmovd	%eax, %xmm3	# best_x0, best_x0
.L21:
# is.cc:175:             for (int y0 = 0; y0 + hy <= ny; ++y0) {
	cmpl	%ecx, 92(%rsp)	# ny, %sfp
	jg	.L40	#,
	movl	56(%rsp), %r14d	# %sfp, _208
	leal	1(%rcx), %edi	#, _687
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/bmi2intrin.h:48:   return __builtin_ia32_pdep_si (__X, __Y);
	vmovd	48(%rsp), %xmm27	# %sfp, _565
# is.cc:175:             for (int y0 = 0; y0 + hy <= ny; ++y0) {
	movl	92(%rsp), %edx	# %sfp, _52
	movl	%edi, 52(%rsp)	# _687, %sfp
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/bmi2intrin.h:48:   return __builtin_ia32_pdep_si (__X, __Y);
	movl	$0, 88(%rsp)	#, %sfp
	movl	%esi, 44(%rsp)	# _529, %sfp
	vmovq	%xmm31, %r15	# sum, sum
	vmovd	%ecx, %xmm28	# ny, ny
	movl	%r13d, %r8d	# best_y0, best_y0
	xorl	%r9d, %r9d	# ivtmp.150
	movl	%r14d, 76(%rsp)	# ivtmp.151, %sfp
	leal	(%r14,%r14), %r10d	#, ivtmp.152
.L20:
# is.cc:183:                 for (int hx = 1; hx <= nx; hx++) {
	movl	112(%rsp), %eax	# %sfp,
	testl	%eax, %eax	#
	jle	.L67	#,
# is.cc:29:     return y * stride * 3 + c * stride + x;
	movl	56(%rsp), %eax	# %sfp, _208
	movslq	76(%rsp), %r12	# %sfp, _645
	movslq	%r9d, %r11	# ivtmp.150, _626
	movl	84(%rsp), %esi	# %sfp, ivtmp.139
# is.cc:180:                     _mm512_set1_pd(std::numeric_limits<double>::infinity());
	vbroadcastsd	.LC1(%rip), %zmm7	#, min_err_v
	leaq	(%r15,%r11,8), %r14	#, _628
	subl	92(%rsp), %esi	# %sfp, ivtmp.139
	movl	%edx, 72(%rsp)	# _52, %sfp
	movl	%r10d, 64(%rsp)	# ivtmp.152, %sfp
	movl	%r9d, 60(%rsp)	# ivtmp.150, %sfp
	vmovq	%r14, %xmm10	# _628, _628
# is.cc:181:                 __m512i min_bounds_v = _mm512_set1_epi32(-1);
	vpxor	%xmm8, %xmm8, %xmm8	# min_bounds_v
# is.cc:180:                     _mm512_set1_pd(std::numeric_limits<double>::infinity());
	movl	%r8d, 68(%rsp)	# best_y0, %sfp
# is.cc:181:                 __m512i min_bounds_v = _mm512_set1_epi32(-1);
	vpternlogd	$0xFF, %zmm8, %zmm8, %zmm8	# min_bounds_v
# is.cc:180:                     _mm512_set1_pd(std::numeric_limits<double>::infinity());
	movl	$1, %r8d	#, ivtmp.140
	vmovq	%r15, %xmm19	# sum, sum
# is.cc:29:     return y * stride * 3 + c * stride + x;
	movl	%eax, %ecx	# _208, _481
	leaq	(%r15,%r12,8), %r14	#, _643
	imull	%edx, %ecx	# _52, _481
# is.cc:180:                     _mm512_set1_pd(std::numeric_limits<double>::infinity());
	vmovq	%r14, %xmm11	# _643, _643
# is.cc:29:     return y * stride * 3 + c * stride + x;
	leal	(%rcx,%rcx,2), %ebx	#, _470
	movl	112(%rsp), %ecx	# %sfp, nx
# is.cc:29:     return y * stride * 3 + c * stride + x;
	leal	(%rax,%rbx), %edi	#, _30
	movslq	%ebx, %rbx	# _470, _621
	movslq	%edi, %r11	# _30, _640
	addl	%eax, %edi	# _208, _5
	movslq	%edi, %rdi	# _5, _665
	leaq	(%r15,%r11,8), %r11	#, _642
	leaq	(%r15,%rdi,8), %r14	#, _667
	movslq	%r10d, %rdi	# ivtmp.152, _669
# is.cc:180:                     _mm512_set1_pd(std::numeric_limits<double>::infinity());
	vmovq	%r11, %xmm14	# _642, _642
	leaq	(%r15,%rdi,8), %r13	#, _671
	vmovq	%r14, %xmm9	# _667, _667
	decl	%ecx	# ivtmp.141
	vmovq	%xmm10, %r14	# _628, _628
	vmovq	%r13, %xmm10	# _671, _671
	leaq	(%r15,%rbx,8), %r13	#, _623
	.p2align 4
	.p2align 3
.L43:
# is.cc:81:         (n_outer == 0) ? 0.0 : (-1.0 / (double)n_inner - 1.0 / (double)n_outer);
	testl	%esi, %esi	# ivtmp.139
	je	.L49	#,
# is.cc:74:     int n_inner = hx * hy;
	movl	84(%rsp), %eax	# %sfp, _571
# is.cc:81:         (n_outer == 0) ? 0.0 : (-1.0 / (double)n_inner - 1.0 / (double)n_outer);
	vcvtsi2sdl	%esi, %xmm22, %xmm1	# ivtmp.139, tmp513, tmp514
# is.cc:74:     int n_inner = hx * hy;
	subl	%esi, %eax	# ivtmp.139, _571
# is.cc:81:         (n_outer == 0) ? 0.0 : (-1.0 / (double)n_inner - 1.0 / (double)n_outer);
	vcvtsi2sdl	%eax, %xmm22, %xmm0	# _571, tmp513, tmp515
# is.cc:85:         coeff2[c] = n_outer != 0 ? 2 * sum_total[c] / (double)n_outer : 0.0;
	vmovq	%xmm29, %rax	# _70, _70
	vmovsd	8(%rax), %xmm4	# MEM[(double *)_70 + 8B], _504
	vmovsd	16(%rax), %xmm2	# MEM[(double *)_70 + 16B], _516
# is.cc:81:         (n_outer == 0) ? 0.0 : (-1.0 / (double)n_inner - 1.0 / (double)n_outer);
	vdivsd	%xmm0, %xmm25, %xmm6	# _88, tmp502, _89
# is.cc:85:         coeff2[c] = n_outer != 0 ? 2 * sum_total[c] / (double)n_outer : 0.0;
	vaddsd	%xmm4, %xmm4, %xmm17	# _504, _504, _505
# is.cc:90:             coeff3 -= sum_total[c] * sum_total[c] / (double)n_outer;
	vmulsd	%xmm4, %xmm4, %xmm4	# _504, _504, _471
# is.cc:85:         coeff2[c] = n_outer != 0 ? 2 * sum_total[c] / (double)n_outer : 0.0;
	vaddsd	%xmm2, %xmm2, %xmm16	# _516, _516, _517
# is.cc:90:             coeff3 -= sum_total[c] * sum_total[c] / (double)n_outer;
	vmulsd	%xmm2, %xmm2, %xmm2	# _516, _516, _482
# is.cc:81:         (n_outer == 0) ? 0.0 : (-1.0 / (double)n_inner - 1.0 / (double)n_outer);
	vdivsd	%xmm1, %xmm24, %xmm0	# _90, tmp503, _91
# is.cc:85:         coeff2[c] = n_outer != 0 ? 2 * sum_total[c] / (double)n_outer : 0.0;
	vdivsd	%xmm1, %xmm17, %xmm17	# _90, _505, iftmp.21_135
	vdivsd	%xmm1, %xmm16, %xmm16	# _90, _517, iftmp.21_136
# is.cc:80:     const double coeff1 =
	vsubsd	%xmm0, %xmm6, %xmm6	# _91, _89, coeff1
# is.cc:85:         coeff2[c] = n_outer != 0 ? 2 * sum_total[c] / (double)n_outer : 0.0;
	vmovsd	(%rax), %xmm0	# MEM[(double *)_70], _492
# is.cc:85:         coeff2[c] = n_outer != 0 ? 2 * sum_total[c] / (double)n_outer : 0.0;
	vaddsd	%xmm0, %xmm0, %xmm18	# _492, _492, _493
# is.cc:90:             coeff3 -= sum_total[c] * sum_total[c] / (double)n_outer;
	vmulsd	%xmm0, %xmm0, %xmm0	# _492, _492, _460
# is.cc:90:             coeff3 -= sum_total[c] * sum_total[c] / (double)n_outer;
	vdivsd	%xmm1, %xmm0, %xmm0	# _90, _460, _462
# is.cc:85:         coeff2[c] = n_outer != 0 ? 2 * sum_total[c] / (double)n_outer : 0.0;
	vdivsd	%xmm1, %xmm18, %xmm18	# _90, _493, iftmp.21_133
# is.cc:90:             coeff3 -= sum_total[c] * sum_total[c] / (double)n_outer;
	vsubsd	%xmm0, %xmm26, %xmm15	# _462, iftmp.21_136, coeff3
# is.cc:90:             coeff3 -= sum_total[c] * sum_total[c] / (double)n_outer;
	vdivsd	%xmm1, %xmm4, %xmm0	# _90, _471, _473
# is.cc:90:             coeff3 -= sum_total[c] * sum_total[c] / (double)n_outer;
	vsubsd	%xmm0, %xmm15, %xmm15	# _473, coeff3, coeff3
# is.cc:90:             coeff3 -= sum_total[c] * sum_total[c] / (double)n_outer;
	vdivsd	%xmm1, %xmm2, %xmm0	# _90, _482, _484
# is.cc:90:             coeff3 -= sum_total[c] * sum_total[c] / (double)n_outer;
	vsubsd	%xmm0, %xmm15, %xmm15	# _484, coeff3, coeff3
.L41:
	leal	1(%rcx), %ebx	#, _456
	movl	%ecx, 104(%rsp)	# ivtmp.141, %sfp
	movq	%r8, 96(%rsp)	# ivtmp.140, %sfp
	movl	%esi, 108(%rsp)	# ivtmp.139, %sfp
	movl	%ebx, 116(%rsp)	# _456, %sfp
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4028:     { __A, __A, __A, __A, __A, __A, __A, __A };
	vbroadcastsd	%xmm6, %zmm6	# coeff1, _115
	vbroadcastsd	%xmm18, %zmm18	# iftmp.21_133, _117
	vbroadcastsd	%xmm17, %zmm17	# iftmp.21_135, _119
	vbroadcastsd	%xmm16, %zmm16	# iftmp.21_136, _121
	vbroadcastsd	%xmm15, %zmm15	# coeff3, _123
	movq	%r8, %rax	# ivtmp.140, ivtmp.103
	xorl	%r11d, %r11d	# ivtmp.105
	vmovq	%xmm14, %r9	# _642, _642
	vmovq	%xmm11, %r12	# _643, _643
	vmovq	%xmm9, %rsi	# _667, _667
	.p2align 4
	.p2align 3
.L42:
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:9335:   return *(__m512d_u *)__P;
	vmovupd	0(%r13,%rax,8), %zmm0	# MEM[(__m512d_u * {ref-all})_623 + ivtmp.103_614 * 8], _353
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vmovapd	0(%r13,%r11,8), %zmm1	# MEM[(__m512d * {ref-all})_623 + ivtmp.105_617 * 8], MEM[(__m512d * {ref-all})_623 + ivtmp.105_617 * 8]
	vsubpd	(%r14,%rax,8), %zmm0, %zmm0	# MEM[(__m512d_u * {ref-all})_628 + ivtmp.103_614 * 8], _353, _373
	vmovq	%xmm10, %rbx	# _671, _671
	vsubpd	(%r14,%r11,8), %zmm1, %zmm1	# MEM[(__m512d * {ref-all})_628 + ivtmp.105_617 * 8], MEM[(__m512d * {ref-all})_623 + ivtmp.105_617 * 8], _372
	vmovapd	(%r9,%r11,8), %zmm2	# MEM[(__m512d * {ref-all})_642 + ivtmp.105_617 * 8], MEM[(__m512d * {ref-all})_642 + ivtmp.105_617 * 8]
# is.cc:120:             & mask_first_n(std::clamp(nx - x0 - hx + 1, 0, 8));
	movl	116(%rsp), %ecx	# %sfp, _681
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/bmi2intrin.h:48:   return __builtin_ia32_pdep_si (__X, __Y);
	movl	$21845, %edi	#, tmp625
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	(%r12,%r11,8), %zmm2, %zmm2	# MEM[(__m512d * {ref-all})_643 + ivtmp.105_617 * 8], MEM[(__m512d * {ref-all})_642 + ivtmp.105_617 * 8], _409
# is.cc:123:         __m512i bounds = _mm512_setr_epi32(
	leal	6(%r11), %r8d	#, _594
	leal	1(%rax), %r10d	#, _612
	leal	3(%rax), %r15d	#, _604
# is.cc:120:             & mask_first_n(std::clamp(nx - x0 - hx + 1, 0, 8));
	subl	%r11d, %ecx	# ivtmp.105, _681
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	%zmm1, %zmm0, %zmm0	# _372, _373, _374
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:14148:   return (__m512d) __builtin_ia32_vfmaddpd512_mask ((__v8df) __A,
	vmovapd	%zmm6, %zmm1	# _115, tmp398
	vfmadd132pd	%zmm0, %zmm18, %zmm1	# _374, _117, tmp398
	vfmadd132pd	%zmm0, %zmm15, %zmm1	# _374, _123, tmp397
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:9335:   return *(__m512d_u *)__P;
	vmovupd	(%r9,%rax,8), %zmm0	# MEM[(__m512d_u * {ref-all})_642 + ivtmp.103_614 * 8], _390
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	(%r12,%rax,8), %zmm0, %zmm0	# MEM[(__m512d_u * {ref-all})_643 + ivtmp.103_614 * 8], _390, _410
	vsubpd	%zmm2, %zmm0, %zmm0	# _409, _410, _411
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:14148:   return (__m512d) __builtin_ia32_vfmaddpd512_mask ((__v8df) __A,
	vmovapd	%zmm6, %zmm2	# _115, tmp409
	vfmadd132pd	%zmm0, %zmm17, %zmm2	# _411, _119, tmp409
	vfmadd132pd	%zmm0, %zmm1, %zmm2	# _411, tmp397, tmp408
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:9335:   return *(__m512d_u *)__P;
	vmovupd	(%rsi,%rax,8), %zmm0	# MEM[(__m512d_u * {ref-all})_667 + ivtmp.103_614 * 8], _427
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vmovapd	(%rsi,%r11,8), %zmm1	# MEM[(__m512d * {ref-all})_667 + ivtmp.105_617 * 8], MEM[(__m512d * {ref-all})_667 + ivtmp.105_617 * 8]
	vsubpd	(%rbx,%rax,8), %zmm0, %zmm0	# MEM[(__m512d_u * {ref-all})_671 + ivtmp.103_614 * 8], _427, _447
	vsubpd	(%rbx,%r11,8), %zmm1, %zmm1	# MEM[(__m512d * {ref-all})_671 + ivtmp.105_617 * 8], MEM[(__m512d * {ref-all})_667 + ivtmp.105_617 * 8], _446
# is.cc:34:     return (__mmask8)((1u << n) - 1);
	movl	$1, %ebx	#, tmp623
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:13758:   return (__m512d) ((__v8df)__A - (__v8df)__B);
	vsubpd	%zmm1, %zmm0, %zmm0	# _446, _447, _448
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:14148:   return (__m512d) __builtin_ia32_vfmaddpd512_mask ((__v8df) __A,
	vmovapd	%zmm6, %zmm1	# _115, tmp420
	vfmadd132pd	%zmm0, %zmm16, %zmm1	# _448, _121, tmp420
	vfmadd132pd	%zmm0, %zmm2, %zmm1	# _448, tmp408, tmp419
# is.cc:120:             & mask_first_n(std::clamp(nx - x0 - hx + 1, 0, 8));
	vmovd	%ecx, %xmm0	# _681, tmp516
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/stl_algobase.h:263:       if (__a < __b)
	vpxor	%xmm2, %xmm2, %xmm2	# tmp517
	vpmaxsd	%xmm2, %xmm0, %xmm0	# tmp517, tmp516, tmp516
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/stl_algobase.h:239:       if (__b < __a)
	vmovdqa	.LC5(%rip), %xmm2	#, tmp518
	vpminsd	%xmm2, %xmm0, %xmm0	# tmp518, tmp516, tmp516
# is.cc:123:         __m512i bounds = _mm512_setr_epi32(
	vmovd	%r8d, %xmm2	# _594, _594
	leal	7(%r11), %r8d	#, _590
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/include/c++/15.2.0/bits/stl_algobase.h:239:       if (__b < __a)
	vmovd	%xmm0, %ecx	# tmp516, _681
# is.cc:123:         __m512i bounds = _mm512_setr_epi32(
	vmovd	%r8d, %xmm13	# _590, _590
	leal	7(%rax), %r8d	#, _588
# is.cc:34:     return (__mmask8)((1u << n) - 1);
	shlx	%ecx, %ebx, %ecx	# _681, tmp623, _172
# is.cc:34:     return (__mmask8)((1u << n) - 1);
	decl	%ecx	# _174
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:3871:   return __extension__ (__m512i)(__v16si)
	vpinsrd	$1, %r8d, %xmm13, %xmm13	# _588, _590, tmp458
# is.cc:123:         __m512i bounds = _mm512_setr_epi32(
	leal	1(%r11), %ebx	#, _683
# is.cc:120:             & mask_first_n(std::clamp(nx - x0 - hx + 1, 0, 8));
	kmovb	%ecx, %k2	# _174, _174
# is.cc:123:         __m512i bounds = _mm512_setr_epi32(
	leal	4(%rax), %ecx	#, _600
	vmovd	%ebx, %xmm5	# _683, _683
	leal	2(%rax), %ebx	#, _608
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:3871:   return __extension__ (__m512i)(__v16si)
	vpinsrd	$1, %r10d, %xmm5, %xmm5	# _612, _683, tmp468
# is.cc:120:             & mask_first_n(std::clamp(nx - x0 - hx + 1, 0, 8));
	vcmppd	$17, %zmm7, %zmm1, %k1{%k2}	#, min_err_v, tmp419, better, _174
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4128:   return (__m512d) __builtin_ia32_movapd512_mask ((__v8df) __A,
	kmovb	%k1, %edx	# better, _176
	vmovapd	%zmm1, %zmm7{%k1}	# tmp419, min_err_v, better, min_err_v
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/bmi2intrin.h:48:   return __builtin_ia32_pdep_si (__X, __Y);
	pdep	%edi, %edx, %edx	# tmp625, _176, tmp437
# is.cc:123:         __m512i bounds = _mm512_setr_epi32(
	leal	2(%r11), %edi	#, _610
# is.cc:141:         __mmask16 better_wide = _pdep_u32(better, 0x5555) * 3;
	leal	(%rdx,%rdx,2), %edx	#, better_wide_196
# is.cc:123:         __m512i bounds = _mm512_setr_epi32(
	vmovd	%edi, %xmm12	# _610, _610
	leal	3(%r11), %edi	#, _606
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4308:   return (__m512i) __builtin_ia32_movdqa32_512_mask ((__v16si) __A,
	kmovw	%edx, %k3	# better_wide_196, better_wide_196
# is.cc:123:         __m512i bounds = _mm512_setr_epi32(
	vmovd	%edi, %xmm1	# _606, _606
	leal	4(%r11), %edi	#, _602
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:3871:   return __extension__ (__m512i)(__v16si)
	vpinsrd	$1, %ebx, %xmm12, %xmm12	# _608, _610, tmp466
# is.cc:123:         __m512i bounds = _mm512_setr_epi32(
	vmovd	%edi, %xmm4	# _602, _602
	leal	5(%r11), %edi	#, _598
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:3871:   return __extension__ (__m512i)(__v16si)
	vpinsrd	$1, %r15d, %xmm1, %xmm1	# _604, _606, tmp465
# is.cc:123:         __m512i bounds = _mm512_setr_epi32(
	vmovd	%edi, %xmm0	# _598, _598
	leal	5(%rax), %edi	#, _596
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:3871:   return __extension__ (__m512i)(__v16si)
	vpinsrd	$1, %ecx, %xmm4, %xmm4	# _600, _602, tmp462
	vpunpcklqdq	%xmm1, %xmm12, %xmm1	# tmp465, tmp466, tmp464
# is.cc:123:         __m512i bounds = _mm512_setr_epi32(
	movl	%edi, 120(%rsp)	# _596, %sfp
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:3871:   return __extension__ (__m512i)(__v16si)
	vpinsrd	$1, 120(%rsp), %xmm0, %xmm0	# %sfp, _598, tmp461
# is.cc:123:         __m512i bounds = _mm512_setr_epi32(
	leal	6(%rax), %edi	#, _592
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:3871:   return __extension__ (__m512i)(__v16si)
	vpinsrd	$1, %edi, %xmm2, %xmm2	# _592, _594, tmp459
	vpunpcklqdq	%xmm13, %xmm2, %xmm2	# tmp458, tmp459, tmp457
	vpunpcklqdq	%xmm0, %xmm4, %xmm0	# tmp461, tmp462, tmp460
	vinserti32x4	$0x1, %xmm2, %ymm0, %ymm4	# tmp457, tmp460, tmp456
	vmovd	%r11d, %xmm2	# ivtmp.105, tmp635
# is.cc:102:     for (int x0 = x_begin; x0 + hx <= x_end; x0 += 8) {
	addq	$8, %r11	#, ivtmp.105
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:3871:   return __extension__ (__m512i)(__v16si)
	vpinsrd	$1, %eax, %xmm2, %xmm0	# ivtmp.103, tmp635, tmp469
# is.cc:102:     for (int x0 = x_begin; x0 + hx <= x_end; x0 += 8) {
	addq	$8, %rax	#, ivtmp.103
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:3871:   return __extension__ (__m512i)(__v16si)
	vpunpcklqdq	%xmm5, %xmm0, %xmm0	# tmp468, tmp469, tmp467
	vinserti32x4	$0x1, %xmm1, %ymm0, %ymm0	# tmp464, tmp467, tmp463
	vinserti32x8	$0x1, %ymm4, %zmm0, %zmm0	# tmp456, tmp463, _192
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4308:   return (__m512i) __builtin_ia32_movdqa32_512_mask ((__v16si) __A,
	vpblendmd	%zmm0, %zmm8, %zmm0{%k3}	# _192, min_bounds_v, _200, better_wide_196
# /nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/include/avx512fintrin.h:4310: 						     (__mmask16) __U);
	vmovdqa64	%zmm0, %zmm8	# _200, min_bounds_v
# is.cc:102:     for (int x0 = x_begin; x0 + hx <= x_end; x0 += 8) {
	cmpl	%eax, 112(%rsp)	# ivtmp.103, %sfp
	jge	.L42	#,
	movq	96(%rsp), %r8	# %sfp, ivtmp.140
	movl	104(%rsp), %ecx	# %sfp, ivtmp.141
	movl	108(%rsp), %esi	# %sfp, ivtmp.139
	subl	92(%rsp), %esi	# %sfp, ivtmp.139
# is.cc:183:                 for (int hx = 1; hx <= nx; hx++) {
	incq	%r8	# ivtmp.140
	subl	$1, %ecx	#, ivtmp.141
	jnb	.L43	#,
	vmovapd	%xmm7, %xmm10	# tmp305, _524
	vunpckhpd	%xmm7, %xmm7, %xmm4	# tmp305, _720
	movl	72(%rsp), %edx	# %sfp, _52
	movl	68(%rsp), %r8d	# %sfp, best_y0
# is.cc:206:                     if (lane_err[i] < best_err) {
	vcomisd	%xmm10, %xmm20	# _524, best_err
	movl	64(%rsp), %r10d	# %sfp, ivtmp.152
	movl	60(%rsp), %r9d	# %sfp, ivtmp.150
	vmovq	%xmm19, %r15	# sum, sum
	vextractf64x2	$1, %ymm7, %xmm9	#, tmp304, _721
	valignq	$3, %ymm7, %ymm7, %ymm1	#, tmp304, _722
	vextractf64x4	$0x1, %zmm7, %ymm7	# min_err_v, tmp312
	vmovapd	%xmm7, %xmm6	# tmp313, prephitmp_684
	vunpckhpd	%xmm7, %xmm7, %xmm2	# tmp313, prephitmp_685
	vextractf64x2	$1, %ymm7, %xmm5	#, tmp312, prephitmp_659
	valignq	$3, %ymm7, %ymm7, %ymm7	#, tmp312, prephitmp_660
	jbe	.L25	#,
# is.cc:211:                         best_y1 = y1;
	movl	%edx, 80(%rsp)	# _52, %sfp
# is.cc:210:                         best_y0 = y0;
	movl	88(%rsp), %r8d	# %sfp, best_y0
	vmovdqa	%xmm0, %xmm3	# tmp321, best_x0
# is.cc:207:                         best_err = lane_err[i];
	vmovapd	%xmm10, %xmm20	# _524, best_err
	vpsrldq	$4, %xmm0, %xmm21	#, tmp321, best_x1
.L25:
# is.cc:206:                     if (lane_err[i] < best_err) {
	vcomisd	%xmm4, %xmm20	# _720, best_err
	jbe	.L27	#,
# is.cc:211:                         best_y1 = y1;
	movl	%edx, 80(%rsp)	# _52, %sfp
# is.cc:210:                         best_y0 = y0;
	movl	88(%rsp), %r8d	# %sfp, best_y0
# is.cc:207:                         best_err = lane_err[i];
	vmovapd	%xmm4, %xmm20	# _720, best_err
	vpsrldq	$8, %xmm0, %xmm3	#, tmp325, best_x0
	vpsrldq	$12, %xmm0, %xmm21	#, tmp325, best_x1
.L27:
# is.cc:206:                     if (lane_err[i] < best_err) {
	vcomisd	%xmm9, %xmm20	# _721, best_err
	jbe	.L29	#,
	vextracti32x4	$1, %ymm0, %xmm3	#, _200, best_x0
# is.cc:207:                         best_err = lane_err[i];
	vmovapd	%xmm9, %xmm20	# _721, best_err
	valignd	$5, %zmm0, %zmm0, %zmm21	#, _200, best_x1
# is.cc:211:                         best_y1 = y1;
	movl	%edx, 80(%rsp)	# _52, %sfp
# is.cc:210:                         best_y0 = y0;
	movl	88(%rsp), %r8d	# %sfp, best_y0
.L29:
# is.cc:206:                     if (lane_err[i] < best_err) {
	vcomisd	%xmm1, %xmm20	# _722, best_err
	jbe	.L24	#,
	valignd	$6, %zmm0, %zmm0, %zmm3	#, _200, best_x0
# is.cc:207:                         best_err = lane_err[i];
	vmovapd	%xmm1, %xmm20	# _722, best_err
	valignd	$7, %zmm0, %zmm0, %zmm21	#, _200, best_x1
# is.cc:211:                         best_y1 = y1;
	movl	%edx, 80(%rsp)	# _52, %sfp
# is.cc:210:                         best_y0 = y0;
	movl	88(%rsp), %r8d	# %sfp, best_y0
.L24:
# is.cc:206:                     if (lane_err[i] < best_err) {
	vcomisd	%xmm6, %xmm20	# prephitmp_684, best_err
	jbe	.L32	#,
# is.cc:211:                         best_y1 = y1;
	movl	%edx, 80(%rsp)	# _52, %sfp
# is.cc:210:                         best_y0 = y0;
	movl	88(%rsp), %r8d	# %sfp, best_y0
	vextracti32x8	$0x1, %zmm8, %ymm21	# min_bounds_v, tmp336
# is.cc:207:                         best_err = lane_err[i];
	vmovapd	%xmm6, %xmm20	# prephitmp_684, best_err
	vmovdqa32	%xmm21, %xmm3	# tmp337, best_x0
	vpsrldq	$4, %xmm21, %xmm21	#, tmp337, best_x1
.L32:
# is.cc:206:                     if (lane_err[i] < best_err) {
	vcomisd	%xmm2, %xmm20	# prephitmp_685, best_err
	jbe	.L34	#,
# is.cc:211:                         best_y1 = y1;
	movl	%edx, 80(%rsp)	# _52, %sfp
# is.cc:210:                         best_y0 = y0;
	movl	88(%rsp), %r8d	# %sfp, best_y0
	vextracti32x8	$0x1, %zmm8, %ymm21	# min_bounds_v, tmp340
# is.cc:207:                         best_err = lane_err[i];
	vmovapd	%xmm2, %xmm20	# prephitmp_685, best_err
	vpsrldq	$8, %xmm21, %xmm3	#, tmp341, best_x0
	vpsrldq	$12, %xmm21, %xmm21	#, tmp341, best_x1
.L34:
# is.cc:206:                     if (lane_err[i] < best_err) {
	vcomisd	%xmm5, %xmm20	# prephitmp_659, best_err
	jbe	.L36	#,
	vextracti32x4	$3, %zmm8, %xmm3	#, min_bounds_v, best_x0
# is.cc:207:                         best_err = lane_err[i];
	vmovapd	%xmm5, %xmm20	# prephitmp_659, best_err
	valignd	$13, %zmm8, %zmm8, %zmm21	#, min_bounds_v, best_x1
# is.cc:211:                         best_y1 = y1;
	movl	%edx, 80(%rsp)	# _52, %sfp
# is.cc:210:                         best_y0 = y0;
	movl	88(%rsp), %r8d	# %sfp, best_y0
.L36:
# is.cc:206:                     if (lane_err[i] < best_err) {
	vcomisd	%xmm7, %xmm20	# prephitmp_660, best_err
	jbe	.L38	#,
	valignd	$14, %zmm8, %zmm8, %zmm3	#, min_bounds_v, best_x0
# is.cc:207:                         best_err = lane_err[i];
	vmovapd	%xmm7, %xmm20	# prephitmp_660, best_err
	valignd	$15, %zmm8, %zmm8, %zmm21	#, min_bounds_v, best_x1
# is.cc:211:                         best_y1 = y1;
	movl	%edx, 80(%rsp)	# _52, %sfp
# is.cc:210:                         best_y0 = y0;
	movl	88(%rsp), %r8d	# %sfp, best_y0
.L38:
# is.cc:175:             for (int y0 = 0; y0 + hy <= ny; ++y0) {
	movl	92(%rsp), %esi	# %sfp, hy
# is.cc:175:             for (int y0 = 0; y0 + hy <= ny; ++y0) {
	incl	88(%rsp)	# %sfp
# is.cc:175:             for (int y0 = 0; y0 + hy <= ny; ++y0) {
	movl	52(%rsp), %ecx	# %sfp, _520
	vmovd	%xmm27, %ebx	# _565, _565
# is.cc:175:             for (int y0 = 0; y0 + hy <= ny; ++y0) {
	movl	88(%rsp), %eax	# %sfp, y0
# is.cc:175:             for (int y0 = 0; y0 + hy <= ny; ++y0) {
	addl	%ebx, 76(%rsp)	# _565, %sfp
	addl	%ebx, %r9d	# _565, ivtmp.150
	addl	%ebx, %r10d	# _565, ivtmp.152
	subl	%esi, %ecx	# hy, _520
# is.cc:175:             for (int y0 = 0; y0 + hy <= ny; ++y0) {
	leal	(%rax,%rsi), %edx	#, _52
# is.cc:175:             for (int y0 = 0; y0 + hy <= ny; ++y0) {
	cmpl	%ecx, %eax	# _520, y0
	jne	.L20	#,
	movl	44(%rsp), %esi	# %sfp, _529
	vmovd	%xmm28, %ecx	# ny, ny
	movl	%r8d, %r13d	# best_y0, best_y0
.L40:
	incl	92(%rsp)	# %sfp
	cmpl	%esi, 92(%rsp)	# _529, %sfp
	jne	.L21	#,
	vmovd	%xmm21, 112(%rsp)	# best_x1, %sfp
	vmovsd	%xmm20, 120(%rsp)	# best_err, %sfp
	vmovq	%xmm30, %r12	# .omp_data_i, .omp_data_i
	vmovd	%xmm3, 116(%rsp)	# best_x0, %sfp
	vzeroupper
	call	GOMP_barrier@PLT	#
# is.cc:217: #pragma omp critical
	call	GOMP_critical_start@PLT	#
# is.cc:219:             if (best_err < global_best_err) {
	vmovsd	24(%r12), %xmm0	# *.omp_data_i_38(D).global_best_err, *.omp_data_i_38(D).global_best_err
	vmovsd	120(%rsp), %xmm20	# %sfp, best_err
	vmovd	116(%rsp), %xmm3	# %sfp, best_x0
	vmovd	112(%rsp), %xmm21	# %sfp, best_x1
	vcomisd	%xmm20, %xmm0	# best_err, *.omp_data_i_38(D).global_best_err
	jbe	.L45	#,
# is.cc:221:                 result.x0 = best_x0;
	movq	(%r12), %rax	# *.omp_data_i_38(D).result, _77
# is.cc:224:                 result.y1 = best_y1;
	movl	80(%rsp), %esi	# %sfp, best_y1
# is.cc:220:                 global_best_err = best_err;
	vmovsd	%xmm20, 24(%r12)	# best_err, *.omp_data_i_38(D).global_best_err
# is.cc:222:                 result.y0 = best_y0;
	movl	%r13d, (%rax)	# best_y0, *_77.y0
# is.cc:224:                 result.y1 = best_y1;
	movl	%esi, 8(%rax)	# best_y1, *_77.y1
# is.cc:221:                 result.x0 = best_x0;
	vmovd	%xmm3, 4(%rax)	# best_x0, *_77.x0
# is.cc:223:                 result.x1 = best_x1;
	vmovd	%xmm21, 12(%rax)	# best_x1, *_77.x1
.L45:
# is.cc:165: #pragma omp parallel
	leaq	-40(%rbp), %rsp	#,
	popq	%rbx	#
	popq	%r12	#
	popq	%r13	#
	popq	%r14	#
	popq	%r15	#
	popq	%rbp	#
	.cfi_remember_state
	.cfi_def_cfa 7, 8
# is.cc:217: #pragma omp critical
	jmp	GOMP_critical_end@PLT	#
	.p2align 4
	.p2align 3
.L49:
	.cfi_restore_state
# is.cc:85:         coeff2[c] = n_outer != 0 ? 2 * sum_total[c] / (double)n_outer : 0.0;
	vxorpd	%xmm16, %xmm16, %xmm16	# iftmp.21_136
	vmovapd	%xmm16, %xmm17	#, iftmp.21_135
	vmovapd	%xmm16, %xmm18	#, iftmp.21_133
# is.cc:80:     const double coeff1 =
	vmovapd	%xmm16, %xmm6	#, coeff1
# is.cc:87:     double coeff3 = 0.0;
	vmovapd	%xmm16, %xmm15	# tmp26, coeff3
	jmp	.L41	#
.L67:
# is.cc:183:                 for (int hx = 1; hx <= nx; hx++) {
	vmovsd	.LC1(%rip), %xmm2	#, prephitmp_685
# is.cc:181:                 __m512i min_bounds_v = _mm512_set1_epi32(-1);
	vpxor	%xmm8, %xmm8, %xmm8	# min_bounds_v
	vpternlogd	$0xFF, %zmm8, %zmm8, %zmm8	# min_bounds_v
# is.cc:183:                 for (int hx = 1; hx <= nx; hx++) {
	vmovapd	%xmm2, %xmm6	# prephitmp_685, prephitmp_684
	vmovapd	%xmm2, %xmm5	# prephitmp_684, prephitmp_659
	vmovapd	%xmm2, %xmm7	# prephitmp_659, prephitmp_660
	jmp	.L24	#
.L19:
	call	GOMP_barrier@PLT	#
# is.cc:217: #pragma omp critical
	call	GOMP_critical_start@PLT	#
	jmp	.L45	#
	.cfi_endproc
.LFE8772:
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
# is.cc:29:     return y * stride * 3 + c * stride + x;
	imull	%ecx, %edx	# stride, _1
# is.cc:29:     return y * stride * 3 + c * stride + x;
	imull	%edi, %ecx	# c, _3
# is.cc:29:     return y * stride * 3 + c * stride + x;
	leal	(%rdx,%rdx,2), %eax	#, _2
# is.cc:29:     return y * stride * 3 + c * stride + x;
	addl	%ecx, %eax	# _3, _4
# is.cc:29:     return y * stride * 3 + c * stride + x;
	addl	%esi, %eax	# x, _9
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
# is.cc:57: }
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
# is.cc:152:         std::aligned_alloc(64, 3 * stride * (ny + 1) * sizeof(double))
	leal	1(%rsi), %r9d	#, _1
	vmovd	%esi, %xmm6	# ny, ny
# is.cc:147:     Result result {0, 0, 0, 0, {0, 0, 0}, {0, 0, 0}};
	vpxor	%xmm0, %xmm0, %xmm0	# tmp240
# is.cc:146: Result segment(int ny, int nx, const float *data) {
	movq	%rsp, %rbp	#,
	.cfi_def_cfa_register 6
	pushq	%r15	#
	pushq	%r14	#
	pushq	%r13	#
	pushq	%r12	#
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
# is.cc:21:     return ((value + multiple - 1) / multiple) * multiple;
	leal	15(%rdx), %r12d	#, _69
	vpinsrd	$1, %edx, %xmm6, %xmm3	# nx, ny, tmp239
# is.cc:146: Result segment(int ny, int nx, const float *data) {
	movl	%edx, %r15d	# nx, nx
# is.cc:21:     return ((value + multiple - 1) / multiple) * multiple;
	movl	%r12d, %r14d	# _69, _67
# is.cc:21:     return ((value + multiple - 1) / multiple) * multiple;
	andl	$-8, %r12d	#, stride
# is.cc:146: Result segment(int ny, int nx, const float *data) {
	pushq	%rbx	#
	movq	%rdi, %r13	# .result_ptr, .result_ptr
# is.cc:152:         std::aligned_alloc(64, 3 * stride * (ny + 1) * sizeof(double))
	imull	%r12d, %r9d	# stride, _2
# is.cc:146: Result segment(int ny, int nx, const float *data) {
	andq	$-64, %rsp	#,
	subq	$192, %rsp	#,
	.cfi_offset 3, -56
# is.cc:147:     Result result {0, 0, 0, 0, {0, 0, 0}, {0, 0, 0}};
	movq	$0, 32(%rdi)	#, <retval>
	vmovdqu8	%ymm0, (%rdi)	# tmp240, <retval>
# is.cc:152:         std::aligned_alloc(64, 3 * stride * (ny + 1) * sizeof(double))
	movl	$64, %edi	#,
# is.cc:146: Result segment(int ny, int nx, const float *data) {
	movq	%rcx, 32(%rsp)	# data, %sfp
# is.cc:152:         std::aligned_alloc(64, 3 * stride * (ny + 1) * sizeof(double))
	movl	%esi, 40(%rsp)	# ny, %sfp
	vmovq	%xmm3, 56(%rsp)	# tmp239, %sfp
# is.cc:152:         std::aligned_alloc(64, 3 * stride * (ny + 1) * sizeof(double))
	leal	(%r9,%r9,2), %edx	#, _3
	movl	%r9d, 44(%rsp)	# _2, %sfp
	movslq	%edx, %rdx	# _3, _4
# is.cc:152:         std::aligned_alloc(64, 3 * stride * (ny + 1) * sizeof(double))
	salq	$3, %rdx	#, _5
	movq	%rdx, 48(%rsp)	# _5, %sfp
	movq	%rdx, %rsi	# _5,
# is.cc:21:     return ((value + multiple - 1) / multiple) * multiple;
	shrl	$3, %r14d	#, _67
# is.cc:152:         std::aligned_alloc(64, 3 * stride * (ny + 1) * sizeof(double))
	vzeroupper
	call	aligned_alloc@PLT	#
# is.cc:154:     std::memset(sum, 0, 3 * stride * (ny + 1) * sizeof(double));
	movq	48(%rsp), %rdx	# %sfp, _5
	xorl	%esi, %esi	#
	movq	%rax, %rdi	# tmp346,
# is.cc:152:         std::aligned_alloc(64, 3 * stride * (ny + 1) * sizeof(double))
	movq	%rax, %rbx	#, tmp346
# is.cc:29:     return y * stride * 3 + c * stride + x;
	sall	$4, %r14d	#, _176
# is.cc:154:     std::memset(sum, 0, 3 * stride * (ny + 1) * sizeof(double));
	call	memset@PLT	#
# is.cc:38: #pragma omp parallel for schedule(static)
	movq	32(%rsp), %rcx	# %sfp, data
	movq	56(%rsp), %rax	# %sfp, tmp239
	movq	%rbx, 152(%rsp)	# tmp346, MEM[(struct .omp_data_s.3 *)_197].sum
	movl	%r12d, 168(%rsp)	# stride, MEM[(struct .omp_data_s.3 *)_197].stride
	leaq	144(%rsp), %rsi	#, tmp253
	xorl	%edx, %edx	#
	leaq	_Z11prefix_sumsiiiPKfPd._omp_fn.0(%rip), %rdi	#,
	movq	%rsi, 48(%rsp)	# tmp253, %sfp
	movq	%rcx, 144(%rsp)	# data, MEM[(struct .omp_data_s.3 *)_197].data
	movq	%rax, 160(%rsp)	# tmp239, MEM <vector(2) int> [(int *)_197 + 16B]
	xorl	%ecx, %ecx	#
	call	GOMP_parallel@PLT	#
# is.cc:29:     return y * stride * 3 + c * stride + x;
	movl	44(%rsp), %r9d	# %sfp, _2
	movslq	%r15d, %rdx	# nx, _163
	movq	48(%rsp), %rsi	# %sfp, tmp253
	xorl	%ecx, %ecx	#
	leaq	_Z7segmentiiPKf._omp_fn.0(%rip), %rdi	#,
	subl	%r12d, %r9d	# stride, _77
	movslq	%r9d, %rax	# _77, _162
	leaq	(%rax,%rax,2), %rax	#, _161
	addq	%rdx, %rax	# _163, _160
# is.cc:160:         sum_total[c] = sum[index(c, nx, ny, stride)];
	movslq	%r12d, %rdx	# stride, _157
	leaq	(%rbx,%rax,8), %rax	#, _158
	vmovsd	(%rax), %xmm0	# *_158, *_158
	vmovhpd	(%rax,%rdx,8), %xmm0, %xmm0	# *ivtmp_150, *_158, vect_cst__148
# is.cc:29:     return y * stride * 3 + c * stride + x;
	leal	(%r9,%r9,2), %eax	#, _43
# is.cc:165: #pragma omp parallel
	movq	%rbx, 152(%rsp)	# tmp346, MEM[(struct .omp_data_s.16 *)_197].sum
# is.cc:29:     return y * stride * 3 + c * stride + x;
	addl	%eax, %r14d	# _43, _175
# is.cc:165: #pragma omp parallel
	movq	56(%rsp), %rax	# %sfp, tmp239
	movl	%r12d, 184(%rsp)	# stride, MEM[(struct .omp_data_s.16 *)_197].stride
	movq	%r13, 144(%rsp)	# .result_ptr, MEM[(struct .omp_data_s.16 *)_197].result
# is.cc:29:     return y * stride * 3 + c * stride + x;
	addl	%r15d, %r14d	# nx, _174
# is.cc:160:         sum_total[c] = sum[index(c, nx, ny, stride)];
	movslq	%r14d, %r14	# _174, _173
	xorl	%edx, %edx	#
# is.cc:165: #pragma omp parallel
	movq	%rax, 176(%rsp)	# tmp239, MEM <vector(2) int> [(int *)_197 + 32B]
	leaq	64(%rsp), %rax	#, tmp274
# is.cc:160:         sum_total[c] = sum[index(c, nx, ny, stride)];
	vmovapd	%xmm0, 64(%rsp)	# vect_cst__148, MEM <vector(2) double> [(double *)&sum_total]
	vmovsd	(%rbx,%r14,8), %xmm0	# *_171, *_171
# is.cc:165: #pragma omp parallel
	movq	%rax, 160(%rsp)	# tmp274, MEM[(struct .omp_data_s.16 *)_197].sum_total
	movq	.LC1(%rip), %rax	#, tmp356
	movq	%rax, 168(%rsp)	# tmp356, MEM[(struct .omp_data_s.16 *)_197].global_best_err
# is.cc:160:         sum_total[c] = sum[index(c, nx, ny, stride)];
	vmovsd	%xmm0, 80(%rsp)	# *_171, sum_total[2]
	call	GOMP_parallel@PLT	#
# is.cc:230:         const int hx = result.x1 - result.x0;
	movl	12(%r13), %eax	# <retval>.x1, _10
# is.cc:231:         const int hy = result.y1 - result.y0;
	movl	8(%r13), %esi	# <retval>.y1, _12
# is.cc:230:         const int hx = result.x1 - result.x0;
	movl	4(%r13), %edx	# <retval>.x0, _11
# is.cc:231:         const int hy = result.y1 - result.y0;
	movl	0(%r13), %ecx	# <retval>.y0, _13
# is.cc:233:         const double n_inner = hx * hy;
	vxorps	%xmm1, %xmm1, %xmm1	# tmp347
# is.cc:234:         const double n_outer = nx * ny - n_inner;
	imull	40(%rsp), %r15d	# %sfp, _15
# is.cc:230:         const int hx = result.x1 - result.x0;
	movl	%eax, %edi	# _10, hx_61
# is.cc:231:         const int hy = result.y1 - result.y0;
	movl	%esi, %r9d	# _12, hy_62
# is.cc:230:         const int hx = result.x1 - result.x0;
	subl	%edx, %edi	# _11, hx_61
# is.cc:29:     return y * stride * 3 + c * stride + x;
	imull	%r12d, %esi	# stride, _89
# is.cc:231:         const int hy = result.y1 - result.y0;
	subl	%ecx, %r9d	# _13, hy_62
# is.cc:233:         const double n_inner = hx * hy;
	imull	%r9d, %edi	# hy_62, _14
# is.cc:29:     return y * stride * 3 + c * stride + x;
	imull	%r12d, %ecx	# stride, _84
# is.cc:29:     return y * stride * 3 + c * stride + x;
	leal	(%rsi,%rsi,2), %esi	#, _90
# is.cc:233:         const double n_inner = hx * hy;
	vcvtsi2sdl	%edi, %xmm1, %xmm7	# _14, tmp347, tmp348
# is.cc:29:     return y * stride * 3 + c * stride + x;
	leal	(%rax,%rsi), %edi	#, _6
# is.cc:234:         const double n_outer = nx * ny - n_inner;
	vcvtsi2sdl	%r15d, %xmm1, %xmm1	# _15, tmp347, tmp349
# is.cc:29:     return y * stride * 3 + c * stride + x;
	leal	(%rcx,%rcx,2), %ecx	#, _85
# is.cc:236:         const double br = sum[index(c, result.x1, result.y1, stride)];
	movslq	%edi, %r8	# _6, _7
# is.cc:29:     return y * stride * 3 + c * stride + x;
	leal	(%rdx,%rcx), %edi	#, _186
# is.cc:241:         const double sum_inner = (br + tl) - (tr + bl);
	vmovsd	(%rbx,%r8,8), %xmm2	# *_9, *_9
# is.cc:239:         const double tl = sum[index(c, result.x0, result.y0, stride)];
	movslq	%edi, %rdi	# _186, _187
# is.cc:234:         const double n_outer = nx * ny - n_inner;
	vsubsd	%xmm7, %xmm1, %xmm1	# n_inner, _16, n_outer
# is.cc:241:         const double sum_inner = (br + tl) - (tr + bl);
	vaddsd	(%rbx,%rdi,8), %xmm2, %xmm2	# *_189, *_9, _191
# is.cc:29:     return y * stride * 3 + c * stride + x;
	leal	(%rdx,%rsi), %edi	#, _200
# is.cc:29:     return y * stride * 3 + c * stride + x;
	addl	%r12d, %esi	# stride, _134
# is.cc:237:         const double bl = sum[index(c, result.x0, result.y1, stride)];
	movslq	%edi, %r8	# _200, _164
# is.cc:29:     return y * stride * 3 + c * stride + x;
	leal	(%rax,%rcx), %edi	#, _78
# is.cc:29:     return y * stride * 3 + c * stride + x;
	addl	%r12d, %ecx	# stride, _123
# is.cc:238:         const double tr = sum[index(c, result.x1, result.y0, stride)];
	movslq	%edi, %rdi	# _78, _182
# is.cc:241:         const double sum_inner = (br + tl) - (tr + bl);
	vmovsd	(%rbx,%r8,8), %xmm0	# *_153, *_153
	vaddsd	(%rbx,%rdi,8), %xmm0, %xmm0	# *_184, *_153, _192
# is.cc:29:     return y * stride * 3 + c * stride + x;
	leal	(%rdx,%rcx), %edi	#, _117
# is.cc:239:         const double tl = sum[index(c, result.x0, result.y0, stride)];
	movslq	%edi, %r8	# _117, _116
# is.cc:29:     return y * stride * 3 + c * stride + x;
	leal	(%rax,%rsi), %edi	#, _133
# is.cc:236:         const double br = sum[index(c, result.x1, result.y1, stride)];
	movslq	%edi, %rdi	# _133, _132
# is.cc:241:         const double sum_inner = (br + tl) - (tr + bl);
	vsubsd	%xmm0, %xmm2, %xmm2	# _192, _191, sum_inner
# is.cc:242:         const double sum_outer = sum_total[c] - sum_inner;
	vmovsd	64(%rsp), %xmm0	# sum_total[0], sum_total[0]
	vsubsd	%xmm2, %xmm0, %xmm0	# sum_inner, sum_total[0], sum_outer_195
# is.cc:244:         result.inner[c] = sum_inner / n_inner;
	vdivsd	%xmm7, %xmm2, %xmm2	# n_inner, sum_inner, _196
# is.cc:245:         result.outer[c] = sum_outer / n_outer;
	vdivsd	%xmm1, %xmm0, %xmm3	# n_outer, sum_outer_195, _199
# is.cc:241:         const double sum_inner = (br + tl) - (tr + bl);
	vmovsd	(%rbx,%r8,8), %xmm0	# *_114, *_114
	vaddsd	(%rbx,%rdi,8), %xmm0, %xmm0	# *_130, *_114, _112
# is.cc:29:     return y * stride * 3 + c * stride + x;
	leal	(%rax,%rcx), %edi	#, _122
# is.cc:238:         const double tr = sum[index(c, result.x1, result.y0, stride)];
	movslq	%edi, %r8	# _122, _121
# is.cc:29:     return y * stride * 3 + c * stride + x;
	leal	(%rdx,%rsi), %edi	#, _128
# is.cc:29:     return y * stride * 3 + c * stride + x;
	addl	%r12d, %esi	# stride, _92
	addl	%r12d, %ecx	# stride, _86
# is.cc:237:         const double bl = sum[index(c, result.x0, result.y1, stride)];
	movslq	%edi, %rdi	# _128, _127
# is.cc:241:         const double sum_inner = (br + tl) - (tr + bl);
	vmovsd	(%rbx,%r8,8), %xmm4	# *_119, *_119
	vaddsd	(%rbx,%rdi,8), %xmm4, %xmm4	# *_125, *_119, _111
# is.cc:29:     return y * stride * 3 + c * stride + x;
	leal	(%rax,%rsi), %edi	#, _93
	addl	%ecx, %eax	# _86, _87
# is.cc:236:         const double br = sum[index(c, result.x1, result.y1, stride)];
	movslq	%edi, %r8	# _93, _17
# is.cc:29:     return y * stride * 3 + c * stride + x;
	leal	(%rdx,%rcx), %edi	#, _83
	addl	%esi, %edx	# _92, _88
# is.cc:238:         const double tr = sum[index(c, result.x1, result.y0, stride)];
	cltq
# is.cc:239:         const double tl = sum[index(c, result.x0, result.y0, stride)];
	movslq	%edi, %rdi	# _83, _26
# is.cc:237:         const double bl = sum[index(c, result.x0, result.y1, stride)];
	movslq	%edx, %rdx	# _88, _20
# is.cc:241:         const double sum_inner = (br + tl) - (tr + bl);
	vmovsd	(%rbx,%r8,8), %xmm5	# *_19, *_19
	vaddsd	(%rbx,%rdi,8), %xmm5, %xmm5	# *_28, *_19, _29
# is.cc:248:     std::free(sum);
	movq	%rbx, %rdi	# tmp346,
# is.cc:241:         const double sum_inner = (br + tl) - (tr + bl);
	vsubsd	%xmm4, %xmm0, %xmm0	# _111, _112, sum_inner
# is.cc:242:         const double sum_outer = sum_total[c] - sum_inner;
	vmovsd	72(%rsp), %xmm4	# sum_total[1], sum_total[1]
	vsubsd	%xmm0, %xmm4, %xmm4	# sum_inner, sum_total[1], sum_outer_104
# is.cc:245:         result.outer[c] = sum_outer / n_outer;
	vdivsd	%xmm1, %xmm4, %xmm6	# n_outer, sum_outer_104, _38
# is.cc:241:         const double sum_inner = (br + tl) - (tr + bl);
	vmovsd	(%rbx,%rdx,8), %xmm4	# *_22, *_22
	vaddsd	(%rbx,%rax,8), %xmm4, %xmm4	# *_25, *_22, _30
# is.cc:241:         const double sum_inner = (br + tl) - (tr + bl);
	vsubsd	%xmm4, %xmm5, %xmm5	# _30, _29, sum_inner
# is.cc:242:         const double sum_outer = sum_total[c] - sum_inner;
	vmovsd	80(%rsp), %xmm4	# sum_total[2], sum_total[2]
# is.cc:244:         result.inner[c] = sum_inner / n_inner;
	vunpcklpd	%xmm5, %xmm0, %xmm0	# sum_inner, sum_inner, _82
# is.cc:242:         const double sum_outer = sum_total[c] - sum_inner;
	vsubsd	%xmm5, %xmm4, %xmm4	# sum_inner, sum_total[2], sum_outer
# is.cc:244:         result.inner[c] = sum_inner / n_inner;
	vmovddup	%xmm7, %xmm5	# n_inner, _181
	vdivpd	%xmm5, %xmm0, %xmm0	# _181, _82, vect__103.197_140
# is.cc:245:         result.outer[c] = sum_outer / n_outer;
	vdivsd	%xmm1, %xmm4, %xmm4	# n_outer, sum_outer, _34
# is.cc:244:         result.inner[c] = sum_inner / n_inner;
	vcvtpd2psx	%xmm0, %xmm0	# vect__103.197_140, vect__102.198_139
# is.cc:244:         result.inner[c] = sum_inner / n_inner;
	vmovlps	%xmm0, 32(%r13)	# vect__102.198_139, MEM <vector(2) float> [(float *)&<retval> + 32B]
# is.cc:245:         result.outer[c] = sum_outer / n_outer;
	vunpcklpd	%xmm6, %xmm3, %xmm0	# _38, _199, tmp340
	vunpcklpd	%xmm2, %xmm4, %xmm2	# _196, _34, tmp339
	vinsertf64x2	$0x1, %xmm2, %ymm0, %ymm0	# tmp339, tmp340, _168
	vcvtpd2psy	%ymm0, %xmm0	# _168, vect__142.194_167
# is.cc:245:         result.outer[c] = sum_outer / n_outer;
	vmovups	%xmm0, 16(%r13)	# vect__142.194_167, MEM <vector(4) float> [(float *)&<retval> + 16B]
# is.cc:248:     std::free(sum);
	vzeroupper
	call	free@PLT	#
# is.cc:250: }
	leaq	-40(%rbp), %rsp	#,
	movq	%r13, %rax	# .result_ptr,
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
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC1:
	.long	0
	.long	2146435072
	.align 8
.LC3:
	.long	0
	.long	-1074790400
	.align 8
.LC4:
	.long	0
	.long	1072693248
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC5:
	.long	8
	.long	0
	.long	0
	.long	0
	.ident	"GCC: (GNU) 15.2.0"
	.section	.note.GNU-stack,"",@progbits
