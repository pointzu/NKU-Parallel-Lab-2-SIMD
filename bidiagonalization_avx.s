	.file	"bidiagonalization.cpp"
	.text
	.p2align 4,,15
	.def	_ZN12_GLOBAL__N_1L16simd_sum_squaresEPKdi;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZN12_GLOBAL__N_1L16simd_sum_squaresEPKdi
_ZN12_GLOBAL__N_1L16simd_sum_squaresEPKdi:
.LFB8180:
	.seh_endprologue
	cmpl	$3, %edx
	jle	.L6
	leal	-4(%rdx), %r9d
	movq	%rcx, %rax
	vxorpd	%xmm1, %xmm1, %xmm1
	shrl	$2, %r9d
	movl	%r9d, %r8d
	salq	$5, %r8
	leaq	32(%rcx,%r8), %r8
	.p2align 4,,10
.L3:
	vmovupd	(%rax), %ymm0
	addq	$32, %rax
	cmpq	%rax, %r8
	vmulpd	%ymm0, %ymm0, %ymm0
	vaddpd	%ymm0, %ymm1, %ymm1
	jne	.L3
	vhaddpd	%xmm1, %xmm1, %xmm0
	vextractf128	$0x1, %ymm1, %xmm1
	leal	4(,%r9,4), %r8d
	vaddsd	%xmm1, %xmm0, %xmm0
	vunpckhpd	%xmm1, %xmm1, %xmm1
	vaddsd	%xmm1, %xmm0, %xmm0
	vzeroupper
.L2:
	cmpl	%r8d, %edx
	jle	.L9
	subl	$1, %edx
	movslq	%r8d, %r9
	leaq	(%rcx,%r9,8), %rax
	subl	%r8d, %edx
	addq	%r9, %rdx
	leaq	8(%rcx,%rdx,8), %rdx
	.p2align 4,,10
.L5:
	vmovsd	(%rax), %xmm1
	addq	$8, %rax
	cmpq	%rax, %rdx
	vmulsd	%xmm1, %xmm1, %xmm1
	vaddsd	%xmm1, %xmm0, %xmm0
	jne	.L5
.L9:
	ret
	.p2align 4,,10
.L6:
	vxorpd	%xmm0, %xmm0, %xmm0
	xorl	%r8d, %r8d
	jmp	.L2
	.seh_endproc
	.p2align 4,,15
	.def	_ZN12_GLOBAL__N_1L8simd_dotEPKdS1_i;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZN12_GLOBAL__N_1L8simd_dotEPKdS1_i
_ZN12_GLOBAL__N_1L8simd_dotEPKdS1_i:
.LFB8181:
	.seh_endprologue
	cmpl	$3, %r8d
	jle	.L16
	leal	-4(%r8), %r10d
	xorl	%eax, %eax
	vxorpd	%xmm1, %xmm1, %xmm1
	shrl	$2, %r10d
	movl	%r10d, %r9d
	addq	$1, %r9
	salq	$5, %r9
	.p2align 4,,10
.L13:
	vmovupd	(%rcx,%rax), %ymm0
	vmulpd	(%rdx,%rax), %ymm0, %ymm0
	addq	$32, %rax
	vaddpd	%ymm0, %ymm1, %ymm1
	cmpq	%rax, %r9
	jne	.L13
	vhaddpd	%xmm1, %xmm1, %xmm0
	vextractf128	$0x1, %ymm1, %xmm1
	leal	4(,%r10,4), %eax
	vaddsd	%xmm1, %xmm0, %xmm0
	vunpckhpd	%xmm1, %xmm1, %xmm1
	vaddsd	%xmm1, %xmm0, %xmm0
	vzeroupper
.L12:
	cmpl	%eax, %r8d
	jle	.L19
	subl	$1, %r8d
	subl	%eax, %r8d
	cltq
	leaq	8(,%r8,8), %r8
	salq	$3, %rax
	addq	%rax, %rcx
	addq	%rax, %rdx
	xorl	%eax, %eax
	.p2align 4,,10
.L15:
	vmovsd	(%rcx,%rax), %xmm1
	vmulsd	(%rdx,%rax), %xmm1, %xmm1
	addq	$8, %rax
	cmpq	%rax, %r8
	vaddsd	%xmm1, %xmm0, %xmm0
	jne	.L15
.L19:
	ret
	.p2align 4,,10
.L16:
	vxorpd	%xmm0, %xmm0, %xmm0
	xorl	%eax, %eax
	jmp	.L12
	.seh_endproc
	.p2align 4,,15
	.def	_ZN12_GLOBAL__N_1L15simd_add_scaledEPdPKddi;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZN12_GLOBAL__N_1L15simd_add_scaledEPdPKddi
_ZN12_GLOBAL__N_1L15simd_add_scaledEPdPKddi:
.LFB8182:
	.seh_endprologue
	cmpl	$3, %r9d
	vmovddup	%xmm2, %xmm1
	vinsertf128	$1, %xmm1, %ymm1, %ymm1
	jle	.L31
	leal	-4(%r9), %r10d
	xorl	%eax, %eax
	shrl	$2, %r10d
	movl	%r10d, %r8d
	addq	$1, %r8
	salq	$5, %r8
	.p2align 4,,10
.L24:
	vmulpd	(%rdx,%rax), %ymm1, %ymm0
	vaddpd	(%rcx,%rax), %ymm0, %ymm0
	vmovupd	%ymm0, (%rcx,%rax)
	addq	$32, %rax
	cmpq	%rax, %r8
	jne	.L24
	leal	4(,%r10,4), %eax
.L25:
	cmpl	%eax, %r9d
	jle	.L30
	cltq
.L26:
	vmulsd	(%rdx,%rax,8), %xmm2, %xmm0
	vaddsd	(%rcx,%rax,8), %xmm0, %xmm0
	vmovsd	%xmm0, (%rcx,%rax,8)
	addq	$1, %rax
	cmpl	%eax, %r9d
	jg	.L26
.L30:
	vzeroupper
	ret
	.p2align 4,,10
.L31:
	xorl	%eax, %eax
	jmp	.L25
	.seh_endproc
	.p2align 4,,15
	.def	__tcf_0;	.scl	3;	.type	32;	.endef
	.seh_proc	__tcf_0
__tcf_0:
.LFB8741:
	.seh_endprologue
	leaq	_ZStL8__ioinit(%rip), %rcx
	jmp	_ZNSt8ios_base4InitD1Ev
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC1:
	.ascii "to_bidiagonal: requires m >= n\0"
	.text
	.p2align 4,,15
	.globl	_Z13to_bidiagonalRK6MatrixRS_S2_
	.def	_Z13to_bidiagonalRK6MatrixRS_S2_;	.scl	2;	.type	32;	.endef
	.seh_proc	_Z13to_bidiagonalRK6MatrixRS_S2_
_Z13to_bidiagonalRK6MatrixRS_S2_:
.LFB8184:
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
	subq	$360, %rsp
	.seh_stackalloc	360
	vmovaps	%xmm6, 208(%rsp)
	.seh_savexmm	%xmm6, 208
	vmovaps	%xmm7, 224(%rsp)
	.seh_savexmm	%xmm7, 224
	vmovaps	%xmm8, 240(%rsp)
	.seh_savexmm	%xmm8, 240
	vmovaps	%xmm9, 256(%rsp)
	.seh_savexmm	%xmm9, 256
	vmovaps	%xmm10, 272(%rsp)
	.seh_savexmm	%xmm10, 272
	vmovaps	%xmm11, 288(%rsp)
	.seh_savexmm	%xmm11, 288
	vmovaps	%xmm12, 304(%rsp)
	.seh_savexmm	%xmm12, 304
	vmovaps	%xmm13, 320(%rsp)
	.seh_savexmm	%xmm13, 320
	vmovaps	%xmm14, 336(%rsp)
	.seh_savexmm	%xmm14, 336
	.seh_endprologue
	movl	4(%rdx), %eax
	movl	(%rdx), %esi
	movq	%rcx, %rbp
	movq	%rdx, %rdi
	movl	%eax, 84(%rsp)
	cmpl	%eax, %esi
	movq	%r8, 448(%rsp)
	movq	%r9, 456(%rsp)
	jl	.L215
	movq	16(%rdx), %rbx
	xorl	%r9d, %r9d
	movl	%esi, (%rcx)
	subq	8(%rdx), %rbx
	movq	$0, 8(%rcx)
	movl	84(%rsp), %eax
	movq	$0, 16(%rcx)
	movq	$0, 24(%rcx)
	movl	%eax, 4(%rcx)
	movq	%rbx, %rax
	sarq	$3, %rax
	testq	%rax, %rax
	je	.L36
	movabsq	$2305843009213693951, %rdx
	cmpq	%rdx, %rax
	ja	.L216
	movq	%rbx, %rcx
.LEHB0:
	call	_Znwy
.LEHE0:
	movq	%rax, %r9
.L36:
	addq	%r9, %rbx
	movq	%r9, 8(%rbp)
	movq	%rbx, 24(%rbp)
	movq	%r9, 16(%rbp)
	movq	16(%rdi), %rax
	movq	8(%rdi), %rdx
	movq	%rax, %rbx
	subq	%rdx, %rbx
	cmpq	%rdx, %rax
	je	.L39
	movq	%r9, %rcx
	movq	%rbx, %r8
	call	memmove
	movq	%rax, %r9
.L39:
	movl	%esi, %eax
	addq	%rbx, %r9
	imull	%esi, %eax
	movq	%r9, 16(%rbp)
	movslq	%eax, %rbx
	testl	%eax, %eax
	leaq	0(,%rbx,8), %rdi
	je	.L40
	movq	%rdi, %rcx
.LEHB1:
	call	_Znwy
	addq	%rax, %rdi
	xorl	%edx, %edx
	.p2align 4,,10
.L41:
	movq	$0x000000000, (%rax,%rdx,8)
	addq	$1, %rdx
	cmpq	%rdx, %rbx
	jne	.L41
	movq	%rdi, %rdx
.L130:
	movq	448(%rsp), %rbx
	movq	8(%rbx), %rcx
	movl	%esi, (%rbx)
	movl	%esi, 4(%rbx)
	movq	%rax, 8(%rbx)
	movq	%rdi, 16(%rbx)
	testq	%rcx, %rcx
	movq	%rdx, 24(%rbx)
	je	.L42
	call	_ZdlPv
.L42:
	testl	%esi, %esi
	jle	.L43
	movq	448(%rsp), %rax
	vmovsd	.LC2(%rip), %xmm0
	movslq	4(%rax), %rax
	leaq	8(,%rax,8), %rcx
	movq	448(%rsp), %rax
	movq	8(%rax), %rdx
	xorl	%eax, %eax
	.p2align 4,,10
.L44:
	addl	$1, %eax
	vmovsd	%xmm0, (%rdx)
	addq	%rcx, %rdx
	cmpl	%esi, %eax
	jne	.L44
.L43:
	movl	84(%rsp), %edi
	movl	%edi, %eax
	imull	%edi, %eax
	movslq	%eax, %rbx
	testl	%eax, %eax
	leaq	0(,%rbx,8), %rdi
	je	.L45
	movq	%rdi, %rcx
	call	_Znwy
	addq	%rax, %rdi
	xorl	%edx, %edx
	.p2align 4,,10
.L46:
	movq	$0x000000000, (%rax,%rdx,8)
	addq	$1, %rdx
	cmpq	%rdx, %rbx
	jne	.L46
	movq	%rdi, %rdx
.L131:
	movq	456(%rsp), %rcx
	movl	84(%rsp), %ebx
	movl	%ebx, (%rcx)
	movl	%ebx, 4(%rcx)
	movq	%rcx, %rbx
	movq	8(%rcx), %rcx
	movq	%rax, 8(%rbx)
	movq	%rdi, 16(%rbx)
	movq	%rdx, 24(%rbx)
	testq	%rcx, %rcx
	je	.L47
	call	_ZdlPv
.L47:
	movl	84(%rsp), %r9d
	testl	%r9d, %r9d
	jle	.L214
	movq	456(%rsp), %rax
	xorl	%r8d, %r8d
	vmovsd	.LC2(%rip), %xmm0
	movslq	4(%rax), %rax
	leaq	8(,%rax,8), %rdx
	movq	456(%rsp), %rax
	movq	8(%rax), %rax
	jmp	.L49
	.p2align 4,,10
.L136:
	movl	%ecx, %r8d
.L49:
	leal	1(%r8), %ecx
	vmovsd	%xmm0, (%rax)
	addq	%rdx, %rax
	cmpl	%r9d, %ecx
	jne	.L136
	movslq	84(%rsp), %rax
	movslq	%esi, %rdi
	movl	%ecx, 76(%rsp)
	xorl	%r15d, %r15d
	vmovq	.LC4(%rip), %xmm7
	leaq	0(,%rdi,8), %r13
	movl	%r8d, 80(%rsp)
	movq	%rdi, 104(%rsp)
	movq	%r13, 128(%rsp)
	vmovapd	%xmm7, %xmm9
	vmovapd	%xmm7, %xmm8
	vmovapd	%xmm7, %xmm10
	movq	%rax, 136(%rsp)
	salq	$3, %rax
	vmovapd	%xmm7, %xmm11
	vmovapd	%xmm7, %xmm12
	movq	%rax, 144(%rsp)
	leal	-1(%rsi), %eax
	movl	%eax, 72(%rsp)
	movq	%rax, 120(%rsp)
	salq	$3, %rax
	movq	%rax, 112(%rsp)
	movl	%r8d, %eax
	movq	%rax, 160(%rsp)
	salq	$3, %rax
	movq	%rax, 152(%rsp)
	movq	$0, 32(%rsp)
	.p2align 4,,10
.L118:
	movl	%esi, %eax
	movl	%r15d, 88(%rsp)
	subl	%r15d, %eax
	testq	%rdi, %rdi
	movl	%eax, 40(%rsp)
	je	.L50
	movabsq	$2305843009213693951, %rax
	cmpq	%rax, %rdi
	ja	.L217
	movq	%r13, %rcx
	call	_Znwy
.LEHE1:
	movq	%rax, %rbx
	movq	%rax, 56(%rsp)
	xorl	%eax, %eax
	.p2align 4,,10
.L52:
	movq	$0x000000000, (%rbx,%rax,8)
	addq	$1, %rax
	cmpq	%rax, %rdi
	jne	.L52
	leaq	(%rbx,%r13), %rax
	movq	%r13, %r12
	movq	%r13, 48(%rsp)
	sarq	$3, %r12
	movq	%rax, 64(%rsp)
	movl	%r12d, %r14d
	movq	%r13, 96(%rsp)
.L132:
	movl	40(%rsp), %r8d
	testl	%r8d, %r8d
	jle	.L53
	movslq	4(%rbp), %rcx
	movl	72(%rsp), %r8d
	movq	8(%rbp), %rdx
	movq	%rcx, %rax
	salq	$3, %rcx
	addl	$1, %eax
	subl	%r15d, %r8d
	imull	%r15d, %eax
	leaq	8(%rbx,%r8,8), %r8
	cltq
	leaq	(%rdx,%rax,8), %rdx
	movq	%rbx, %rax
	.p2align 4,,10
.L56:
	vmovsd	(%rdx), %xmm0
	addq	$8, %rax
	addq	%rcx, %rdx
	vmovsd	%xmm0, -8(%rax)
	cmpq	%rax, %r8
	jne	.L56
.L53:
	movl	%r14d, %edx
	movq	%rbx, %rcx
	call	_ZN12_GLOBAL__N_1L16simd_sum_squaresEPKdi
	vxorpd	%xmm13, %xmm13, %xmm13
	vucomisd	%xmm0, %xmm13
	vsqrtsd	%xmm0, %xmm6, %xmm6
	ja	.L218
.L57:
	vmovsd	.LC3(%rip), %xmm14
	vucomisd	%xmm14, %xmm6
	jbe	.L58
	cmpl	%r15d, 72(%rsp)
	jle	.L58
	vmovsd	(%rbx), %xmm0
	vucomisd	%xmm13, %xmm0
	jnb	.L60
	vxorpd	%xmm8, %xmm6, %xmm6
.L60:
	testq	%r12, %r12
	je	.L62
	movabsq	$2305843009213693951, %rax
	cmpq	%rax, %r12
	ja	.L219
	movq	48(%rsp), %rcx
.LEHB2:
	call	_Znwy
.LEHE2:
	movq	%rax, %r12
.L62:
	movq	56(%rsp), %rcx
	cmpq	%rcx, 64(%rsp)
	je	.L64
	movq	48(%rsp), %r8
	movq	%rbx, %rdx
	movq	%r12, %rcx
	call	memcpy
.L64:
	vaddsd	(%r12), %xmm6, %xmm6
	movl	%r14d, %edx
	movq	%r12, %rcx
	vmovsd	%xmm6, (%r12)
	call	_ZN12_GLOBAL__N_1L16simd_sum_squaresEPKdi
	vucomisd	.LC5(%rip), %xmm0
	ja	.L220
.L65:
	movq	%r12, %rcx
	call	_ZdlPv
.L58:
	leal	1(%r15), %r12d
	cmpl	%esi, %r12d
	jge	.L85
	movslq	4(%rbp), %rcx
	movq	8(%rbp), %rdx
	movq	%rcx, %rax
	salq	$3, %rcx
	imull	%r12d, %eax
	cltq
	addq	32(%rsp), %rax
	leaq	(%rdx,%rax,8), %rdx
	movl	%r12d, %eax
	.p2align 4,,10
.L86:
	addl	$1, %eax
	movq	$0x000000000, (%rdx)
	addq	%rcx, %rdx
	cmpl	%esi, %eax
	jne	.L86
.L85:
	movl	80(%rsp), %eax
	leal	-1(%rax), %edx
	leal	-1(%r12), %eax
	cmpl	%eax, %edx
	jg	.L208
	movq	32(%rsp), %rax
	leaq	1(%rax), %r14
.L87:
	testq	%rbx, %rbx
	je	.L117
	movq	%rbx, %rcx
	call	_ZdlPv
.L117:
	subq	$1, %rdi
	subq	$8, %r13
	cmpl	%r12d, 76(%rsp)
	movl	%r12d, %r15d
	movq	%r14, 32(%rsp)
	jne	.L118
.L214:
	vmovaps	208(%rsp), %xmm6
	movq	%rbp, %rax
	vmovaps	224(%rsp), %xmm7
	vmovaps	240(%rsp), %xmm8
	vmovaps	256(%rsp), %xmm9
	vmovaps	272(%rsp), %xmm10
	vmovaps	288(%rsp), %xmm11
	vmovaps	304(%rsp), %xmm12
	vmovaps	320(%rsp), %xmm13
	vmovaps	336(%rsp), %xmm14
	addq	$360, %rsp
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
.L50:
	movq	104(%rsp), %rax
	xorl	%r14d, %r14d
	xorl	%r12d, %r12d
	xorl	%ebx, %ebx
	movq	$0, 48(%rsp)
	subq	32(%rsp), %rax
	movq	$0, 56(%rsp)
	movq	$0, 64(%rsp)
	salq	$3, %rax
	movq	%rax, 96(%rsp)
	jmp	.L132
.L220:
	movl	84(%rsp), %eax
	vmovsd	.LC6(%rip), %xmm3
	vdivsd	%xmm0, %xmm3, %xmm6
	subl	%r15d, %eax
	movslq	%eax, %r14
	movl	%eax, 56(%rsp)
	testq	%r14, %r14
	je	.L67
	movabsq	$2305843009213693951, %rax
	cmpq	%rax, %r14
	ja	.L221
	leaq	0(,%r14,8), %rcx
.LEHB3:
	call	_Znwy
.LEHE3:
	movq	%rax, %rdx
	movq	%rax, 48(%rsp)
	xorl	%eax, %eax
	.p2align 4,,10
.L69:
	movq	$0x000000000, (%rdx,%rax,8)
	addq	$1, %rax
	cmpq	%rax, %r14
	jne	.L69
	movl	40(%rsp), %edx
	testl	%edx, %edx
	jle	.L73
.L70:
	movq	32(%rsp), %rcx
	movq	%rbx, 176(%rsp)
	movl	72(%rsp), %eax
	movq	%r13, 192(%rsp)
	movq	%rbp, %r13
	movl	56(%rsp), %ebx
	movq	%r12, 64(%rsp)
	movq	48(%rsp), %rbp
	movl	%esi, 168(%rsp)
	movl	%r15d, %esi
	movq	%r12, 184(%rsp)
	subl	%ecx, %eax
	leaq	8(%r12,%rax,8), %rax
	movq	%rax, %r11
	movq	%rdi, %rax
	movq	%r12, %rdi
	movq	%rax, %r14
	movq	%rcx, %r12
	.p2align 4,,10
.L75:
	movl	4(%r13), %edx
	movl	%ebx, %r9d
	addq	$8, %rdi
	movq	8(%r13), %rcx
	vmovsd	-8(%rdi), %xmm2
	imull	%esi, %edx
	addl	$1, %esi
	movslq	%edx, %rdx
	addq	%r12, %rdx
	leaq	(%rcx,%rdx,8), %rdx
	movq	%rbp, %rcx
	call	_ZN12_GLOBAL__N_1L15simd_add_scaledEPdPKddi
	cmpq	%rdi, %r11
	jne	.L75
	movq	64(%rsp), %r11
	movq	%r13, %rbp
	movq	%r14, %rax
	movq	%rdi, %r14
	movl	168(%rsp), %esi
	vmovapd	%xmm6, %xmm3
	movq	176(%rsp), %rbx
	movq	%rax, 176(%rsp)
	vxorpd	%xmm9, %xmm3, %xmm3
	movq	184(%rsp), %r12
	movq	%r11, %rdi
	movq	192(%rsp), %r13
	movl	%esi, 64(%rsp)
	movq	32(%rsp), %r11
	movl	88(%rsp), %esi
	movq	%rbx, 88(%rsp)
	movq	%r12, 168(%rsp)
	movl	56(%rsp), %ebx
	movq	%rbp, %r12
	movq	48(%rsp), %rbp
	.p2align 4,,10
.L76:
	movl	4(%r12), %edx
	movl	%ebx, %r9d
	addq	$8, %rdi
	vmulsd	-8(%rdi), %xmm3, %xmm2
	movq	8(%r12), %rcx
	imull	%esi, %edx
	addl	$1, %esi
	movslq	%edx, %rdx
	addq	%r11, %rdx
	leaq	(%rcx,%rdx,8), %rcx
	movq	%rbp, %rdx
	call	_ZN12_GLOBAL__N_1L15simd_add_scaledEPdPKddi
	cmpq	%rdi, %r14
	jne	.L76
	movq	%r12, %rbp
	movl	64(%rsp), %esi
	movq	88(%rsp), %rbx
	movq	176(%rsp), %rdi
	movq	168(%rsp), %r12
.L73:
	cmpq	$0, 104(%rsp)
	je	.L77
.L71:
	movabsq	$2305843009213693951, %rax
	cmpq	%rax, 104(%rsp)
	ja	.L222
	movq	128(%rsp), %rcx
.LEHB4:
	call	_Znwy
.LEHE4:
	movq	104(%rsp), %rdx
	movq	%rax, %rcx
	movq	%rax, 56(%rsp)
	xorl	%eax, %eax
	.p2align 4,,10
.L79:
	movq	$0x000000000, (%rcx,%rax,8)
	addq	$1, %rax
	cmpq	%rax, %rdx
	jne	.L79
	testl	%esi, %esi
	jle	.L80
	movq	448(%rsp), %rax
	movl	%esi, 64(%rsp)
	movq	56(%rsp), %rcx
	movq	%rbx, 88(%rsp)
	movq	112(%rsp), %r10
	movq	%rdi, 168(%rsp)
	movq	8(%rax), %r9
	movslq	4(%rax), %rax
	movq	%rcx, %r14
	leaq	8(%rcx,%r10), %rcx
	movq	%r14, %rsi
	movq	%rcx, %rbx
	movq	%r9, 176(%rsp)
	leaq	0(,%rax,8), %rdx
	movq	%rax, %r11
	movq	32(%rsp), %rax
	movl	%r11d, 184(%rsp)
	movl	40(%rsp), %r11d
	movq	%rdx, %r14
	leaq	(%r9,%rax,8), %rax
	movq	%rax, %rdi
	.p2align 4,,10
.L83:
	movq	%rdi, %rcx
	movl	%r11d, %r8d
	movq	%r12, %rdx
	call	_ZN12_GLOBAL__N_1L8simd_dotEPKdS1_i
	addq	$8, %rsi
	addq	%r14, %rdi
	vmovsd	%xmm0, -8(%rsi)
	cmpq	%rsi, %rbx
	jne	.L83
	movq	120(%rsp), %rax
	xorl	%r14d, %r14d
	movq	%rbp, 432(%rsp)
	vxorpd	%xmm7, %xmm6, %xmm6
	movq	168(%rsp), %rdi
	movl	184(%rsp), %r11d
	movl	40(%rsp), %ebx
	addq	$1, %rax
	movq	176(%rsp), %r9
	movq	%rax, %rsi
	movq	%rdi, 40(%rsp)
	movq	32(%rsp), %rbp
	movq	%r14, %rdi
	movl	%r11d, %eax
	movq	448(%rsp), %r14
	movq	56(%rsp), %r11
	jmp	.L84
	.p2align 4,,10
.L223:
	movq	8(%r14), %r9
	movl	4(%r14), %eax
.L84:
	imull	%edi, %eax
	vmulsd	(%r11,%rdi,8), %xmm6, %xmm2
	movq	%r12, %rdx
	addq	$1, %rdi
	cltq
	addq	%rbp, %rax
	leaq	(%r9,%rax,8), %rcx
	movl	%ebx, %r9d
	call	_ZN12_GLOBAL__N_1L15simd_add_scaledEPdPKddi
	cmpq	%rdi, %rsi
	jne	.L223
	movl	64(%rsp), %esi
	movq	88(%rsp), %rbx
	movq	40(%rsp), %rdi
	movq	432(%rsp), %rbp
.L80:
	movq	56(%rsp), %rcx
	call	_ZdlPv
.L77:
	movq	48(%rsp), %rax
	testq	%rax, %rax
	je	.L65
	movq	%rax, %rcx
	call	_ZdlPv
	jmp	.L65
.L40:
	movq	%rdi, %rdx
	xorl	%eax, %eax
	xorl	%edi, %edi
	jmp	.L130
.L45:
	movq	%rdi, %rdx
	xorl	%eax, %eax
	xorl	%edi, %edi
	jmp	.L131
.L218:
	call	sqrt
	jmp	.L57
.L208:
	movl	84(%rsp), %eax
	subl	%r12d, %eax
	movslq	%eax, %r14
	movl	%eax, 64(%rsp)
	testq	%r14, %r14
	je	.L141
	movabsq	$2305843009213693951, %rax
	cmpq	%rax, %r14
	ja	.L224
	leaq	0(,%r14,8), %rax
	movq	%rax, %rcx
	movq	%rax, 40(%rsp)
.LEHB5:
	call	_Znwy
.LEHE5:
	movq	%rax, %rdx
	movq	%rax, 48(%rsp)
	movq	%rax, 168(%rsp)
	xorl	%eax, %eax
.L90:
	movq	$0x000000000, (%rdx,%rax,8)
	addq	$1, %rax
	cmpq	%rax, %r14
	jne	.L90
	movq	48(%rsp), %r8
	movq	40(%rsp), %rax
	movq	%r8, %rcx
	addq	%rax, %rcx
	movq	%rax, 56(%rsp)
	sarq	$3, %rax
	movq	%rax, %r14
	movl	%eax, 88(%rsp)
	movl	64(%rsp), %eax
	movq	%rcx, 176(%rsp)
	testl	%eax, %eax
	jle	.L88
	movl	84(%rsp), %eax
	movq	32(%rsp), %rdx
	subl	$2, %eax
	subl	104(%rsp), %eax
	addl	%edi, %eax
	leaq	8(,%rax,8), %rcx
	movl	4(%rbp), %eax
	imull	%r15d, %eax
	cltq
	leaq	1(%rdx,%rax), %rdx
	movq	8(%rbp), %rax
	leaq	(%rax,%rdx,8), %rdx
	xorl	%eax, %eax
.L91:
	vmovsd	(%rdx,%rax), %xmm0
	vmovsd	%xmm0, (%r8,%rax)
	addq	$8, %rax
	cmpq	%rax, %rcx
	jne	.L91
.L88:
	movl	88(%rsp), %edx
	movq	48(%rsp), %rcx
	call	_ZN12_GLOBAL__N_1L16simd_sum_squaresEPKdi
	vucomisd	%xmm0, %xmm13
	vsqrtsd	%xmm0, %xmm6, %xmm6
	ja	.L225
.L92:
	vucomisd	%xmm14, %xmm6
	jbe	.L226
	movq	48(%rsp), %rax
	vmovsd	(%rax), %xmm0
	vucomisd	%xmm13, %xmm0
	jnb	.L95
	vxorpd	%xmm12, %xmm6, %xmm6
.L95:
	testq	%r14, %r14
	je	.L227
	movabsq	$2305843009213693951, %rax
	cmpq	%rax, %r14
	ja	.L228
	movq	56(%rsp), %rcx
.LEHB6:
	call	_Znwy
.LEHE6:
	movq	%rax, 40(%rsp)
.L97:
	movq	176(%rsp), %rcx
	cmpq	%rcx, 168(%rsp)
	je	.L99
	movq	56(%rsp), %r8
	movq	48(%rsp), %rdx
	movq	40(%rsp), %rcx
	call	memcpy
.L99:
	movq	40(%rsp), %rax
	movl	88(%rsp), %edx
	vaddsd	(%rax), %xmm6, %xmm6
	movq	%rax, %rcx
	vmovsd	%xmm6, (%rax)
	call	_ZN12_GLOBAL__N_1L16simd_sum_squaresEPKdi
	vucomisd	.LC5(%rip), %xmm0
	ja	.L156
	movq	32(%rsp), %rax
	leaq	1(%rax), %r14
.L100:
	movq	40(%rsp), %rcx
	call	_ZdlPv
.L93:
	movq	104(%rsp), %r10
	leal	2(%r10), %edx
	subl	%edi, %edx
	cmpl	%edx, 76(%rsp)
	jle	.L114
	movl	4(%rbp), %ecx
	movslq	%edx, %rdx
	movq	8(%rbp), %r8
	imull	%r15d, %ecx
	movslq	%ecx, %r9
	movl	84(%rsp), %ecx
	leaq	(%r9,%rdx), %rax
	leaq	(%r8,%rax,8), %rax
	subl	$3, %ecx
	subl	%r10d, %ecx
	addl	%edi, %ecx
	addq	%r9, %rcx
	addq	%rcx, %rdx
	leaq	8(%r8,%rdx,8), %rdx
.L115:
	movq	$0x000000000, (%rax)
	addq	$8, %rax
	cmpq	%rdx, %rax
	jne	.L115
.L114:
	movq	48(%rsp), %rax
	testq	%rax, %rax
	je	.L87
	movq	%rax, %rcx
	call	_ZdlPv
	jmp	.L87
.L67:
	movq	$0, 48(%rsp)
	movl	40(%rsp), %ecx
	testl	%ecx, %ecx
	jg	.L70
	cmpq	$0, 104(%rsp)
	jne	.L71
	jmp	.L65
	.p2align 4,,10
.L226:
	movq	32(%rsp), %rax
	leaq	1(%rax), %r14
	jmp	.L93
.L156:
	movq	104(%rsp), %r14
	subq	32(%rsp), %r14
	vmovsd	.LC6(%rip), %xmm6
	vdivsd	%xmm0, %xmm6, %xmm6
	je	.L142
	movabsq	$2305843009213693951, %rax
	cmpq	%rax, %r14
	ja	.L229
	movq	96(%rsp), %rcx
.LEHB7:
	call	_Znwy
.LEHE7:
	movq	%rax, 56(%rsp)
	xorl	%eax, %eax
.L104:
	movq	56(%rsp), %rcx
	movq	$0x000000000, (%rcx,%rax,8)
	addq	$1, %rax
	cmpq	%r14, %rax
	jne	.L104
.L102:
	movl	%esi, %eax
	subl	104(%rsp), %eax
	movl	%edi, 96(%rsp)
	addl	%edi, %eax
	testl	%eax, %eax
	jle	.L105
	movl	4(%rbp), %r11d
	movq	32(%rsp), %rax
	movq	8(%rbp), %r9
	leaq	8(,%rax,8), %rcx
	movslq	%r11d, %rax
	salq	$3, %rax
	movq	%rcx, 88(%rsp)
	movq	%rax, 176(%rsp)
	movl	%r11d, %eax
	imull	%r15d, %eax
	cltq
	leaq	(%rcx,%rax,8), %rax
	movq	56(%rsp), %rcx
	leaq	(%r9,%rax), %r14
	movl	%esi, %eax
	subl	%r12d, %eax
	leaq	8(%rcx,%rax,8), %rax
	movq	%rcx, %r10
	movq	%rax, 168(%rsp)
	movq	%rcx, %rax
.L107:
	movl	64(%rsp), %r8d
	movq	%r14, %rcx
	movq	%r9, 200(%rsp)
	movq	40(%rsp), %rdx
	movq	%r10, 192(%rsp)
	movq	%rax, 184(%rsp)
	call	_ZN12_GLOBAL__N_1L8simd_dotEPKdS1_i
	movq	184(%rsp), %rax
	addq	176(%rsp), %r14
	movq	192(%rsp), %r10
	movq	200(%rsp), %r9
	vmovsd	%xmm0, (%rax)
	addq	$8, %rax
	cmpq	%rax, 168(%rsp)
	jne	.L107
	vmovapd	%xmm6, %xmm3
	movl	104(%rsp), %r14d
	vxorpd	%xmm11, %xmm3, %xmm3
	subl	96(%rsp), %r14d
	jmp	.L108
.L230:
	movq	8(%rbp), %r9
	movl	4(%rbp), %r11d
.L108:
	movq	%rax, 168(%rsp)
	movl	%r11d, %edx
	movq	88(%rsp), %rax
	imull	%r14d, %edx
	vmulsd	(%r10), %xmm3, %xmm2
	movq	%r10, 96(%rsp)
	addl	$1, %r14d
	movslq	%edx, %rdx
	leaq	(%rax,%rdx,8), %rcx
	movq	40(%rsp), %rdx
	addq	%r9, %rcx
	movl	64(%rsp), %r9d
	call	_ZN12_GLOBAL__N_1L15simd_add_scaledEPdPKddi
	movq	96(%rsp), %r10
	movq	168(%rsp), %rax
	addq	$8, %r10
	cmpq	%r10, %rax
	jne	.L230
.L105:
	movq	144(%rsp), %rcx
.LEHB8:
	call	_Znwy
.LEHE8:
	xorl	%edx, %edx
.L109:
	movq	$0x000000000, (%rax,%rdx,8)
	addq	$1, %rdx
	cmpq	%rdx, 136(%rsp)
	jne	.L109
	movq	456(%rsp), %rcx
	movq	%rax, %r9
	movq	32(%rsp), %r14
	movq	8(%rcx), %r11
	addq	$1, %r14
	movslq	4(%rcx), %rdx
	leaq	0(,%r14,8), %rcx
	movq	%rcx, 96(%rsp)
	addq	%r11, %rcx
	movq	%rcx, 32(%rsp)
	movq	152(%rsp), %rcx
	movq	%rdx, %r10
	salq	$3, %rdx
	movq	%rdx, 88(%rsp)
	leaq	8(%rax,%rcx), %rcx
	movq	%rcx, 168(%rsp)
.L110:
	movq	32(%rsp), %rcx
	movq	%rax, 192(%rsp)
	movl	64(%rsp), %r8d
	movq	%r9, 184(%rsp)
	movq	40(%rsp), %rdx
	movl	%r10d, 176(%rsp)
	call	_ZN12_GLOBAL__N_1L8simd_dotEPKdS1_i
	movq	184(%rsp), %r9
	movq	88(%rsp), %rcx
	addq	%rcx, 32(%rsp)
	movl	176(%rsp), %r10d
	addq	$8, %r9
	movq	192(%rsp), %rax
	vmovsd	%xmm0, -8(%r9)
	cmpq	168(%rsp), %r9
	jne	.L110
	movq	160(%rsp), %rcx
	xorl	%r8d, %r8d
	vxorpd	%xmm10, %xmm6, %xmm6
	addq	$1, %rcx
	movq	%rcx, 32(%rsp)
.L112:
	movl	%r10d, %edx
	movq	96(%rsp), %rcx
	movq	%r8, 88(%rsp)
	imull	%r8d, %edx
	vmulsd	(%rax,%r8,8), %xmm6, %xmm2
	movq	%rax, 168(%rsp)
	movl	64(%rsp), %r9d
	movslq	%edx, %rdx
	leaq	(%rcx,%rdx,8), %rcx
	movq	40(%rsp), %rdx
	addq	%r11, %rcx
	call	_ZN12_GLOBAL__N_1L15simd_add_scaledEPdPKddi
	movq	88(%rsp), %r8
	movq	168(%rsp), %rax
	addq	$1, %r8
	cmpq	32(%rsp), %r8
	je	.L111
	movq	456(%rsp), %rcx
	movq	8(%rcx), %r11
	movl	4(%rcx), %r10d
	jmp	.L112
.L111:
	movq	%rax, %rcx
	call	_ZdlPv
	movq	56(%rsp), %rax
	testq	%rax, %rax
	je	.L100
	movq	%rax, %rcx
	call	_ZdlPv
	jmp	.L100
.L217:
.LEHB9:
	call	_ZSt17__throw_bad_allocv
.LEHE9:
.L145:
	movq	%rax, %rsi
	vzeroupper
.L128:
	movq	8(%rbp), %rcx
	testq	%rcx, %rcx
	je	.L129
	call	_ZdlPv
.L129:
	movq	%rsi, %rcx
.LEHB10:
	call	_Unwind_Resume
	.p2align 4,,10
.L141:
	movl	$0, 88(%rsp)
	xorl	%r14d, %r14d
	movq	$0, 56(%rsp)
	movq	$0, 168(%rsp)
	movq	$0, 176(%rsp)
	movq	$0, 48(%rsp)
	jmp	.L88
.L216:
	call	_ZSt17__throw_bad_allocv
.LEHE10:
.L221:
.LEHB11:
	call	_ZSt17__throw_bad_allocv
.LEHE11:
.L150:
	movq	%rax, %rsi
	vzeroupper
.L125:
	movq	40(%rsp), %rcx
	call	_ZdlPv
.L134:
	movq	48(%rsp), %rcx
	call	_ZdlPv
.L126:
	testq	%rbx, %rbx
	je	.L128
.L135:
	movq	%rbx, %rcx
	call	_ZdlPv
	jmp	.L128
.L229:
.LEHB12:
	call	_ZSt17__throw_bad_allocv
.LEHE12:
.L142:
	movq	$0, 56(%rsp)
	jmp	.L102
.L149:
	movq	%rax, %rsi
	vzeroupper
	jmp	.L134
.L151:
	movq	%rax, %rsi
	movq	56(%rsp), %rax
	testq	%rax, %rax
	je	.L213
	movq	%rax, %rcx
	vzeroupper
	call	_ZdlPv
	jmp	.L125
.L225:
	call	sqrt
	jmp	.L92
.L213:
	vzeroupper
	jmp	.L125
.L148:
	movq	%rax, %rsi
	vzeroupper
	jmp	.L126
.L224:
.LEHB13:
	call	_ZSt17__throw_bad_allocv
.LEHE13:
.L222:
.LEHB14:
	call	_ZSt17__throw_bad_allocv
.LEHE14:
.L215:
	movl	$16, %ecx
	call	__cxa_allocate_exception
	leaq	.LC1(%rip), %rdx
	movq	%rax, %rcx
	movq	%rax, %rbx
.LEHB15:
	call	_ZNSt16invalid_argumentC1EPKc
.LEHE15:
	leaq	_ZNSt16invalid_argumentD1Ev(%rip), %r8
	movq	%rbx, %rcx
	leaq	_ZTISt16invalid_argument(%rip), %rdx
.LEHB16:
	call	__cxa_throw
.LEHE16:
.L228:
.LEHB17:
	call	_ZSt17__throw_bad_allocv
.LEHE17:
.L227:
	movq	$0, 40(%rsp)
	jmp	.L97
.L144:
	movq	%rax, %rsi
	movq	%rbx, %rcx
	vzeroupper
	call	__cxa_free_exception
	movq	%rsi, %rcx
.LEHB18:
	call	_Unwind_Resume
.LEHE18:
.L147:
	movq	%rax, %rsi
	movq	48(%rsp), %rax
	testq	%rax, %rax
	je	.L212
	movq	%rax, %rcx
	vzeroupper
	call	_ZdlPv
.L122:
	movq	%r12, %rcx
	call	_ZdlPv
	jmp	.L135
.L152:
	movq	%rax, %rsi
	vzeroupper
	jmp	.L135
.L212:
	vzeroupper
	jmp	.L122
.L219:
.LEHB19:
	call	_ZSt17__throw_bad_allocv
.LEHE19:
.L146:
	movq	%rax, %rsi
	vzeroupper
	jmp	.L122
	.def	__gxx_personality_seh0;	.scl	2;	.type	32;	.endef
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDA8184:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE8184-.LLSDACSB8184
.LLSDACSB8184:
	.uleb128 .LEHB0-.LFB8184
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB8184
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L145-.LFB8184
	.uleb128 0
	.uleb128 .LEHB2-.LFB8184
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L152-.LFB8184
	.uleb128 0
	.uleb128 .LEHB3-.LFB8184
	.uleb128 .LEHE3-.LEHB3
	.uleb128 .L146-.LFB8184
	.uleb128 0
	.uleb128 .LEHB4-.LFB8184
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L147-.LFB8184
	.uleb128 0
	.uleb128 .LEHB5-.LFB8184
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L148-.LFB8184
	.uleb128 0
	.uleb128 .LEHB6-.LFB8184
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L149-.LFB8184
	.uleb128 0
	.uleb128 .LEHB7-.LFB8184
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L150-.LFB8184
	.uleb128 0
	.uleb128 .LEHB8-.LFB8184
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L151-.LFB8184
	.uleb128 0
	.uleb128 .LEHB9-.LFB8184
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L145-.LFB8184
	.uleb128 0
	.uleb128 .LEHB10-.LFB8184
	.uleb128 .LEHE10-.LEHB10
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB11-.LFB8184
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L146-.LFB8184
	.uleb128 0
	.uleb128 .LEHB12-.LFB8184
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L150-.LFB8184
	.uleb128 0
	.uleb128 .LEHB13-.LFB8184
	.uleb128 .LEHE13-.LEHB13
	.uleb128 .L148-.LFB8184
	.uleb128 0
	.uleb128 .LEHB14-.LFB8184
	.uleb128 .LEHE14-.LEHB14
	.uleb128 .L147-.LFB8184
	.uleb128 0
	.uleb128 .LEHB15-.LFB8184
	.uleb128 .LEHE15-.LEHB15
	.uleb128 .L144-.LFB8184
	.uleb128 0
	.uleb128 .LEHB16-.LFB8184
	.uleb128 .LEHE16-.LEHB16
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB17-.LFB8184
	.uleb128 .LEHE17-.LEHB17
	.uleb128 .L149-.LFB8184
	.uleb128 0
	.uleb128 .LEHB18-.LFB8184
	.uleb128 .LEHE18-.LEHB18
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB19-.LFB8184
	.uleb128 .LEHE19-.LEHB19
	.uleb128 .L152-.LFB8184
	.uleb128 0
.LLSDACSE8184:
	.text
	.seh_endproc
	.section	.text.startup,"x"
	.p2align 4,,15
	.def	_GLOBAL__sub_I__Z13to_bidiagonalRK6MatrixRS_S2_;	.scl	3;	.type	32;	.endef
	.seh_proc	_GLOBAL__sub_I__Z13to_bidiagonalRK6MatrixRS_S2_
_GLOBAL__sub_I__Z13to_bidiagonalRK6MatrixRS_S2_:
.LFB8742:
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
	.quad	_GLOBAL__sub_I__Z13to_bidiagonalRK6MatrixRS_S2_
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
	.align 8
.LC2:
	.long	0
	.long	1072693248
	.align 8
.LC3:
	.long	-2036257893
	.long	1023837339
	.align 16
.LC4:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.align 8
.LC5:
	.long	-1102028775
	.long	975155446
	.align 8
.LC6:
	.long	0
	.long	1073741824
	.ident	"GCC: (x86_64-posix-seh-rev0, Built by MinGW-W64 project) 7.3.0"
	.def	_ZNSt8ios_base4InitD1Ev;	.scl	2;	.type	32;	.endef
	.def	_Znwy;	.scl	2;	.type	32;	.endef
	.def	memmove;	.scl	2;	.type	32;	.endef
	.def	_ZdlPv;	.scl	2;	.type	32;	.endef
	.def	memcpy;	.scl	2;	.type	32;	.endef
	.def	sqrt;	.scl	2;	.type	32;	.endef
	.def	_ZSt17__throw_bad_allocv;	.scl	2;	.type	32;	.endef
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
