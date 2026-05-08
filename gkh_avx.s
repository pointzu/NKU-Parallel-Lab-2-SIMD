	.file	"gkh.cpp"
	.text
	.p2align 4,,15
	.def	_ZN12_GLOBAL__N_1L15apply_left_rowsER6Matrixiidd;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZN12_GLOBAL__N_1L15apply_left_rowsER6Matrixiidd
_ZN12_GLOBAL__N_1L15apply_left_rowsER6Matrixiidd:
.LFB8395:
	subq	$72, %rsp
	.seh_stackalloc	72
	vmovaps	%xmm6, (%rsp)
	.seh_savexmm	%xmm6, 0
	vmovaps	%xmm7, 16(%rsp)
	.seh_savexmm	%xmm7, 16
	vmovaps	%xmm8, 32(%rsp)
	.seh_savexmm	%xmm8, 32
	vmovaps	%xmm9, 48(%rsp)
	.seh_savexmm	%xmm9, 48
	.seh_endprologue
	movl	4(%rcx), %r9d
	movq	8(%rcx), %rax
	vmovsd	112(%rsp), %xmm5
	imull	%r9d, %edx
	vmovddup	%xmm3, %xmm4
	vmovddup	%xmm5, %xmm8
	vmovapd	%xmm5, %xmm6
	imull	%r9d, %r8d
	cmpl	$3, %r9d
	vxorpd	.LC0(%rip), %xmm6, %xmm6
	vinsertf128	$1, %xmm4, %ymm4, %ymm4
	vmovddup	%xmm6, %xmm9
	vinsertf128	$1, %xmm8, %ymm8, %ymm8
	vinsertf128	$1, %xmm9, %ymm9, %ymm9
	movslq	%edx, %rdx
	leaq	(%rax,%rdx,8), %rcx
	movslq	%r8d, %r8
	leaq	(%rax,%r8,8), %r8
	jle	.L13
	leal	-4(%r9), %r11d
	movq	%rcx, %rax
	movq	%r8, %rdx
	shrl	$2, %r11d
	movl	%r11d, %r10d
	salq	$5, %r10
	leaq	32(%rcx,%r10), %r10
	.p2align 4,,10
.L5:
	vmovupd	(%rax), %ymm1
	addq	$32, %rax
	addq	$32, %rdx
	vmovupd	-32(%rdx), %ymm0
	vmulpd	%ymm4, %ymm1, %ymm7
	vmulpd	%ymm9, %ymm1, %ymm1
	vmulpd	%ymm8, %ymm0, %ymm2
	vaddpd	%ymm7, %ymm2, %ymm2
	vmulpd	%ymm4, %ymm0, %ymm0
	vaddpd	%ymm1, %ymm0, %ymm0
	vmovupd	%ymm2, -32(%rax)
	vmovupd	%ymm0, -32(%rdx)
	cmpq	%rax, %r10
	jne	.L5
	leal	4(,%r11,4), %eax
.L6:
	cmpl	%eax, %r9d
	jle	.L11
	cltq
.L7:
	vmovsd	(%rcx,%rax,8), %xmm0
	vmovsd	(%r8,%rax,8), %xmm1
	vmulsd	%xmm0, %xmm3, %xmm2
	vmulsd	%xmm1, %xmm5, %xmm4
	vmulsd	%xmm0, %xmm6, %xmm0
	vmulsd	%xmm1, %xmm3, %xmm1
	vaddsd	%xmm4, %xmm2, %xmm2
	vaddsd	%xmm1, %xmm0, %xmm0
	vmovsd	%xmm2, (%rcx,%rax,8)
	vmovsd	%xmm0, (%r8,%rax,8)
	addq	$1, %rax
	cmpl	%eax, %r9d
	jg	.L7
.L11:
	vzeroupper
	vmovaps	(%rsp), %xmm6
	vmovaps	16(%rsp), %xmm7
	vmovaps	32(%rsp), %xmm8
	vmovaps	48(%rsp), %xmm9
	addq	$72, %rsp
	ret
	.p2align 4,,10
.L13:
	xorl	%eax, %eax
	jmp	.L6
	.seh_endproc
	.p2align 4,,15
	.def	_ZN12_GLOBAL__N_1L16apply_right_colsER6Matrixiidd;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZN12_GLOBAL__N_1L16apply_right_colsER6Matrixiidd
_ZN12_GLOBAL__N_1L16apply_right_colsER6Matrixiidd:
.LFB8396:
	.seh_endprologue
	movl	(%rcx), %r10d
	vmovsd	40(%rsp), %xmm4
	testl	%r10d, %r10d
	jle	.L18
	movslq	4(%rcx), %r9
	movslq	%edx, %rdx
	movslq	%r8d, %r8
	movq	8(%rcx), %rax
	subq	%rdx, %r8
	xorl	%ecx, %ecx
	salq	$3, %r9
	leaq	(%rax,%rdx,8), %rax
	.p2align 4,,10
.L16:
	vmovsd	(%rax), %xmm0
	addl	$1, %ecx
	vmovsd	(%rax,%r8,8), %xmm1
	vmulsd	%xmm3, %xmm0, %xmm2
	vmulsd	%xmm4, %xmm1, %xmm5
	vmulsd	%xmm4, %xmm0, %xmm0
	vmulsd	%xmm3, %xmm1, %xmm1
	vsubsd	%xmm5, %xmm2, %xmm2
	vaddsd	%xmm1, %xmm0, %xmm0
	vmovsd	%xmm2, (%rax)
	vmovsd	%xmm0, (%rax,%r8,8)
	addq	%r9, %rax
	cmpl	%r10d, %ecx
	jne	.L16
.L18:
	ret
	.seh_endproc
	.p2align 4,,15
	.def	_ZN12_GLOBAL__N_1L18cleanup_bidiagonalER6Matrixd;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZN12_GLOBAL__N_1L18cleanup_bidiagonalER6Matrixd
_ZN12_GLOBAL__N_1L18cleanup_bidiagonalER6Matrixd:
.LFB8399:
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	.seh_endprologue
	movl	(%rcx), %esi
	testl	%esi, %esi
	jle	.L29
	movl	4(%rcx), %r9d
	xorl	%ebx, %ebx
	xorl	%r8d, %r8d
	vmovq	.LC1(%rip), %xmm2
	.p2align 4,,10
.L25:
	leal	1(%r8), %r10d
	testl	%r9d, %r9d
	jle	.L21
	xorl	%eax, %eax
	.p2align 4,,10
.L24:
	cmpl	%r8d, %eax
	je	.L22
	cmpl	%eax, %r10d
	je	.L22
	movq	8(%rcx), %r11
	leal	(%rax,%rbx), %edx
	movslq	%edx, %rdx
	leaq	(%r11,%rdx,8), %rdx
	vmovsd	(%rdx), %xmm0
	vandpd	%xmm2, %xmm0, %xmm0
	vucomisd	%xmm0, %xmm1
	jb	.L22
	movq	$0x000000000, (%rdx)
.L22:
	addl	$1, %eax
	cmpl	%r9d, %eax
	jne	.L24
.L21:
	addl	%r9d, %ebx
	cmpl	%esi, %r10d
	movl	%r10d, %r8d
	jne	.L25
.L29:
	popq	%rbx
	popq	%rsi
	ret
	.seh_endproc
	.p2align 4,,15
	.def	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEENS0_5__ops14_Val_comp_iterIZN12_GLOBAL__N_1L25make_nonnegative_and_sortER6MatrixSB_SB_EUliiE_EEEvT_T0_;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEENS0_5__ops14_Val_comp_iterIZN12_GLOBAL__N_1L25make_nonnegative_and_sortER6MatrixSB_SB_EUliiE_EEEvT_T0_
_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEENS0_5__ops14_Val_comp_iterIZN12_GLOBAL__N_1L25make_nonnegative_and_sortER6MatrixSB_SB_EUliiE_EEEvT_T0_:
.LFB9112:
	pushq	%rbx
	.seh_pushreg	%rbx
	.seh_endprologue
	movl	(%rcx), %r10d
	movl	-4(%rcx), %r8d
	movl	4(%rdx), %eax
	movq	8(%rdx), %r11
	leaq	-4(%rcx), %r9
	movl	%r10d, %ebx
	imull	%eax, %ebx
	imull	%r8d, %eax
	addl	%r10d, %ebx
	addl	%r8d, %eax
	movslq	%ebx, %rbx
	cltq
	vmovsd	(%r11,%rbx,8), %xmm0
	vucomisd	(%r11,%rax,8), %xmm0
	ja	.L33
	jmp	.L39
	.p2align 4,,10
.L35:
	movq	%rbx, %r9
.L33:
	movl	%r8d, 4(%r9)
	movl	-4(%r9), %r8d
	leaq	-4(%r9), %rbx
	movl	%r10d, %ecx
	movl	4(%rdx), %eax
	imull	%eax, %ecx
	imull	%r8d, %eax
	addl	%r10d, %ecx
	addl	%r8d, %eax
	movslq	%ecx, %rcx
	cltq
	vmovsd	(%r11,%rcx,8), %xmm0
	vucomisd	(%r11,%rax,8), %xmm0
	ja	.L35
	movl	%r10d, (%r9)
	popq	%rbx
	ret
	.p2align 4,,10
.L39:
	movq	%rcx, %r9
	movl	%r10d, (%r9)
	popq	%rbx
	ret
	.seh_endproc
	.p2align 4,,15
	.def	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEExiNS0_5__ops15_Iter_comp_iterIZN12_GLOBAL__N_1L25make_nonnegative_and_sortER6MatrixSB_SB_EUliiE_EEEvT_T0_SF_T1_T2_;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEExiNS0_5__ops15_Iter_comp_iterIZN12_GLOBAL__N_1L25make_nonnegative_and_sortER6MatrixSB_SB_EUliiE_EEEvT_T0_SF_T1_T2_
_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEExiNS0_5__ops15_Iter_comp_iterIZN12_GLOBAL__N_1L25make_nonnegative_and_sortER6MatrixSB_SB_EUliiE_EEEvT_T0_SF_T1_T2_:
.LFB9161:
	pushq	%r15
	.seh_pushreg	%r15
	pushq	%r14
	.seh_pushreg	%r14
	pushq	%r13
	.seh_pushreg	%r13
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$24, %rsp
	.seh_stackalloc	24
	.seh_endprologue
	movq	128(%rsp), %r14
	movq	%r8, %rax
	movq	%r8, 112(%rsp)
	subq	$1, %rax
	movq	%rax, %r15
	shrq	$63, %r15
	addq	%rax, %r15
	movq	%r8, %rax
	sarq	%r15
	andl	$1, %eax
	cmpq	%r15, %rdx
	movq	%rax, 8(%rsp)
	jge	.L41
	movq	8(%r14), %rdi
	movq	%rdx, %rsi
	.p2align 4,,10
.L43:
	leaq	1(%rsi), %rax
	leaq	(%rax,%rax), %r12
	leaq	-1(%r12), %r10
	leaq	(%rcx,%r10,4), %rbx
	leaq	(%rcx,%rax,8), %r13
	movl	4(%r14), %eax
	movl	(%rbx), %r8d
	movl	0(%r13), %ebp
	movl	%eax, %r11d
	imull	%r8d, %eax
	imull	%ebp, %r11d
	addl	%r8d, %eax
	addl	%ebp, %r11d
	cltq
	movslq	%r11d, %r11
	vmovsd	(%rdi,%r11,8), %xmm0
	vucomisd	(%rdi,%rax,8), %xmm0
	cmovbe	%r12, %r10
	cmovbe	%ebp, %r8d
	cmovbe	%r13, %rbx
	cmpq	%r15, %r10
	movl	%r8d, (%rcx,%rsi,4)
	movq	%r10, %rsi
	jl	.L43
	cmpq	$0, 8(%rsp)
	jne	.L44
.L51:
	movq	112(%rsp), %rax
	subq	$2, %rax
	movq	%rax, %r8
	shrq	$63, %r8
	addq	%rax, %r8
	sarq	%r8
	cmpq	%r10, %r8
	je	.L45
	leaq	(%rcx,%r10,4), %rbx
.L44:
	leaq	-1(%r10), %rax
	movq	%rax, %r11
	shrq	$63, %r11
	addq	%rax, %r11
	sarq	%r11
	cmpq	%rdx, %r10
	jle	.L46
	movl	4(%r14), %eax
	movl	(%rcx,%r11,4), %edi
	movq	8(%r14), %rsi
	movl	%eax, %r8d
	imull	%edi, %r8d
	jmp	.L59
	.p2align 4,,10
.L60:
	leaq	-1(%r11), %rax
	movl	%edi, (%rcx,%r10,4)
	leaq	(%rcx,%r11,4), %rbx
	movq	%rax, %r8
	shrq	$63, %r8
	addq	%rax, %r8
	sarq	%r8
	cmpq	%r11, %rdx
	jge	.L46
	movl	(%rcx,%r8,4), %edi
	movq	%r11, %r10
	movq	%r8, %r11
	movl	4(%r14), %eax
	movl	%edi, %r8d
	imull	%eax, %r8d
.L59:
	imull	%r9d, %eax
	addl	%edi, %r8d
	movslq	%r8d, %r8
	vmovsd	(%rsi,%r8,8), %xmm0
	addl	%r9d, %eax
	cltq
	vucomisd	(%rsi,%rax,8), %xmm0
	ja	.L60
.L46:
	movl	%r9d, (%rbx)
	addq	$24, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
	.p2align 4,,10
.L45:
	leaq	1(%r10,%r10), %rax
	leaq	(%rcx,%rax,4), %rbx
	movl	(%rbx), %r8d
	movl	%r8d, (%rcx,%r10,4)
	movq	%rax, %r10
	jmp	.L44
	.p2align 4,,10
.L41:
	cmpq	$0, 8(%rsp)
	movq	%rdx, %r10
	je	.L51
	leaq	(%rcx,%rdx,4), %rbx
	jmp	.L46
	.seh_endproc
	.p2align 4,,15
	.def	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEExNS0_5__ops15_Iter_comp_iterIZN12_GLOBAL__N_1L25make_nonnegative_and_sortER6MatrixSB_SB_EUliiE_EEEvT_SE_T0_T1_;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEExNS0_5__ops15_Iter_comp_iterIZN12_GLOBAL__N_1L25make_nonnegative_and_sortER6MatrixSB_SB_EUliiE_EEEvT_SE_T0_T1_
_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEExNS0_5__ops15_Iter_comp_iterIZN12_GLOBAL__N_1L25make_nonnegative_and_sortER6MatrixSB_SB_EUliiE_EEEvT_SE_T0_T1_:
.LFB8959:
	pushq	%r13
	.seh_pushreg	%r13
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$56, %rsp
	.seh_stackalloc	56
	.seh_endprologue
	movq	%r8, %r13
	movq	%rdx, %r8
	movq	%rcx, %rbp
	subq	%rcx, %r8
	movq	%rdx, %rsi
	movq	%r9, %r12
	cmpq	$64, %r8
	movq	%rdx, %rbx
	jle	.L104
	leaq	4(%rcx), %rdi
	testq	%r13, %r13
	je	.L63
.L65:
	subq	%rbp, %rbx
	movl	4(%rbp), %ecx
	subq	$1, %r13
	sarq	$2, %rbx
	movq	8(%r12), %r10
	movq	%rbx, %rax
	movl	0(%rbp), %r11d
	shrq	$63, %rax
	addq	%rax, %rbx
	movl	4(%r12), %eax
	movl	%ecx, %r8d
	sarq	%rbx
	leaq	0(%rbp,%rbx,4), %rbx
	movl	(%rbx), %r9d
	imull	%eax, %r8d
	addl	%ecx, %r8d
	movslq	%r8d, %r8
	vmovsd	(%r10,%r8,8), %xmm1
	movl	%r9d, %r8d
	imull	%eax, %r8d
	addl	%r9d, %r8d
	movslq	%r8d, %r8
	vmovsd	(%r10,%r8,8), %xmm0
	movl	-4(%rdx), %r8d
	imull	%r8d, %eax
	addl	%r8d, %eax
	vucomisd	%xmm0, %xmm1
	cltq
	vmovsd	(%r10,%rax,8), %xmm2
	jbe	.L99
	vucomisd	%xmm2, %xmm0
	ja	.L103
	vucomisd	%xmm2, %xmm1
	ja	.L105
.L106:
	movl	%ecx, 0(%rbp)
	movl	%r11d, 4(%rbp)
	movl	-4(%rdx), %r8d
.L74:
	movl	4(%r12), %r9d
	movl	%ecx, %eax
	movq	%rdi, %rbx
	imull	%r9d, %eax
	addl	%ecx, %eax
	movq	%rdx, %rcx
	cltq
	vmovsd	(%r10,%rax,8), %xmm0
	movl	%r8d, %eax
	imull	%r9d, %eax
	addl	%r8d, %eax
	cltq
	vmovsd	(%r10,%rax,8), %xmm2
	.p2align 4,,10
.L81:
	movl	%r11d, %eax
	movq	%rbx, %rsi
	imull	%r9d, %eax
	addl	%r11d, %eax
	cltq
	vmovsd	(%r10,%rax,8), %xmm1
	vucomisd	%xmm0, %xmm1
	ja	.L82
	subq	$4, %rcx
	vucomisd	%xmm2, %xmm0
	jbe	.L83
	.p2align 4,,10
.L85:
	subq	$4, %rcx
	movl	(%rcx), %r8d
	movl	%r8d, %eax
	imull	%r9d, %eax
	addl	%r8d, %eax
	cltq
	vucomisd	(%r10,%rax,8), %xmm0
	ja	.L85
.L83:
	cmpq	%rbx, %rcx
	jbe	.L107
	movl	%r8d, (%rbx)
	movl	-4(%rcx), %r8d
	movl	%r11d, (%rcx)
	movl	4(%r12), %r9d
	movl	0(%rbp), %r11d
	movl	%r9d, %eax
	imull	%r11d, %eax
	addl	%r11d, %eax
	cltq
	vmovsd	(%r10,%rax,8), %xmm0
	movl	%r8d, %eax
	imull	%r9d, %eax
	addl	%r8d, %eax
	cltq
	vmovsd	(%r10,%rax,8), %xmm2
.L82:
	movl	4(%rbx), %r11d
	addq	$4, %rbx
	jmp	.L81
	.p2align 4,,10
.L99:
	vucomisd	%xmm2, %xmm1
	ja	.L106
	vucomisd	%xmm2, %xmm0
	jbe	.L103
.L105:
	movl	%r8d, 0(%rbp)
	movl	%r11d, %r8d
	movl	%r11d, -4(%rdx)
	movl	0(%rbp), %ecx
	movl	4(%rbp), %r11d
	jmp	.L74
	.p2align 4,,10
.L107:
	movq	%r13, %r8
	movq	%r12, %r9
	movq	%rbx, %rcx
	call	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEExNS0_5__ops15_Iter_comp_iterIZN12_GLOBAL__N_1L25make_nonnegative_and_sortER6MatrixSB_SB_EUliiE_EEEvT_SE_T0_T1_
	movq	%rbx, %r8
	subq	%rbp, %r8
	cmpq	$64, %r8
	jle	.L104
	testq	%r13, %r13
	movq	%rbx, %rdx
	jne	.L65
.L63:
	movq	%r8, %rbx
	sarq	$2, %rbx
	leaq	-2(%rbx), %rdi
	sarq	%rdi
	jmp	.L67
	.p2align 4,,10
.L108:
	subq	$1, %rdi
.L67:
	movl	0(%rbp,%rdi,4), %r9d
	movq	%rbx, %r8
	movq	%r12, 32(%rsp)
	movq	%rdi, %rdx
	movq	%rbp, %rcx
	call	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEExiNS0_5__ops15_Iter_comp_iterIZN12_GLOBAL__N_1L25make_nonnegative_and_sortER6MatrixSB_SB_EUliiE_EEEvT_T0_SF_T1_T2_
	testq	%rdi, %rdi
	jne	.L108
	subq	$4, %rsi
	.p2align 4,,10
.L68:
	movl	0(%rbp), %eax
	movq	%rsi, %rbx
	xorl	%edx, %edx
	movq	%rbp, %rcx
	movl	(%rsi), %r9d
	subq	%rbp, %rbx
	subq	$4, %rsi
	movq	%rbx, %r8
	sarq	$2, %r8
	movl	%eax, 4(%rsi)
	movq	%r12, 32(%rsp)
	call	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEExiNS0_5__ops15_Iter_comp_iterIZN12_GLOBAL__N_1L25make_nonnegative_and_sortER6MatrixSB_SB_EUliiE_EEEvT_T0_SF_T1_T2_
	cmpq	$4, %rbx
	jg	.L68
.L104:
	addq	$56, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
.L103:
	movl	%r9d, 0(%rbp)
	movl	%r11d, (%rbx)
	movl	-4(%rdx), %r8d
	movl	0(%rbp), %ecx
	movl	4(%rbp), %r11d
	jmp	.L74
	.seh_endproc
	.p2align 4,,15
	.def	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEENS0_5__ops15_Iter_comp_iterIZN12_GLOBAL__N_1L25make_nonnegative_and_sortER6MatrixSB_SB_EUliiE_EEEvT_SE_T0_;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEENS0_5__ops15_Iter_comp_iterIZN12_GLOBAL__N_1L25make_nonnegative_and_sortER6MatrixSB_SB_EUliiE_EEEvT_SE_T0_
_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEENS0_5__ops15_Iter_comp_iterIZN12_GLOBAL__N_1L25make_nonnegative_and_sortER6MatrixSB_SB_EUliiE_EEEvT_SE_T0_:
.LFB9045:
	pushq	%r13
	.seh_pushreg	%r13
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$40, %rsp
	.seh_stackalloc	40
	.seh_endprologue
	cmpq	%rcx, %rdx
	movq	%rcx, %r12
	movq	%r8, %r13
	je	.L119
	leaq	4(%rcx), %rdi
	cmpq	%rdx, %rdi
	je	.L119
	movq	%rdi, %rbx
	movq	%rdx, %rsi
	jmp	.L115
	.p2align 4,,10
.L120:
	cmpq	%rbx, %r12
	je	.L113
	movq	%rbx, %r8
	movq	%rdi, %rcx
	movq	%r12, %rdx
	subq	%r12, %r8
	call	memmove
.L113:
	addq	$4, %rbx
	movl	%ebp, (%r12)
	cmpq	%rbx, %rsi
	je	.L119
.L115:
	movl	(%rbx), %ebp
	movl	(%r12), %r8d
	movl	4(%r13), %eax
	movq	8(%r13), %rdx
	movl	%ebp, %ecx
	imull	%eax, %ecx
	imull	%r8d, %eax
	addl	%ebp, %ecx
	addl	%r8d, %eax
	movslq	%ecx, %rcx
	cltq
	vmovsd	(%rdx,%rcx,8), %xmm0
	vucomisd	(%rdx,%rax,8), %xmm0
	ja	.L120
	movq	%rbx, %rcx
	movq	%r13, %rdx
	addq	$4, %rbx
	call	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEENS0_5__ops14_Val_comp_iterIZN12_GLOBAL__N_1L25make_nonnegative_and_sortER6MatrixSB_SB_EUliiE_EEEvT_T0_
	cmpq	%rbx, %rsi
	jne	.L115
.L119:
	addq	$40, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.seh_endproc
	.p2align 4,,15
	.def	__tcf_0;	.scl	3;	.type	32;	.endef
	.seh_proc	__tcf_0
__tcf_0:
.LFB9180:
	.seh_endprologue
	leaq	_ZStL8__ioinit(%rip), %rcx
	jmp	_ZNSt8ios_base4InitD1Ev
	.seh_endproc
	.section	.text$_ZNSt6vectorIdSaIdEEaSERKS1_,"x"
	.linkonce discard
	.align 2
	.p2align 4,,15
	.globl	_ZNSt6vectorIdSaIdEEaSERKS1_
	.def	_ZNSt6vectorIdSaIdEEaSERKS1_;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZNSt6vectorIdSaIdEEaSERKS1_
_ZNSt6vectorIdSaIdEEaSERKS1_:
.LFB8696:
	pushq	%r13
	.seh_pushreg	%r13
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$40, %rsp
	.seh_stackalloc	40
	.seh_endprologue
	cmpq	%rcx, %rdx
	movq	%rcx, %rbx
	movq	%rdx, %rdi
	je	.L138
	movq	8(%rdx), %r13
	movq	(%rdx), %r12
	movq	(%rcx), %rbp
	movq	16(%rcx), %r9
	movq	%r13, %rsi
	subq	%r12, %rsi
	movq	%rsi, %rax
	subq	%rbp, %r9
	sarq	$3, %rax
	sarq	$3, %r9
	cmpq	%rax, %r9
	jb	.L140
	movq	8(%rcx), %rcx
	movq	%rcx, %r8
	subq	%rbp, %r8
	movq	%r8, %rdx
	sarq	$3, %rdx
	cmpq	%rdx, %rax
	ja	.L131
	cmpq	%r12, %r13
	jne	.L132
.L139:
	addq	%rbp, %rsi
.L130:
	movq	%rsi, 8(%rbx)
.L138:
	movq	%rbx, %rax
	addq	$40, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.p2align 4,,10
.L140:
	xorl	%edi, %edi
	testq	%rax, %rax
	je	.L126
	movabsq	$2305843009213693951, %rdx
	cmpq	%rdx, %rax
	ja	.L141
	movq	%rsi, %rcx
	call	_Znwy
	movq	(%rbx), %rbp
	movq	%rax, %rdi
.L126:
	cmpq	%r12, %r13
	je	.L128
	movq	%rsi, %r8
	movq	%r12, %rdx
	movq	%rdi, %rcx
	call	memmove
.L128:
	testq	%rbp, %rbp
	je	.L129
	movq	%rbp, %rcx
	call	_ZdlPv
.L129:
	addq	%rdi, %rsi
	movq	%rdi, (%rbx)
	movq	%rsi, 16(%rbx)
	jmp	.L130
	.p2align 4,,10
.L131:
	leaq	(%r12,%r8), %rdx
	cmpq	%rdx, %r12
	jne	.L142
	cmpq	%rdx, %r13
	je	.L139
.L134:
	movq	%r13, %r8
	subq	%rdx, %r8
	call	memmove
	addq	(%rbx), %rsi
	jmp	.L130
	.p2align 4,,10
.L132:
	movq	%rsi, %r8
	movq	%r12, %rdx
	movq	%rbp, %rcx
	call	memmove
	addq	(%rbx), %rsi
	jmp	.L130
	.p2align 4,,10
.L142:
	movq	%rbp, %rcx
	movq	%r12, %rdx
	call	memmove
	movq	8(%rbx), %rcx
	movq	(%rbx), %rbp
	movq	8(%rdi), %r13
	movq	%rcx, %rdx
	subq	%rbp, %rdx
	addq	(%rdi), %rdx
	cmpq	%rdx, %r13
	je	.L139
	jmp	.L134
.L141:
	call	_ZSt17__throw_bad_allocv
	nop
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC5:
	.ascii "gkh_svd_from_bidiagonal_v2: requires m >= n\0"
	.align 8
.LC6:
	.ascii "gkh_svd_from_bidiagonal_v2: U must be m x m\0"
	.align 8
.LC7:
	.ascii "gkh_svd_from_bidiagonal_v2: V must be n x n\0"
	.text
	.p2align 4,,15
	.globl	_Z23gkh_svd_from_bidiagonalR6MatrixS0_S0_id
	.def	_Z23gkh_svd_from_bidiagonalR6MatrixS0_S0_id;	.scl	2;	.type	32;	.endef
	.seh_proc	_Z23gkh_svd_from_bidiagonalR6MatrixS0_S0_id
_Z23gkh_svd_from_bidiagonalR6MatrixS0_S0_id:
.LFB8410:
	pushq	%r15
	.seh_pushreg	%r15
	pushq	%r14
	.seh_pushreg	%r14
	pushq	%r13
	.seh_pushreg	%r13
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$392, %rsp
	.seh_stackalloc	392
	vmovaps	%xmm6, 224(%rsp)
	.seh_savexmm	%xmm6, 224
	vmovaps	%xmm7, 240(%rsp)
	.seh_savexmm	%xmm7, 240
	vmovaps	%xmm8, 256(%rsp)
	.seh_savexmm	%xmm8, 256
	vmovaps	%xmm9, 272(%rsp)
	.seh_savexmm	%xmm9, 272
	vmovaps	%xmm10, 288(%rsp)
	.seh_savexmm	%xmm10, 288
	vmovaps	%xmm11, 304(%rsp)
	.seh_savexmm	%xmm11, 304
	vmovaps	%xmm12, 320(%rsp)
	.seh_savexmm	%xmm12, 320
	vmovaps	%xmm13, 336(%rsp)
	.seh_savexmm	%xmm13, 336
	vmovaps	%xmm14, 352(%rsp)
	.seh_savexmm	%xmm14, 352
	vmovaps	%xmm15, 368(%rsp)
	.seh_savexmm	%xmm15, 368
	.seh_endprologue
	movl	(%rdx), %eax
	movl	4(%rdx), %r12d
	vmovsd	496(%rsp), %xmm6
	movq	%rcx, 464(%rsp)
	movq	%rdx, %rbx
	cmpl	%r12d, %eax
	movq	%r8, 480(%rsp)
	movl	%r9d, 488(%rsp)
	jl	.L364
	movq	464(%rsp), %rsi
	cmpl	(%rsi), %eax
	jne	.L145
	cmpl	4(%rsi), %eax
	jne	.L145
	movq	480(%rsp), %rax
	cmpl	%r12d, (%rax)
	jne	.L148
	movq	480(%rsp), %rax
	cmpl	4(%rax), %r12d
	jne	.L148
	leal	-1(%r12), %eax
	movl	%eax, 56(%rsp)
	movl	488(%rsp), %eax
	testl	%eax, %eax
	jle	.L151
	vmovq	.LC0(%rip), %xmm9
	movl	$0, 68(%rsp)
	vmovsd	.LC8(%rip), %xmm8
	vmovapd	%xmm9, %xmm7
	.p2align 4,,10
.L266:
	vmovapd	%xmm6, %xmm1
	movq	%rbx, %rcx
	call	_ZN12_GLOBAL__N_1L18cleanup_bidiagonalER6Matrixd
	movl	4(%rbx), %esi
	vmulsd	%xmm8, %xmm6, %xmm12
	cmpl	$1, %esi
	jle	.L152
	leal	-1(%rsi), %edi
	xorl	%r13d, %r13d
	vxorpd	%xmm13, %xmm13, %xmm13
	vmovq	.LC1(%rip), %xmm15
	vmovq	.LC0(%rip), %xmm14
	jmp	.L153
	.p2align 4,,10
.L155:
	cmpl	%r15d, %edi
	je	.L152
	movl	4(%rbx), %esi
	movl	%r15d, %r13d
.L153:
	movq	8(%rbx), %rcx
	leal	1(%r13), %ebp
	movl	%r13d, %eax
	imull	%esi, %eax
	movl	%ebp, %r15d
	leal	(%rax,%r13), %edx
	movslq	%edx, %rdx
	vmovsd	(%rcx,%rdx,8), %xmm10
	vmovapd	%xmm10, %xmm0
	vandpd	%xmm15, %xmm0, %xmm0
	vucomisd	%xmm0, %xmm6
	jb	.L155
	addl	%ebp, %eax
	cltq
	vmovsd	(%rcx,%rax,8), %xmm11
	vmovapd	%xmm11, %xmm0
	vandpd	%xmm15, %xmm0, %xmm0
	vucomisd	%xmm12, %xmm0
	jbe	.L155
	subl	$1, %esi
	cmpl	%r13d, %esi
	jle	.L155
	vucomisd	%xmm0, %xmm6
	jnb	.L155
	movl	%edi, 72(%rsp)
	movl	(%rbx), %r14d
	movq	480(%rsp), %rdi
	jmp	.L158
	.p2align 4,,10
.L292:
	vxorpd	%xmm14, %xmm11, %xmm11
	vdivsd	%xmm0, %xmm10, %xmm10
	vdivsd	%xmm0, %xmm11, %xmm11
.L160:
	vmovsd	%xmm11, 32(%rsp)
	vmovapd	%xmm10, %xmm3
	movl	%ebp, %r8d
	movl	%r13d, %edx
	movq	%rbx, %rcx
	call	_ZN12_GLOBAL__N_1L16apply_right_colsER6Matrixiidd
	movl	%ebp, %r8d
	movl	%r13d, %edx
	movq	%rdi, %rcx
	vmovsd	%xmm11, 32(%rsp)
	call	_ZN12_GLOBAL__N_1L16apply_right_colsER6Matrixiidd
	cmpl	%ebp, %r14d
	jg	.L365
	cmpl	%esi, %ebp
	je	.L159
.L374:
	movl	4(%rbx), %eax
	leal	1(%rbp), %ecx
	movl	%ebp, %r13d
	movq	8(%rbx), %r8
	imull	%ebp, %eax
	leal	(%rcx,%rax), %edx
	addl	%ebp, %eax
	movl	%ecx, %ebp
	movslq	%edx, %rdx
	cltq
	vmovsd	(%r8,%rdx,8), %xmm11
	vmovsd	(%r8,%rax,8), %xmm10
.L158:
	vmovapd	%xmm11, %xmm1
	vmovapd	%xmm10, %xmm0
	call	hypot
	vucomisd	%xmm13, %xmm0
	jp	.L292
	jne	.L292
	movq	.LC3(%rip), %rax
	vmovapd	%xmm13, %xmm11
	vmovq	%rax, %xmm10
	jmp	.L160
	.p2align 4,,10
.L152:
	vmovq	.LC1(%rip), %xmm2
	xorl	%ecx, %ecx
	vmovsd	.LC3(%rip), %xmm3
.L154:
	cmpl	56(%rsp), %ecx
	jge	.L165
.L366:
	movl	4(%rbx), %eax
	movl	%ecx, %r8d
	movq	8(%rbx), %rdx
	imull	%eax, %r8d
	leal	(%rcx,%r8), %r9d
	addl	%r8d, %eax
	addl	$1, %ecx
	addl	%ecx, %eax
	movslq	%r9d, %r9
	cltq
	vmovsd	(%rdx,%r9,8), %xmm1
	vmovsd	(%rdx,%rax,8), %xmm0
	leal	(%r8,%rcx), %r9d
	vandpd	%xmm2, %xmm1, %xmm1
	movslq	%r9d, %r9
	vandpd	%xmm2, %xmm0, %xmm0
	vaddsd	%xmm1, %xmm0, %xmm0
	leaq	(%rdx,%r9,8), %r9
	vmovsd	(%r9), %xmm1
	vaddsd	%xmm3, %xmm0, %xmm0
	vandpd	%xmm2, %xmm1, %xmm1
	vmulsd	%xmm6, %xmm0, %xmm0
	vucomisd	%xmm1, %xmm0
	jb	.L154
	cmpl	56(%rsp), %ecx
	movq	$0x000000000, (%r9)
	jl	.L366
.L165:
	testl	%r12d, %r12d
	jle	.L168
	vmovq	.LC1(%rip), %xmm11
	xorl	%r13d, %r13d
	xorl	%r9d, %r9d
	xorl	%ebp, %ebp
	xorl	%edi, %edi
	vxorpd	%xmm10, %xmm10, %xmm10
	.p2align 4,,10
.L185:
	cmpl	56(%rsp), %edi
	jge	.L350
	movl	4(%rbx), %r10d
	leal	1(%rdi), %eax
	movq	8(%rbx), %rcx
	movl	%r10d, %edx
	imull	%edi, %edx
	leal	(%rdx,%rax), %r8d
	movslq	%r8d, %r8
	vmovsd	(%rcx,%r8,8), %xmm0
	vandpd	%xmm11, %xmm0, %xmm0
	vucomisd	%xmm10, %xmm0
	jbe	.L350
	addl	%r10d, %edx
	cltq
	movslq	%r10d, %r8
	leaq	8(,%r8,8), %r8
	movslq	%edx, %rdx
	leaq	1(%rax,%rdx), %rdx
	leaq	(%rcx,%rdx,8), %rdx
	leal	-2(%r12), %ecx
	subl	%edi, %ecx
	addq	%rax, %rcx
	jmp	.L171
	.p2align 4,,10
.L173:
	vmovsd	(%rdx), %xmm0
	addq	$1, %rax
	addq	%r8, %rdx
	vandpd	%xmm11, %xmm0, %xmm0
	vucomisd	%xmm10, %xmm0
	jbe	.L169
.L171:
	cmpq	%rax, %rcx
	movl	%eax, %esi
	jne	.L173
.L169:
	cmpq	%r9, %r13
	je	.L174
	testq	%r9, %r9
	je	.L175
	movl	%edi, (%r9)
	movl	%esi, 4(%r9)
.L175:
	addq	$8, %r9
.L176:
	leal	1(%rsi), %edi
	cmpl	%edi, %r12d
	jg	.L185
	cmpq	%r9, %rbp
	je	.L188
	movl	0(%rbp), %eax
	cmpl	%eax, 4(%rbp)
	jg	.L189
	leaq	8(%rbp), %rax
	jmp	.L190
	.p2align 4,,10
.L191:
	addq	$8, %rax
	movl	-8(%rax), %edi
	cmpl	%edi, 4(%rdx)
	jg	.L189
.L190:
	cmpq	%r9, %rax
	movq	%rax, %rdx
	jne	.L191
.L264:
	movq	%rbp, %rcx
	call	_ZdlPv
.L168:
	movb	$1, 119(%rsp)
	jmp	.L192
	.p2align 4,,10
.L174:
	movq	%r13, %r14
	subq	%rbp, %r14
	movq	%r14, %rax
	sarq	$3, %rax
	testq	%rax, %rax
	jne	.L367
	movl	$8, %r15d
.L177:
	movq	%r15, %rcx
.LEHB0:
	call	_Znwy
.LEHE0:
	movq	%rax, %r10
.L179:
	movq	%r10, %rax
	addq	%r14, %rax
	je	.L180
	movl	%edi, (%rax)
	movl	%esi, 4(%rax)
.L180:
	leaq	8(%r10,%r14), %r9
	cmpq	%rbp, %r13
	je	.L181
	movq	%r10, %rcx
	movq	%r14, %r8
	movq	%rbp, %rdx
	movq	%r9, 72(%rsp)
	call	memmove
	movq	72(%rsp), %r9
	movq	%rax, %r10
.L182:
	movq	%rbp, %rcx
	movq	%r9, 80(%rsp)
	movq	%r10, 72(%rsp)
	call	_ZdlPv
	movq	80(%rsp), %r9
	movq	72(%rsp), %r10
.L183:
	leaq	(%r10,%r15), %r13
	movq	%r10, %rbp
	jmp	.L176
	.p2align 4,,10
.L189:
	subq	%rbp, %r9
	sarq	$3, %r9
	subl	$1, %r9d
	js	.L207
	movslq	%r9d, %rax
	movl	%r9d, %r9d
	vmovq	.LC0(%rip), %xmm12
	movl	%r12d, 72(%rsp)
	salq	$3, %rax
	salq	$3, %r9
	movq	%rbp, 80(%rsp)
	movq	%rbx, %r12
	leaq	-4(%rbp,%rax), %r15
	vmovq	.LC1(%rip), %xmm13
	vmovapd	%xmm12, %xmm14
	leaq	4(%rbp,%rax), %r13
	subq	%r9, %r15
	jmp	.L208
	.p2align 4,,10
.L193:
	subq	$8, %r13
	cmpq	%r13, %r15
	je	.L368
.L208:
	movl	0(%r13), %r14d
	movl	-4(%r13), %edi
	cmpl	%edi, %r14d
	jle	.L193
	movl	4(%r12), %edx
	leal	-1(%r14), %r9d
	movl	%r9d, %ecx
	movq	8(%r12), %r8
	imull	%edx, %ecx
	leal	(%r9,%rcx), %r10d
	movslq	%r10d, %r10
	vmovsd	(%r8,%r10,8), %xmm0
	leal	(%r14,%rcx), %r10d
	addl	%edx, %ecx
	cmpl	%r9d, %edi
	movslq	%r10d, %r10
	vmovsd	(%r8,%r10,8), %xmm2
	leal	(%r14,%rcx), %r10d
	movslq	%r10d, %r10
	vmovsd	(%r8,%r10,8), %xmm10
	jge	.L274
	leal	(%rdx,%rdx), %r10d
	vxorpd	%xmm11, %xmm11, %xmm11
	subl	%r10d, %ecx
	addl	%r9d, %ecx
	movslq	%ecx, %rcx
	vmovsd	(%r8,%rcx,8), %xmm1
	vmulsd	%xmm1, %xmm1, %xmm1
.L194:
	vmulsd	%xmm0, %xmm0, %xmm3
	vmulsd	%xmm10, %xmm10, %xmm10
	vmulsd	%xmm2, %xmm0, %xmm0
	vmulsd	%xmm2, %xmm2, %xmm2
	vaddsd	%xmm1, %xmm3, %xmm1
	vaddsd	%xmm2, %xmm10, %xmm10
	vaddsd	%xmm10, %xmm1, %xmm15
	vmulsd	.LC9(%rip), %xmm15, %xmm2
	vmulsd	%xmm10, %xmm1, %xmm1
	vmulsd	%xmm15, %xmm2, %xmm3
	vmulsd	%xmm0, %xmm0, %xmm2
	vsubsd	%xmm2, %xmm1, %xmm1
	vxorpd	%xmm2, %xmm2, %xmm2
	vsubsd	%xmm1, %xmm3, %xmm0
	vucomisd	%xmm0, %xmm11
	ja	.L195
	vsqrtsd	%xmm0, %xmm2, %xmm2
	ja	.L369
.L195:
	vmulsd	.LC10(%rip), %xmm15, %xmm0
	imull	%edi, %edx
	leal	1(%rdi), %esi
	leal	(%rdi,%rdx), %ecx
	addl	%esi, %edx
	movslq	%ecx, %rcx
	movslq	%edx, %rdx
	vaddsd	%xmm2, %xmm0, %xmm4
	vsubsd	%xmm2, %xmm0, %xmm0
	vsubsd	%xmm10, %xmm4, %xmm1
	vsubsd	%xmm10, %xmm0, %xmm3
	vandpd	%xmm13, %xmm1, %xmm1
	vandpd	%xmm13, %xmm3, %xmm3
	vcmpnlesd	%xmm3, %xmm1, %xmm3
	vmovsd	(%r8,%rcx,8), %xmm1
	vmulsd	(%r8,%rdx,8), %xmm1, %xmm10
	vmulsd	%xmm1, %xmm1, %xmm15
	vandpd	%xmm3, %xmm0, %xmm0
	vandnpd	%xmm4, %xmm3, %xmm3
	vorpd	%xmm0, %xmm3, %xmm0
	vmovapd	%xmm10, %xmm1
	vsubsd	%xmm0, %xmm15, %xmm15
	vmovapd	%xmm15, %xmm0
	call	hypot
	vucomisd	%xmm11, %xmm0
	jp	.L297
	je	.L276
.L297:
	vxorpd	.LC0(%rip), %xmm10, %xmm10
	vdivsd	%xmm0, %xmm15, %xmm15
	vdivsd	%xmm0, %xmm10, %xmm10
.L198:
	vmovapd	%xmm15, %xmm3
	vmovsd	%xmm10, 32(%rsp)
	movl	%esi, %r8d
	movl	%edi, %edx
	movq	%r12, %rcx
	call	_ZN12_GLOBAL__N_1L16apply_right_colsER6Matrixiidd
	movq	480(%rsp), %rcx
	movl	%esi, %r8d
	movl	%edi, %edx
	vmovsd	%xmm10, 32(%rsp)
	call	_ZN12_GLOBAL__N_1L16apply_right_colsER6Matrixiidd
	movl	4(%r12), %r9d
	movl	%esi, %edx
	movq	8(%r12), %rcx
	imull	%r9d, %edx
	leal	(%rdi,%rdx), %r8d
	subl	%r9d, %edx
	addl	%edi, %edx
	movslq	%r8d, %r8
	movslq	%edx, %rdx
	vmovsd	(%rcx,%r8,8), %xmm15
	vmovsd	(%rcx,%rdx,8), %xmm10
	vmovapd	%xmm15, %xmm1
	vmovapd	%xmm10, %xmm0
	call	hypot
	vucomisd	%xmm11, %xmm0
	jp	.L298
	je	.L277
.L298:
	vdivsd	%xmm0, %xmm10, %xmm10
	vdivsd	%xmm0, %xmm15, %xmm0
	vmovapd	%xmm0, %xmm15
	vxorpd	%xmm14, %xmm15, %xmm15
.L200:
	vmovsd	%xmm0, 32(%rsp)
	vmovapd	%xmm10, %xmm3
	movl	%esi, %r8d
	movl	%edi, %edx
	movq	%r12, %rcx
	call	_ZN12_GLOBAL__N_1L15apply_left_rowsER6Matrixiidd
	movq	464(%rsp), %rcx
	movl	%esi, %r8d
	movl	%edi, %edx
	vmovsd	%xmm15, 32(%rsp)
	call	_ZN12_GLOBAL__N_1L16apply_right_colsER6Matrixiidd
	cmpl	%esi, %r14d
	jle	.L193
	movq	464(%rsp), %rbp
	movq	480(%rsp), %rbx
	jmp	.L206
	.p2align 4,,10
.L299:
	vxorpd	%xmm12, %xmm10, %xmm10
	vdivsd	%xmm0, %xmm15, %xmm15
	vdivsd	%xmm0, %xmm10, %xmm10
.L202:
	vmovapd	%xmm15, %xmm3
	vmovsd	%xmm10, 32(%rsp)
	movl	%edi, %r8d
	movl	%esi, %edx
	movq	%r12, %rcx
	call	_ZN12_GLOBAL__N_1L16apply_right_colsER6Matrixiidd
	movl	%edi, %r8d
	movl	%esi, %edx
	movq	%rbx, %rcx
	vmovsd	%xmm10, 32(%rsp)
	call	_ZN12_GLOBAL__N_1L16apply_right_colsER6Matrixiidd
	movl	4(%r12), %r8d
	movl	%edi, %eax
	movq	8(%r12), %rcx
	imull	%r8d, %eax
	leal	(%rax,%rsi), %edx
	subl	%r8d, %eax
	addl	%esi, %eax
	movslq	%edx, %rdx
	cltq
	vmovsd	(%rcx,%rdx,8), %xmm15
	vmovsd	(%rcx,%rax,8), %xmm10
	vmovapd	%xmm15, %xmm1
	vmovapd	%xmm10, %xmm0
	call	hypot
	vucomisd	%xmm11, %xmm0
	jp	.L300
	je	.L279
.L300:
	vdivsd	%xmm0, %xmm10, %xmm10
	vdivsd	%xmm0, %xmm15, %xmm0
	vmovapd	%xmm0, %xmm15
	vxorpd	%xmm7, %xmm15, %xmm15
.L204:
	movl	%esi, %edx
	vmovsd	%xmm0, 32(%rsp)
	vmovapd	%xmm10, %xmm3
	movl	%edi, %r8d
	movq	%r12, %rcx
	call	_ZN12_GLOBAL__N_1L15apply_left_rowsER6Matrixiidd
	movl	%esi, %edx
	movl	%edi, %r8d
	movq	%rbp, %rcx
	vmovsd	%xmm15, 32(%rsp)
	movl	%edi, %esi
	call	_ZN12_GLOBAL__N_1L16apply_right_colsER6Matrixiidd
	cmpl	%edi, %r14d
	je	.L193
.L206:
	leal	-1(%rsi), %eax
	movq	8(%r12), %rcx
	imull	4(%r12), %eax
	leal	1(%rsi), %edi
	leal	(%rdi,%rax), %edx
	addl	%esi, %eax
	movslq	%edx, %rdx
	cltq
	vmovsd	(%rcx,%rdx,8), %xmm10
	vmovsd	(%rcx,%rax,8), %xmm15
	vmovapd	%xmm10, %xmm1
	vmovapd	%xmm15, %xmm0
	call	hypot
	vucomisd	%xmm11, %xmm0
	jp	.L299
	jne	.L299
	movq	.LC3(%rip), %rax
	vxorpd	%xmm10, %xmm10, %xmm10
	vmovq	%rax, %xmm15
	jmp	.L202
	.p2align 4,,10
.L279:
	vmovsd	.LC4(%rip), %xmm15
	vxorpd	%xmm0, %xmm0, %xmm0
	vmovsd	.LC3(%rip), %xmm10
	jmp	.L204
	.p2align 4,,10
.L368:
	movq	%r12, %rbx
	movq	80(%rsp), %rbp
	movl	72(%rsp), %r12d
.L207:
	movq	%rbp, %rcx
	call	_ZdlPv
	addl	$1, 68(%rsp)
	movl	68(%rsp), %eax
	cmpl	%eax, 488(%rsp)
	jne	.L266
.L151:
	movb	$0, 119(%rsp)
.L192:
	vmovapd	%xmm6, %xmm1
	movq	%rbx, %rcx
	call	_ZN12_GLOBAL__N_1L18cleanup_bidiagonalER6Matrixd
	movl	56(%rsp), %r8d
	movslq	4(%rbx), %rbp
	testl	%r8d, %r8d
	movq	%rbp, %rdi
	jle	.L210
	movq	8(%rbx), %rax
	leaq	8(,%rbp,8), %rcx
	xorl	%edx, %edx
	addq	$8, %rax
	.p2align 4,,10
.L211:
	addl	$1, %edx
	movq	$0x000000000, (%rax)
	addq	%rcx, %rax
	cmpl	%r8d, %edx
	jne	.L211
.L210:
	testl	%edi, %edi
	movl	(%rbx), %r9d
	jle	.L212
	leal	-1(%rdi), %r10d
	movq	8(%rbx), %rcx
	xorl	%r8d, %r8d
	vxorpd	%xmm2, %xmm2, %xmm2
	leaq	8(,%rbp,8), %r11
	addq	$1, %r10
	vmovq	.LC0(%rip), %xmm1
	movq	464(%rsp), %r12
	jmp	.L216
	.p2align 4,,10
.L213:
	addq	$1, %r8
	addq	%r11, %rcx
	cmpq	%r8, %r10
	je	.L212
.L216:
	vmovsd	(%rcx), %xmm0
	vucomisd	%xmm0, %xmm2
	jbe	.L213
	testl	%r9d, %r9d
	vxorpd	%xmm1, %xmm0, %xmm0
	vmovsd	%xmm0, (%rcx)
	jle	.L213
	movslq	4(%r12), %rsi
	xorl	%edx, %edx
	movq	8(%r12), %rax
	salq	$3, %rsi
	leaq	(%rax,%r8,8), %rax
	.p2align 4,,10
.L215:
	vmovsd	(%rax), %xmm0
	addl	$1, %edx
	vxorpd	%xmm1, %xmm0, %xmm0
	vmovsd	%xmm0, (%rax)
	addq	%rsi, %rax
	cmpl	%edx, %r9d
	jne	.L215
	addq	$1, %r8
	addq	%r11, %rcx
	cmpq	%r8, %r10
	jne	.L216
.L212:
	testq	%rbp, %rbp
	je	.L280
	movabsq	$4611686018427387903, %rax
	cmpq	%rax, %rbp
	ja	.L370
	leaq	0(,%rbp,4), %r12
	movq	%r12, %rcx
.LEHB1:
	call	_Znwy
.LEHE1:
	movq	%rax, %rsi
	xorl	%eax, %eax
	.p2align 4,,10
.L219:
	movl	$0, (%rsi,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %rbp
	jne	.L219
	leaq	(%rsi,%r12), %r13
	testl	%edi, %edi
	jle	.L220
	leal	-1(%rdi), %edx
	xorl	%eax, %eax
	addq	$1, %rdx
	.p2align 4,,10
.L223:
	movl	%eax, (%rsi,%rax,4)
	addq	$1, %rax
	cmpq	%rax, %rdx
	jne	.L223
.L220:
	cmpq	%rsi, %r13
	je	.L225
	movq	%r12, %rax
	movl	$63, %r8d
	movq	%rbx, %r9
	sarq	$2, %rax
	movq	%r13, %rdx
	movq	%rsi, %rcx
	bsrq	%rax, %rax
	xorq	$63, %rax
	cltq
	subq	%rax, %r8
	addq	%r8, %r8
	call	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEExNS0_5__ops15_Iter_comp_iterIZN12_GLOBAL__N_1L25make_nonnegative_and_sortER6MatrixSB_SB_EUliiE_EEEvT_SE_T0_T1_
	cmpq	$64, %r12
	jle	.L226
	leaq	64(%rsi), %rbp
	movq	%rbx, %r8
	movq	%rsi, %rcx
	movq	%rbp, %rdx
	call	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEENS0_5__ops15_Iter_comp_iterIZN12_GLOBAL__N_1L25make_nonnegative_and_sortER6MatrixSB_SB_EUliiE_EEEvT_SE_T0_
	cmpq	%rbp, %r13
	je	.L225
	addq	%rsi, %r12
.L227:
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	addq	$4, %rbp
	call	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEENS0_5__ops14_Val_comp_iterIZN12_GLOBAL__N_1L25make_nonnegative_and_sortER6MatrixSB_SB_EUliiE_EEEvT_T0_
	cmpq	%rbp, %r12
	jne	.L227
.L225:
	movq	464(%rsp), %rax
	xorl	%r9d, %r9d
	movq	$0, 136(%rsp)
	movq	$0, 144(%rsp)
	movq	$0, 152(%rsp)
	movl	(%rax), %eax
	movl	%eax, 128(%rsp)
	movq	464(%rsp), %rax
	movl	4(%rax), %eax
	movl	%eax, 132(%rsp)
	movq	464(%rsp), %rax
	addq	$8, %rax
	movq	%rax, 96(%rsp)
	movq	464(%rsp), %rax
	movq	8(%rax), %rdx
	movq	16(%rax), %rax
	movq	%rax, %rbp
	subq	%rdx, %rbp
	movq	%rbp, %rcx
	movq	%rbp, %r12
	sarq	$3, %rcx
	testq	%rcx, %rcx
	je	.L229
	movabsq	$2305843009213693951, %rax
	cmpq	%rax, %rcx
	ja	.L371
	movq	%rbp, %rcx
.LEHB2:
	call	_Znwy
.LEHE2:
	movq	%rax, %r9
	movq	464(%rsp), %rax
	movq	8(%rax), %rdx
	movq	16(%rax), %rax
	movq	%rax, %r12
	subq	%rdx, %r12
.L229:
	addq	%r9, %rbp
	cmpq	%rdx, %rax
	movq	%r9, 136(%rsp)
	movq	%r9, 144(%rsp)
	movq	%rbp, 152(%rsp)
	je	.L231
	movq	%r9, %rcx
	movq	%r12, %r8
	call	memmove
	movq	%rax, %r9
.L231:
	movq	480(%rsp), %rax
	addq	%r12, %r9
	movq	$0, 168(%rsp)
	movq	%r9, 144(%rsp)
	xorl	%r9d, %r9d
	movq	$0, 176(%rsp)
	movq	$0, 184(%rsp)
	movl	(%rax), %eax
	movl	%eax, 160(%rsp)
	movq	480(%rsp), %rax
	movl	4(%rax), %eax
	movl	%eax, 164(%rsp)
	movq	480(%rsp), %rax
	addq	$8, %rax
	movq	%rax, 104(%rsp)
	movq	480(%rsp), %rax
	movq	8(%rax), %rdx
	movq	16(%rax), %rax
	movq	%rax, %rbp
	subq	%rdx, %rbp
	movq	%rbp, %rcx
	movq	%rbp, %r12
	sarq	$3, %rcx
	testq	%rcx, %rcx
	je	.L233
	movabsq	$2305843009213693951, %rax
	cmpq	%rax, %rcx
	ja	.L372
	movq	%rbp, %rcx
.LEHB3:
	call	_Znwy
.LEHE3:
	movq	%rax, %r9
	movq	480(%rsp), %rax
	movq	8(%rax), %rdx
	movq	16(%rax), %rax
	movq	%rax, %r12
	subq	%rdx, %r12
.L233:
	addq	%r9, %rbp
	cmpq	%rdx, %rax
	movq	%r9, 168(%rsp)
	movq	%r9, 176(%rsp)
	movq	%rbp, 184(%rsp)
	je	.L235
	movq	%r9, %rcx
	movq	%r12, %r8
	call	memmove
	movq	%rax, %r9
.L235:
	movl	4(%rbx), %ebp
	addq	%r12, %r9
	movq	$0, 200(%rsp)
	movl	(%rbx), %eax
	movq	%r9, 176(%rsp)
	movq	$0, 208(%rsp)
	movq	$0, 216(%rsp)
	movl	%ebp, 196(%rsp)
	imull	%eax, %ebp
	movl	%eax, 192(%rsp)
	movslq	%ebp, %rbp
	testq	%rbp, %rbp
	je	.L236
	movabsq	$2305843009213693951, %rax
	cmpq	%rax, %rbp
	ja	.L373
	leaq	0(,%rbp,8), %r12
	movq	%r12, %rcx
.LEHB4:
	call	_Znwy
.LEHE4:
	addq	%rax, %r12
	movq	%rax, 200(%rsp)
	xorl	%edx, %edx
	movq	%r12, 216(%rsp)
	.p2align 4,,10
.L238:
	movq	$0x000000000, (%rax,%rdx,8)
	addq	$1, %rdx
	cmpq	%rdx, %rbp
	jne	.L238
.L265:
	movl	132(%rsp), %ecx
	testl	%edi, %edi
	movq	%r12, 208(%rsp)
	movl	%ecx, 112(%rsp)
	jle	.L239
	movl	4(%rbx), %edx
	movq	%rax, %r14
	movq	%rsi, %r12
	movq	%rsi, 120(%rsp)
	leal	-1(%rdi), %eax
	movslq	164(%rsp), %rdi
	movq	%rbx, 472(%rsp)
	movslq	%ecx, %rbp
	movq	136(%rsp), %r15
	salq	$3, %rbp
	movq	480(%rsp), %rsi
	movl	%edx, 68(%rsp)
	movq	8(%rbx), %rdx
	movq	464(%rsp), %rbx
	salq	$3, %rdi
	movq	%rdx, 72(%rsp)
	movq	464(%rsp), %rdx
	movl	(%rdx), %r10d
	movq	480(%rsp), %rdx
	movl	(%rdx), %r9d
	movslq	196(%rsp), %rdx
	leaq	8(,%rdx,8), %rdx
	movq	%rdx, 88(%rsp)
	movq	168(%rsp), %rdx
	leaq	8(%rdx), %r13
	movq	%rdx, 56(%rsp)
	leaq	0(%r13,%rax,8), %rax
	movq	%rax, 80(%rsp)
	.p2align 4,,10
.L246:
	movslq	(%r12), %r11
	movl	68(%rsp), %eax
	movq	72(%rsp), %rcx
	imull	%r11d, %eax
	addl	%r11d, %eax
	testl	%r10d, %r10d
	cltq
	vmovsd	(%rcx,%rax,8), %xmm0
	vmovsd	%xmm0, (%r14)
	jle	.L244
	movq	8(%rbx), %rdx
	movslq	%r11d, %rax
	movslq	4(%rbx), %r8
	leaq	(%rdx,%rax,8), %rcx
	movq	%r15, %rdx
	xorl	%eax, %eax
	salq	$3, %r8
	.p2align 4,,10
.L243:
	vmovsd	(%rcx), %xmm0
	addl	$1, %eax
	addq	%r8, %rcx
	vmovsd	%xmm0, (%rdx)
	addq	%rbp, %rdx
	cmpl	%eax, %r10d
	jne	.L243
.L244:
	testl	%r9d, %r9d
	jle	.L242
	movq	8(%rsi), %rax
	movslq	4(%rsi), %rdx
	movq	56(%rsp), %r8
	leaq	(%rax,%r11,8), %rcx
	xorl	%eax, %eax
	salq	$3, %rdx
	.p2align 4,,10
.L245:
	vmovsd	(%rcx), %xmm0
	addl	$1, %eax
	addq	%rdx, %rcx
	vmovsd	%xmm0, (%r8)
	addq	%rdi, %r8
	cmpl	%r9d, %eax
	jne	.L245
.L242:
	addq	$4, %r12
	addq	88(%rsp), %r14
	addq	$8, %r15
	movq	%r13, 56(%rsp)
	cmpq	%r13, 80(%rsp)
	je	.L358
	addq	$8, %r13
	jmp	.L246
	.p2align 4,,10
.L350:
	movl	%edi, %esi
	jmp	.L169
	.p2align 4,,10
.L181:
	testq	%rbp, %rbp
	je	.L183
	jmp	.L182
	.p2align 4,,10
.L367:
	leaq	(%rax,%rax), %rdx
	movq	$-8, %r15
	cmpq	%rdx, %rax
	ja	.L177
	movabsq	$2305843009213693951, %rcx
	cmpq	%rcx, %rdx
	ja	.L177
	xorl	%r15d, %r15d
	xorl	%r10d, %r10d
	testq	%rdx, %rdx
	je	.L179
	salq	$4, %rax
	movq	%rax, %r15
	jmp	.L177
	.p2align 4,,10
.L365:
	movl	4(%rbx), %r8d
	movl	%ebp, %eax
	movq	8(%rbx), %rcx
	imull	%r8d, %eax
	leal	(%rax,%r13), %edx
	subl	%r8d, %eax
	addl	%r13d, %eax
	movslq	%edx, %rdx
	cltq
	vmovsd	(%rcx,%rdx,8), %xmm11
	vmovsd	(%rcx,%rax,8), %xmm10
	vmovapd	%xmm11, %xmm1
	vmovapd	%xmm10, %xmm0
	call	hypot
	vucomisd	%xmm13, %xmm0
	jp	.L293
	je	.L268
.L293:
	vdivsd	%xmm0, %xmm10, %xmm10
	vdivsd	%xmm0, %xmm11, %xmm0
	vmovapd	%xmm0, %xmm11
	vxorpd	%xmm9, %xmm11, %xmm11
.L163:
	vmovsd	%xmm0, 32(%rsp)
	vmovapd	%xmm10, %xmm3
	movl	%ebp, %r8d
	movl	%r13d, %edx
	movq	%rbx, %rcx
	call	_ZN12_GLOBAL__N_1L15apply_left_rowsER6Matrixiidd
	movq	464(%rsp), %rcx
	movl	%ebp, %r8d
	movl	%r13d, %edx
	vmovsd	%xmm11, 32(%rsp)
	call	_ZN12_GLOBAL__N_1L16apply_right_colsER6Matrixiidd
	cmpl	%esi, %ebp
	jne	.L374
.L159:
	vmovapd	%xmm6, %xmm1
	movq	%rbx, %rcx
	movl	72(%rsp), %edi
	call	_ZN12_GLOBAL__N_1L18cleanup_bidiagonalER6Matrixd
	jmp	.L155
.L277:
	vmovsd	.LC4(%rip), %xmm15
	vxorpd	%xmm0, %xmm0, %xmm0
	vmovsd	.LC3(%rip), %xmm10
	jmp	.L200
.L276:
	vxorpd	%xmm10, %xmm10, %xmm10
	vmovsd	.LC3(%rip), %xmm15
	jmp	.L198
.L274:
	vxorpd	%xmm11, %xmm11, %xmm11
	vxorpd	%xmm1, %xmm1, %xmm1
	jmp	.L194
.L268:
	vmovsd	.LC4(%rip), %xmm11
	vmovapd	%xmm13, %xmm0
	vmovsd	.LC3(%rip), %xmm10
	jmp	.L163
.L358:
	movq	120(%rsp), %rsi
	movq	472(%rsp), %rbx
.L239:
	movq	464(%rsp), %rdi
	leaq	136(%rsp), %rdx
	movl	128(%rsp), %eax
	movq	96(%rsp), %rcx
	movl	%eax, (%rdi)
	movq	%rdi, %rax
	movl	112(%rsp), %edi
	movl	%edi, 4(%rax)
.LEHB5:
	call	_ZNSt6vectorIdSaIdEEaSERKS1_
	movl	160(%rsp), %eax
	leaq	168(%rsp), %rdx
	movq	480(%rsp), %rdi
	movq	104(%rsp), %rcx
	movl	%eax, (%rdi)
	movl	164(%rsp), %eax
	movl	%eax, 4(%rdi)
	call	_ZNSt6vectorIdSaIdEEaSERKS1_
	movl	192(%rsp), %eax
	leaq	200(%rsp), %rdx
	leaq	8(%rbx), %rcx
	movl	%eax, (%rbx)
	movl	196(%rsp), %eax
	movl	%eax, 4(%rbx)
	call	_ZNSt6vectorIdSaIdEEaSERKS1_
.LEHE5:
	movq	200(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L247
	call	_ZdlPv
.L247:
	movq	168(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L248
	call	_ZdlPv
.L248:
	movq	136(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L249
	call	_ZdlPv
.L249:
	testq	%rsi, %rsi
	je	.L361
	movq	%rsi, %rcx
	call	_ZdlPv
.L361:
	movzbl	119(%rsp), %eax
	vmovaps	224(%rsp), %xmm6
	vmovaps	240(%rsp), %xmm7
	vmovaps	256(%rsp), %xmm8
	vmovaps	272(%rsp), %xmm9
	vmovaps	288(%rsp), %xmm10
	vmovaps	304(%rsp), %xmm11
	vmovaps	320(%rsp), %xmm12
	vmovaps	336(%rsp), %xmm13
	vmovaps	352(%rsp), %xmm14
	vmovaps	368(%rsp), %xmm15
	addq	$392, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
.L226:
	movq	%rbx, %r8
	movq	%r13, %rdx
	movq	%rsi, %rcx
	call	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIiSaIiEEEENS0_5__ops15_Iter_comp_iterIZN12_GLOBAL__N_1L25make_nonnegative_and_sortER6MatrixSB_SB_EUliiE_EEEvT_SE_T0_
	jmp	.L225
.L236:
	xorl	%eax, %eax
	xorl	%r12d, %r12d
	jmp	.L265
.L280:
	xorl	%esi, %esi
	jmp	.L225
.L369:
	vmovsd	%xmm2, 88(%rsp)
	call	sqrt
	movl	4(%r12), %edx
	movq	8(%r12), %r8
	vmovsd	88(%rsp), %xmm2
	jmp	.L195
.L285:
	testq	%rbp, %rbp
	movq	%rax, %rbx
	je	.L359
	movq	%rbp, %rcx
	vzeroupper
	call	_ZdlPv
.L258:
	movq	%rbx, %rcx
.LEHB6:
	call	_Unwind_Resume
.LEHE6:
.L372:
.LEHB7:
	call	_ZSt17__throw_bad_allocv
.LEHE7:
.L364:
	movl	$16, %ecx
	call	__cxa_allocate_exception
	leaq	.LC5(%rip), %rdx
	movq	%rax, %rcx
	movq	%rax, %rbx
.LEHB8:
	call	_ZNSt16invalid_argumentC1EPKc
.LEHE8:
.L362:
	leaq	_ZNSt16invalid_argumentD1Ev(%rip), %r8
	movq	%rbx, %rcx
	leaq	_ZTISt16invalid_argument(%rip), %rdx
.LEHB9:
	call	__cxa_throw
.L289:
	movq	200(%rsp), %rcx
	movq	%rax, %rbx
	testq	%rcx, %rcx
	je	.L360
	vzeroupper
	call	_ZdlPv
.L253:
	movq	168(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L255
	call	_ZdlPv
.L255:
	movq	136(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L257
	call	_ZdlPv
.L257:
	testq	%rsi, %rsi
	je	.L258
	movq	%rsi, %rcx
	call	_ZdlPv
	jmp	.L258
.L360:
	vzeroupper
	jmp	.L253
.L282:
.L363:
	movq	%rax, %rsi
	movq	%rbx, %rcx
	vzeroupper
	call	__cxa_free_exception
	movq	%rsi, %rcx
	call	_Unwind_Resume
.L286:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L257
.L359:
	vzeroupper
	jmp	.L258
.L370:
	call	_ZSt17__throw_bad_allocv
.LEHE9:
.L287:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L255
.L188:
	testq	%rbp, %rbp
	je	.L168
	jmp	.L264
.L371:
.LEHB10:
	call	_ZSt17__throw_bad_allocv
.LEHE10:
.L288:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L253
.L373:
.LEHB11:
	call	_ZSt17__throw_bad_allocv
.LEHE11:
.L148:
	movl	$16, %ecx
	call	__cxa_allocate_exception
	leaq	.LC7(%rip), %rdx
	movq	%rax, %rcx
	movq	%rax, %rbx
.LEHB12:
	call	_ZNSt16invalid_argumentC1EPKc
.LEHE12:
	jmp	.L362
.L145:
	movl	$16, %ecx
	call	__cxa_allocate_exception
	leaq	.LC6(%rip), %rdx
	movq	%rax, %rcx
	movq	%rax, %rbx
.LEHB13:
	call	_ZNSt16invalid_argumentC1EPKc
.LEHE13:
	jmp	.L362
.L284:
	jmp	.L363
.L283:
	jmp	.L363
	.def	__gxx_personality_seh0;	.scl	2;	.type	32;	.endef
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDA8410:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE8410-.LLSDACSB8410
.LLSDACSB8410:
	.uleb128 .LEHB0-.LFB8410
	.uleb128 .LEHE0-.LEHB0
	.uleb128 .L285-.LFB8410
	.uleb128 0
	.uleb128 .LEHB1-.LFB8410
	.uleb128 .LEHE1-.LEHB1
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB2-.LFB8410
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L286-.LFB8410
	.uleb128 0
	.uleb128 .LEHB3-.LFB8410
	.uleb128 .LEHE3-.LEHB3
	.uleb128 .L287-.LFB8410
	.uleb128 0
	.uleb128 .LEHB4-.LFB8410
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L288-.LFB8410
	.uleb128 0
	.uleb128 .LEHB5-.LFB8410
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L289-.LFB8410
	.uleb128 0
	.uleb128 .LEHB6-.LFB8410
	.uleb128 .LEHE6-.LEHB6
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB7-.LFB8410
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L287-.LFB8410
	.uleb128 0
	.uleb128 .LEHB8-.LFB8410
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L282-.LFB8410
	.uleb128 0
	.uleb128 .LEHB9-.LFB8410
	.uleb128 .LEHE9-.LEHB9
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB10-.LFB8410
	.uleb128 .LEHE10-.LEHB10
	.uleb128 .L286-.LFB8410
	.uleb128 0
	.uleb128 .LEHB11-.LFB8410
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L288-.LFB8410
	.uleb128 0
	.uleb128 .LEHB12-.LFB8410
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L284-.LFB8410
	.uleb128 0
	.uleb128 .LEHB13-.LFB8410
	.uleb128 .LEHE13-.LEHB13
	.uleb128 .L283-.LFB8410
	.uleb128 0
.LLSDACSE8410:
	.text
	.seh_endproc
	.section	.text.startup,"x"
	.p2align 4,,15
	.def	_GLOBAL__sub_I__Z23gkh_svd_from_bidiagonalR6MatrixS0_S0_id;	.scl	3;	.type	32;	.endef
	.seh_proc	_GLOBAL__sub_I__Z23gkh_svd_from_bidiagonalR6MatrixS0_S0_id
_GLOBAL__sub_I__Z23gkh_svd_from_bidiagonalR6MatrixS0_S0_id:
.LFB9181:
	subq	$40, %rsp
	.seh_stackalloc	40
	.seh_endprologue
	leaq	_ZStL8__ioinit(%rip), %rcx
	call	_ZNSt8ios_base4InitC1Ev
	leaq	__tcf_0(%rip), %rcx
	addq	$40, %rsp
	jmp	atexit
	.seh_endproc
	.section	.ctors,"w"
	.align 8
	.quad	_GLOBAL__sub_I__Z23gkh_svd_from_bidiagonalR6MatrixS0_S0_id
	.globl	_ZTSSt9exception
	.section	.rdata$_ZTSSt9exception,"dr"
	.linkonce same_size
	.align 8
_ZTSSt9exception:
	.ascii "St9exception\0"
	.globl	_ZTISt9exception
	.section	.rdata$_ZTISt9exception,"dr"
	.linkonce same_size
	.align 8
_ZTISt9exception:
	.quad	_ZTVN10__cxxabiv117__class_type_infoE+16
	.quad	_ZTSSt9exception
	.globl	_ZTSSt11logic_error
	.section	.rdata$_ZTSSt11logic_error,"dr"
	.linkonce same_size
	.align 16
_ZTSSt11logic_error:
	.ascii "St11logic_error\0"
	.globl	_ZTISt11logic_error
	.section	.rdata$_ZTISt11logic_error,"dr"
	.linkonce same_size
	.align 8
_ZTISt11logic_error:
	.quad	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	_ZTSSt11logic_error
	.quad	_ZTISt9exception
	.globl	_ZTSSt16invalid_argument
	.section	.rdata$_ZTSSt16invalid_argument,"dr"
	.linkonce same_size
	.align 16
_ZTSSt16invalid_argument:
	.ascii "St16invalid_argument\0"
	.globl	_ZTISt16invalid_argument
	.section	.rdata$_ZTISt16invalid_argument,"dr"
	.linkonce same_size
	.align 8
_ZTISt16invalid_argument:
	.quad	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	_ZTSSt16invalid_argument
	.quad	_ZTISt11logic_error
.lcomm _ZStL8__ioinit,1,1
	.section .rdata,"dr"
	.align 16
.LC0:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.align 16
.LC1:
	.long	-1
	.long	2147483647
	.long	0
	.long	0
	.align 8
.LC3:
	.long	0
	.long	1072693248
	.align 8
.LC4:
	.long	0
	.long	-2147483648
	.align 8
.LC8:
	.long	10
	.long	1072693248
	.align 8
.LC9:
	.long	0
	.long	1070596096
	.align 8
.LC10:
	.long	0
	.long	1071644672
	.ident	"GCC: (x86_64-posix-seh-rev0, Built by MinGW-W64 project) 7.3.0"
	.def	memmove;	.scl	2;	.type	32;	.endef
	.def	_ZNSt8ios_base4InitD1Ev;	.scl	2;	.type	32;	.endef
	.def	_Znwy;	.scl	2;	.type	32;	.endef
	.def	_ZdlPv;	.scl	2;	.type	32;	.endef
	.def	_ZSt17__throw_bad_allocv;	.scl	2;	.type	32;	.endef
	.def	hypot;	.scl	2;	.type	32;	.endef
	.def	sqrt;	.scl	2;	.type	32;	.endef
	.def	_Unwind_Resume;	.scl	2;	.type	32;	.endef
	.def	__cxa_allocate_exception;	.scl	2;	.type	32;	.endef
	.def	_ZNSt16invalid_argumentC1EPKc;	.scl	2;	.type	32;	.endef
	.def	_ZNSt16invalid_argumentD1Ev;	.scl	2;	.type	32;	.endef
	.def	__cxa_throw;	.scl	2;	.type	32;	.endef
	.def	__cxa_free_exception;	.scl	2;	.type	32;	.endef
	.def	_ZNSt8ios_base4InitC1Ev;	.scl	2;	.type	32;	.endef
	.def	atexit;	.scl	2;	.type	32;	.endef
	.section	.rdata$.refptr._ZNSt16invalid_argumentD1Ev, "dr"
	.globl	.refptr._ZNSt16invalid_argumentD1Ev
	.linkonce	discard
.refptr._ZNSt16invalid_argumentD1Ev:
	.quad	_ZNSt16invalid_argumentD1Ev
