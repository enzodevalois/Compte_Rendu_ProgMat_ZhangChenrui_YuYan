	.file	"arrays.c"
	.intel_syntax noprefix
	.text
	.globl	extract_float
	.type	extract_float, @function
extract_float:
.LFB6470:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	and	rsp, -32
	vmovaps	YMMWORD PTR -32[rsp], ymm0
	movsx	rdi, edi
	vmovss	xmm0, DWORD PTR -32[rsp+rdi*4]
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6470:
	.size	extract_float, .-extract_float
	.globl	extract_uint32
	.type	extract_uint32, @function
extract_uint32:
.LFB6471:
	.cfi_startproc
	endbr64
	cmp	edi, 7
	ja	.L4
	mov	edi, edi
	lea	rdx, .L6[rip]
	movsx	rax, DWORD PTR [rdx+rdi*4]
	add	rax, rdx
	notrack jmp	rax
	.section	.rodata
	.align 4
	.align 4
.L6:
	.long	.L13-.L6
	.long	.L12-.L6
	.long	.L11-.L6
	.long	.L10-.L6
	.long	.L9-.L6
	.long	.L8-.L6
	.long	.L7-.L6
	.long	.L5-.L6
	.text
.L13:
	vmovd	eax, xmm0
	ret
.L12:
	vpextrd	eax, xmm0, 1
	ret
.L11:
	vpextrd	eax, xmm0, 2
	ret
.L10:
	vpextrd	eax, xmm0, 3
	ret
.L9:
	vextracti128	xmm0, ymm0, 0x1
	vmovd	eax, xmm0
	ret
.L8:
	vextracti128	xmm0, ymm0, 0x1
	vpextrd	eax, xmm0, 1
	ret
.L7:
	vextracti128	xmm0, ymm0, 0x1
	vpextrd	eax, xmm0, 2
	ret
.L5:
	vextracti128	xmm0, ymm0, 0x1
	vpextrd	eax, xmm0, 3
	ret
.L4:
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	and	rsp, -32
	mov	edi, 1
	call	exit@PLT
	.cfi_endproc
.LFE6471:
	.size	extract_uint32, .-extract_uint32
	.globl	min_float_in_vector
	.type	min_float_in_vector, @function
min_float_in_vector:
.LFB6472:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	and	rsp, -32
	sub	rsp, 64
	vmovaps	ymm2, ymm0
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 56[rsp], rax
	xor	eax, eax
	lea	rax, 4[rsp]
	lea	rdx, 32[rsp]
.L19:
	vmovaps	YMMWORD PTR [rsp], ymm2
	vmovss	xmm1, DWORD PTR [rax]
	vminss	xmm0, xmm1, xmm0
	add	rax, 4
	cmp	rax, rdx
	jne	.L19
	mov	rax, QWORD PTR 56[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L24
	leave
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
.L24:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE6472:
	.size	min_float_in_vector, .-min_float_in_vector
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%20s: "
.LC1:
	.string	"%10.2f  "
	.text
	.globl	print_vec
	.type	print_vec, @function
print_vec:
.LFB6473:
	.cfi_startproc
	endbr64
	lea	r10, 8[rsp]
	.cfi_def_cfa 10, 0
	and	rsp, -32
	push	QWORD PTR -8[r10]
	push	rbp
	mov	rbp, rsp
	.cfi_escape 0x10,0x6,0x2,0x76,0
	push	r13
	push	r12
	push	r10
	.cfi_escape 0xf,0x3,0x76,0x68,0x6
	.cfi_escape 0x10,0xd,0x2,0x76,0x78
	.cfi_escape 0x10,0xc,0x2,0x76,0x70
	push	rbx
	sub	rsp, 48
	.cfi_escape 0x10,0x3,0x2,0x76,0x60
	mov	rdx, rdi
	vmovaps	YMMWORD PTR -80[rbp], ymm0
	lea	rsi, .LC0[rip]
	mov	edi, 2
	mov	eax, 0
	call	__printf_chk@PLT
	lea	rbx, -80[rbp]
	lea	r13, -48[rbp]
	lea	r12, .LC1[rip]
.L26:
	vxorpd	xmm1, xmm1, xmm1
	vcvtss2sd	xmm0, xmm1, DWORD PTR [rbx]
	mov	rsi, r12
	mov	edi, 2
	mov	eax, 1
	call	__printf_chk@PLT
	add	rbx, 4
	cmp	rbx, r13
	jne	.L26
	mov	edi, 10
	call	putchar@PLT
	add	rsp, 48
	pop	rbx
	pop	r10
	.cfi_def_cfa 10, 0
	pop	r12
	pop	r13
	pop	rbp
	lea	rsp, -8[r10]
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6473:
	.size	print_vec, .-print_vec
	.section	.rodata.str1.1
.LC2:
	.string	"%10u  "
	.text
	.globl	print_vec_epu32
	.type	print_vec_epu32, @function
print_vec_epu32:
.LFB6474:
	.cfi_startproc
	endbr64
	lea	r10, 8[rsp]
	.cfi_def_cfa 10, 0
	and	rsp, -32
	push	QWORD PTR -8[r10]
	push	rbp
	mov	rbp, rsp
	.cfi_escape 0x10,0x6,0x2,0x76,0
	push	r12
	push	r10
	.cfi_escape 0xf,0x3,0x76,0x70,0x6
	.cfi_escape 0x10,0xc,0x2,0x76,0x78
	push	rbx
	sub	rsp, 56
	.cfi_escape 0x10,0x3,0x2,0x76,0x68
	mov	rdx, rdi
	vmovdqa	YMMWORD PTR -80[rbp], ymm0
	lea	rsi, .LC0[rip]
	mov	edi, 2
	mov	eax, 0
	call	__printf_chk@PLT
	mov	ebx, 0
	lea	r12, .LC2[rip]
.L30:
	mov	edi, ebx
	vmovdqa	ymm0, YMMWORD PTR -80[rbp]
	call	extract_uint32
	mov	edx, eax
	mov	rsi, r12
	mov	edi, 2
	mov	eax, 0
	call	__printf_chk@PLT
	add	ebx, 1
	cmp	ebx, 8
	jne	.L30
	mov	edi, 10
	call	putchar@PLT
	add	rsp, 56
	pop	rbx
	pop	r10
	.cfi_def_cfa 10, 0
	pop	r12
	pop	rbp
	lea	rsp, -8[r10]
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6474:
	.size	print_vec_epu32, .-print_vec_epu32
	.section	.rodata.str1.1
.LC3:
	.string	"%10X  "
	.text
	.globl	print_vec_mask
	.type	print_vec_mask, @function
print_vec_mask:
.LFB6475:
	.cfi_startproc
	endbr64
	lea	r10, 8[rsp]
	.cfi_def_cfa 10, 0
	and	rsp, -32
	push	QWORD PTR -8[r10]
	push	rbp
	mov	rbp, rsp
	.cfi_escape 0x10,0x6,0x2,0x76,0
	push	r12
	push	r10
	.cfi_escape 0xf,0x3,0x76,0x70,0x6
	.cfi_escape 0x10,0xc,0x2,0x76,0x78
	push	rbx
	sub	rsp, 56
	.cfi_escape 0x10,0x3,0x2,0x76,0x68
	mov	rdx, rdi
	vmovdqa	YMMWORD PTR -80[rbp], ymm0
	lea	rsi, .LC0[rip]
	mov	edi, 2
	mov	eax, 0
	call	__printf_chk@PLT
	mov	ebx, 0
	lea	r12, .LC3[rip]
.L34:
	mov	edi, ebx
	vmovdqa	ymm0, YMMWORD PTR -80[rbp]
	call	extract_uint32
	mov	edx, eax
	mov	rsi, r12
	mov	edi, 2
	mov	eax, 0
	call	__printf_chk@PLT
	add	ebx, 1
	cmp	ebx, 8
	jne	.L34
	mov	edi, 10
	call	putchar@PLT
	add	rsp, 56
	pop	rbx
	pop	r10
	.cfi_def_cfa 10, 0
	pop	r12
	pop	rbp
	lea	rsp, -8[r10]
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6475:
	.size	print_vec_mask, .-print_vec_mask
	.globl	malloc_aligned
	.type	malloc_aligned, @function
malloc_aligned:
.LFB6477:
	.cfi_startproc
	endbr64
	sub	rsp, 8
	.cfi_def_cfa_offset 16
	and	rdi, -32
	lea	rsi, 32[rdi]
	mov	edi, 32
	call	aligned_alloc@PLT
	add	rsp, 8
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE6477:
	.size	malloc_aligned, .-malloc_aligned
	.globl	db_init
	.type	db_init, @function
db_init:
.LFB6478:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 56
	.cfi_def_cfa_offset 112
	mov	QWORD PTR 40[rsp], rdi
	mov	r15d, esi
	mov	edi, 72
	call	malloc@PLT
	mov	rbx, rax
	mov	DWORD PTR 36[rsp], r15d
	movsx	rbp, r15d
	lea	r12, 0[0+rbp*8]
	mov	rdi, r12
	call	malloc_aligned
	mov	QWORD PTR [rsp], rax
	mov	QWORD PTR [rbx], rax
	mov	rdi, r12
	call	malloc_aligned
	mov	QWORD PTR 8[rsp], rax
	mov	QWORD PTR 8[rbx], rax
	lea	r14, 0[0+rbp*4]
	mov	r15, r14
	mov	rdi, r14
	call	malloc_aligned
	mov	QWORD PTR 16[rsp], rax
	mov	QWORD PTR 16[rbx], rax
	mov	rdi, rbp
	call	malloc_aligned
	mov	r12, rax
	mov	QWORD PTR 24[rbx], rax
	mov	rdi, rbp
	call	malloc_aligned
	mov	r13, rax
	mov	QWORD PTR 32[rbx], rax
	mov	rdi, r14
	call	malloc_aligned
	mov	r14, rax
	mov	QWORD PTR 40[rbx], rax
	mov	QWORD PTR 24[rsp], r15
	mov	rdi, r15
	call	malloc_aligned
	mov	r15, rax
	mov	QWORD PTR 48[rbx], rax
	mov	rdi, QWORD PTR 24[rsp]
	call	malloc_aligned
	mov	QWORD PTR 56[rbx], rax
	mov	DWORD PTR 64[rbx], 0
	mov	edx, DWORD PTR 36[rsp]
	mov	DWORD PTR 68[rbx], edx
	test	edx, edx
	jle	.L39
	mov	rcx, QWORD PTR 40[rsp]
	mov	edx, 0
.L41:
	mov	rsi, QWORD PTR [rcx]
	mov	rdi, QWORD PTR [rsp]
	mov	QWORD PTR [rdi+rdx*8], rsi
	mov	rsi, QWORD PTR 8[rcx]
	mov	rdi, QWORD PTR 8[rsp]
	mov	QWORD PTR [rdi+rdx*8], rsi
	mov	esi, DWORD PTR 20[rcx]
	mov	rdi, QWORD PTR 16[rsp]
	mov	DWORD PTR [rdi+rdx*4], esi
	movzx	esi, BYTE PTR 16[rcx]
	mov	BYTE PTR [r12+rdx], sil
	movzx	esi, BYTE PTR 17[rcx]
	mov	BYTE PTR 0[r13+rdx], sil
	vmovss	xmm0, DWORD PTR 24[rcx]
	vmovss	DWORD PTR [r14+rdx*4], xmm0
	vmovss	xmm0, DWORD PTR 28[rcx]
	vmovss	DWORD PTR [r15+rdx*4], xmm0
	mov	DWORD PTR [rax+rdx*4], 0
	add	rdx, 1
	add	rcx, 32
	cmp	rbp, rdx
	jne	.L41
.L39:
	mov	rax, rbx
	add	rsp, 56
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE6478:
	.size	db_init, .-db_init
	.globl	db_free
	.type	db_free, @function
db_free:
.LFB6479:
	.cfi_startproc
	endbr64
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	mov	rbx, rdi
	mov	rdi, QWORD PTR [rdi]
	call	free@PLT
	mov	rdi, QWORD PTR 8[rbx]
	call	free@PLT
	mov	rdi, QWORD PTR 16[rbx]
	call	free@PLT
	mov	rdi, QWORD PTR 24[rbx]
	call	free@PLT
	mov	rdi, QWORD PTR 32[rbx]
	call	free@PLT
	mov	rdi, QWORD PTR 40[rbx]
	call	free@PLT
	mov	rdi, QWORD PTR 48[rbx]
	call	free@PLT
	mov	rdi, QWORD PTR 56[rbx]
	call	free@PLT
	mov	rdi, rbx
	call	free@PLT
	pop	rbx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE6479:
	.size	db_free, .-db_free
	.globl	db_get
	.type	db_get, @function
db_get:
.LFB6480:
	.cfi_startproc
	endbr64
	mov	rax, rdi
	mov	rcx, rsi
	mov	rsi, QWORD PTR 8[rsi]
	mov	r9, QWORD PTR [rsi+rdx*8]
	mov	rsi, QWORD PTR 24[rcx]
	movzx	r8d, BYTE PTR [rsi+rdx]
	mov	rsi, QWORD PTR 32[rcx]
	movzx	edi, BYTE PTR [rsi+rdx]
	mov	rsi, QWORD PTR 16[rcx]
	mov	esi, DWORD PTR [rsi+rdx*4]
	mov	r10, QWORD PTR 40[rcx]
	vmovss	xmm1, DWORD PTR [r10+rdx*4]
	mov	r10, QWORD PTR 48[rcx]
	vmovss	xmm0, DWORD PTR [r10+rdx*4]
	mov	rcx, QWORD PTR [rcx]
	mov	rdx, QWORD PTR [rcx+rdx*8]
	mov	QWORD PTR [rax], rdx
	mov	QWORD PTR 8[rax], r9
	mov	BYTE PTR 16[rax], r8b
	mov	BYTE PTR 17[rax], dil
	mov	DWORD PTR 20[rax], esi
	vmovss	DWORD PTR 24[rax], xmm1
	vmovss	DWORD PTR 28[rax], xmm0
	ret
	.cfi_endproc
.LFE6480:
	.size	db_get, .-db_get
	.globl	db_max_age
	.type	db_max_age, @function
db_max_age:
.LFB6481:
	.cfi_startproc
	endbr64
	lea	r10, 8[rsp]
	.cfi_def_cfa 10, 0
	and	rsp, -32
	push	QWORD PTR -8[r10]
	push	rbp
	mov	rbp, rsp
	.cfi_escape 0x10,0x6,0x2,0x76,0
	push	r12
	push	r10
	.cfi_escape 0xf,0x3,0x76,0x70,0x6
	.cfi_escape 0x10,0xc,0x2,0x76,0x78
	push	rbx
	sub	rsp, 56
	.cfi_escape 0x10,0x3,0x2,0x76,0x68
	mov	rcx, QWORD PTR 16[rdi]
	mov	edx, DWORD PTR 68[rdi]
	test	edx, edx
	jle	.L51
	mov	rax, rcx
	sub	edx, 1
	shr	edx, 3
	mov	edx, edx
	sal	rdx, 5
	lea	rdx, 32[rcx+rdx]
	vpxor	xmm3, xmm3, xmm3
	vmovdqa	YMMWORD PTR -80[rbp], ymm3
.L49:
	vmovdqa	ymm2, YMMWORD PTR -80[rbp]
	vpmaxud	ymm1, ymm2, YMMWORD PTR [rax]
	vmovdqa	YMMWORD PTR -80[rbp], ymm1
	add	rax, 32
	cmp	rdx, rax
	jne	.L49
.L48:
	mov	ebx, 0
	mov	r12d, 0
.L50:
	mov	edi, ebx
	vmovdqa	ymm0, YMMWORD PTR -80[rbp]
	call	extract_uint32
	cmp	r12d, eax
	cmovb	r12d, eax
	add	ebx, 1
	cmp	ebx, 8
	jne	.L50
	mov	eax, r12d
	add	rsp, 56
	pop	rbx
	pop	r10
	.cfi_remember_state
	.cfi_def_cfa 10, 0
	pop	r12
	pop	rbp
	lea	rsp, -8[r10]
	.cfi_def_cfa 7, 8
	ret
.L51:
	.cfi_restore_state
	vpxor	xmm4, xmm4, xmm4
	vmovdqa	YMMWORD PTR -80[rbp], ymm4
	jmp	.L48
	.cfi_endproc
.LFE6481:
	.size	db_max_age, .-db_max_age
	.globl	db_min_dist
	.type	db_min_dist, @function
db_min_dist:
.LFB6482:
	.cfi_startproc
	endbr64
	vmovss	xmm4, DWORD PTR .LC4[rip]
	vxorps	xmm2, xmm2, xmm2
	vdivss	xmm4, xmm4, xmm2
	mov	edx, DWORD PTR 68[rdi]
	mov	rcx, QWORD PTR 40[rdi]
	mov	rsi, QWORD PTR 48[rdi]
	test	edx, edx
	jle	.L56
	movsx	rdx, edx
	sal	rdx, 2
	mov	eax, 0
.L58:
	vmovss	xmm2, DWORD PTR [rcx+rax]
	vsubss	xmm2, xmm2, xmm0
	vmovss	xmm3, DWORD PTR [rsi+rax]
	vsubss	xmm3, xmm3, xmm1
	vmulss	xmm2, xmm2, xmm2
	vmulss	xmm3, xmm3, xmm3
	vaddss	xmm2, xmm2, xmm3
	vminss	xmm4, xmm2, xmm4
	add	rax, 4
	cmp	rax, rdx
	jne	.L58
	vxorps	xmm0, xmm0, xmm0
	vucomiss	xmm0, xmm4
	ja	.L64
.L56:
	vsqrtss	xmm0, xmm4, xmm4
	ret
.L64:
	sub	rsp, 8
	.cfi_def_cfa_offset 16
	vmovaps	xmm0, xmm4
	call	sqrtf@PLT
	add	rsp, 8
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE6482:
	.size	db_min_dist, .-db_min_dist
	.globl	db_min_dist_simd
	.type	db_min_dist_simd, @function
db_min_dist_simd:
.LFB6483:
	.cfi_startproc
	endbr64
	lea	r10, 8[rsp]
	.cfi_def_cfa 10, 0
	and	rsp, -32
	push	QWORD PTR -8[r10]
	push	rbp
	mov	rbp, rsp
	.cfi_escape 0x10,0x6,0x2,0x76,0
	push	r10
	.cfi_escape 0xf,0x3,0x76,0x78,0x6
	sub	rsp, 8
	mov	edx, DWORD PTR 68[rdi]
	mov	rcx, QWORD PTR 40[rdi]
	mov	rsi, QWORD PTR 48[rdi]
	vbroadcastss	ymm4, xmm0
	vmovss	xmm0, DWORD PTR .LC4[rip]
	vxorps	xmm2, xmm2, xmm2
	vdivss	xmm0, xmm0, xmm2
	vbroadcastss	ymm0, xmm0
	test	edx, edx
	jle	.L69
	vbroadcastss	ymm1, xmm1
	mov	eax, 0
.L70:
	vmovaps	ymm5, YMMWORD PTR [rcx+rax*4]
	vsubps	ymm3, ymm5, ymm4
	vmovaps	ymm6, YMMWORD PTR [rsi+rax*4]
	vsubps	ymm2, ymm6, ymm1
	vmulps	ymm2, ymm2, ymm2
	vmulps	ymm3, ymm3, ymm3
	vaddps	ymm2, ymm2, ymm3
	vminps	ymm0, ymm0, ymm2
	add	rax, 8
	cmp	edx, eax
	jg	.L70
.L69:
	call	min_float_in_vector
	vxorps	xmm1, xmm1, xmm1
	vucomiss	xmm1, xmm0
	ja	.L76
	vsqrtss	xmm0, xmm0, xmm0
.L68:
	mov	r10, QWORD PTR -8[rbp]
	.cfi_remember_state
	.cfi_def_cfa 10, 0
	leave
	lea	rsp, -8[r10]
	.cfi_def_cfa 7, 8
	ret
.L76:
	.cfi_restore_state
	call	sqrtf@PLT
	jmp	.L68
	.cfi_endproc
.LFE6483:
	.size	db_min_dist_simd, .-db_min_dist_simd
	.globl	db_closest
	.type	db_closest, @function
db_closest:
.LFB6484:
	.cfi_startproc
	endbr64
	vmovss	xmm4, DWORD PTR .LC4[rip]
	vxorps	xmm2, xmm2, xmm2
	vdivss	xmm4, xmm4, xmm2
	mov	ecx, DWORD PTR 68[rdi]
	mov	rsi, QWORD PTR 40[rdi]
	mov	rdi, QWORD PTR 48[rdi]
	test	ecx, ecx
	jle	.L83
	movsx	rcx, ecx
	mov	edx, 0
	mov	eax, -1
.L82:
	vsubss	xmm2, xmm0, DWORD PTR [rsi+rdx*4]
	vsubss	xmm3, xmm1, DWORD PTR [rdi+rdx*4]
	vmulss	xmm2, xmm2, xmm2
	vmulss	xmm3, xmm3, xmm3
	vaddss	xmm2, xmm2, xmm3
	vcomiss	xmm4, xmm2
	cmova	eax, edx
	vminss	xmm4, xmm2, xmm4
	add	rdx, 1
	cmp	rdx, rcx
	jne	.L82
.L79:
	cdqe
	ret
.L83:
	mov	eax, -1
	jmp	.L79
	.cfi_endproc
.LFE6484:
	.size	db_closest, .-db_closest
	.section	.rodata.str1.1
.LC6:
	.string	"Error unsupported operation"
	.text
	.globl	db_process_single_request
	.type	db_process_single_request, @function
db_process_single_request:
.LFB6485:
	.cfi_startproc
	endbr64
	mov	rax, rdi
	mov	ecx, edx
	mov	edx, DWORD PTR [rsi]
	mov	rdi, QWORD PTR 8[rsi]
	test	edx, edx
	jne	.L87
	mov	rdx, QWORD PTR 24[rsi]
	test	rdx, rdx
	je	.L88
	mov	rsi, QWORD PTR 16[rax]
	mov	esi, DWORD PTR [rsi+rdi*4]
	mov	DWORD PTR [rdx], esi
.L88:
	test	cl, cl
	jne	.L92
	mov	rdx, QWORD PTR 56[rax]
	add	DWORD PTR [rdx+rdi*4], 1
	add	DWORD PTR 64[rax], 1
	ret
.L87:
	cmp	edx, 1
	je	.L96
	cmp	edx, 2
	je	.L97
	cmp	edx, 3
	jne	.L91
	mov	rdx, QWORD PTR 24[rsi]
	test	rdx, rdx
	je	.L88
	mov	rsi, QWORD PTR 40[rax]
	vmovss	xmm0, DWORD PTR [rsi+rdi*4]
	mov	rsi, QWORD PTR 48[rax]
	vmovss	xmm1, DWORD PTR [rsi+rdi*4]
	vmulss	xmm0, xmm0, xmm0
	vmulss	xmm1, xmm1, xmm1
	vaddss	xmm0, xmm0, xmm1
	vsqrtss	xmm0, xmm0, xmm0
	vmovss	DWORD PTR [rdx], xmm0
	jmp	.L88
.L96:
	mov	esi, DWORD PTR 16[rsi]
	mov	rdx, QWORD PTR 16[rax]
	mov	DWORD PTR [rdx+rdi*4], esi
	jmp	.L88
.L97:
	mov	rdx, QWORD PTR 24[rsi]
	test	rdx, rdx
	je	.L88
	mov	rsi, QWORD PTR 24[rax]
	movzx	esi, BYTE PTR [rsi+rdi]
	mov	BYTE PTR [rdx], sil
	jmp	.L88
.L91:
	sub	rsp, 8
	.cfi_def_cfa_offset 16
	lea	rdi, .LC6[rip]
	call	puts@PLT
	mov	edi, 1
	call	exit@PLT
.L92:
	.cfi_def_cfa_offset 8
	mov	rdx, QWORD PTR 56[rax]
	lock add	DWORD PTR [rdx+rdi*4], 1
	lock add	DWORD PTR 64[rax], 1
	ret
	.cfi_endproc
.LFE6485:
	.size	db_process_single_request, .-db_process_single_request
	.globl	thread_process_requests_base
	.type	thread_process_requests_base, @function
thread_process_requests_base:
.LFB6487:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 8
	.cfi_def_cfa_offset 64
	mov	r15, QWORD PTR [rdi]
	mov	rbp, QWORD PTR 8[rdi]
	mov	r13d, DWORD PTR 16[rdi]
	mov	ebx, DWORD PTR 20[rdi]
	mov	r14d, DWORD PTR 24[rdi]
	cmp	r13d, ebx
	jle	.L99
	movsx	r12, r14d
	sal	r12, 5
	movsx	rax, ebx
	sal	rax, 5
	add	rbp, rax
.L100:
	mov	edx, 1
	mov	rsi, rbp
	mov	rdi, r15
	call	db_process_single_request
	add	ebx, r14d
	add	rbp, r12
	cmp	ebx, r13d
	jl	.L100
.L99:
	mov	eax, 0
	add	rsp, 8
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE6487:
	.size	thread_process_requests_base, .-thread_process_requests_base
	.globl	thread_process_requests_split
	.type	thread_process_requests_split, @function
thread_process_requests_split:
.LFB6488:
	.cfi_startproc
	endbr64
	push	r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	push	r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	push	r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	push	rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	push	rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	mov	r14, QWORD PTR [rdi]
	mov	r12, QWORD PTR 8[rdi]
	mov	ecx, DWORD PTR 16[rdi]
	mov	eax, DWORD PTR 68[r14]
	cdq
	idiv	DWORD PTR 24[rdi]
	mov	ebp, eax
	imul	ebp, DWORD PTR 20[rdi]
	lea	r13d, [rax+rbp]
	test	ecx, ecx
	jle	.L104
	mov	rbx, r12
	movsx	rcx, ecx
	sal	rcx, 5
	add	r12, rcx
	movsx	rbp, ebp
	jmp	.L106
.L105:
	add	rbx, 32
	cmp	rbx, r12
	je	.L104
.L106:
	mov	rsi, rbx
	mov	rdx, QWORD PTR 8[rbx]
	cmp	rbp, rdx
	jg	.L105
	movsx	rax, r13d
	cmp	rax, rdx
	jle	.L105
	mov	edx, 0
	mov	rdi, r14
	call	db_process_single_request
	jmp	.L105
.L104:
	mov	eax, 0
	pop	rbx
	.cfi_def_cfa_offset 40
	pop	rbp
	.cfi_def_cfa_offset 32
	pop	r12
	.cfi_def_cfa_offset 24
	pop	r13
	.cfi_def_cfa_offset 16
	pop	r14
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE6488:
	.size	thread_process_requests_split, .-thread_process_requests_split
	.globl	db_process_many_requests
	.type	db_process_many_requests, @function
db_process_many_requests:
.LFB6486:
	.cfi_startproc
	endbr64
	test	edx, edx
	jle	.L114
	push	r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	mov	r12, rdi
	mov	rbx, rsi
	movsx	rdx, edx
	sal	rdx, 5
	lea	rbp, [rsi+rdx]
.L111:
	mov	edx, 0
	mov	rsi, rbx
	mov	rdi, r12
	call	db_process_single_request
	add	rbx, 32
	cmp	rbx, rbp
	jne	.L111
	pop	rbx
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_def_cfa_offset 8
	ret
.L114:
	.cfi_restore 3
	.cfi_restore 6
	.cfi_restore 12
	ret
	.cfi_endproc
.LFE6486:
	.size	db_process_many_requests, .-db_process_many_requests
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC7:
	.string	"pthread_create error for thread %d\n"
	.text
	.globl	db_process_many_requests_parallel
	.type	db_process_many_requests_parallel, @function
db_process_many_requests_parallel:
.LFB6489:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 72
	.cfi_def_cfa_offset 128
	mov	QWORD PTR 8[rsp], rdi
	mov	QWORD PTR 16[rsp], rsi
	mov	r14d, edx
	mov	r12d, ecx
	mov	r15d, r8d
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 56[rsp], rax
	xor	eax, eax
	movsx	rax, ecx
	sal	rax, 3
	mov	QWORD PTR 24[rsp], rax
	mov	rdi, rax
	call	malloc@PLT
	mov	QWORD PTR 32[rsp], rax
	test	r12d, r12d
	jle	.L117
	mov	rbp, rax
	mov	ebx, 0
	mov	QWORD PTR 40[rsp], rax
	mov	r13, QWORD PTR 16[rsp]
	jmp	.L121
.L119:
	lea	rdx, thread_process_requests_split[rip]
	mov	esi, 0
	mov	rdi, rbp
	call	pthread_create@PLT
	test	eax, eax
	js	.L127
.L120:
	add	ebx, 1
	add	rbp, 8
	cmp	r12d, ebx
	je	.L128
.L121:
	mov	edi, 32
	call	malloc@PLT
	mov	rcx, rax
	mov	DWORD PTR 20[rax], ebx
	mov	DWORD PTR 24[rax], r12d
	mov	rax, QWORD PTR 8[rsp]
	mov	QWORD PTR [rcx], rax
	mov	QWORD PTR 8[rcx], r13
	mov	DWORD PTR 16[rcx], r14d
	test	r15b, r15b
	jne	.L119
	lea	rdx, thread_process_requests_base[rip]
	mov	esi, 0
	mov	rdi, rbp
	call	pthread_create@PLT
	test	eax, eax
	jns	.L120
	mov	ecx, ebx
	lea	rdx, .LC7[rip]
	mov	esi, 2
	mov	rdi, QWORD PTR stderr[rip]
	mov	eax, 0
	call	__fprintf_chk@PLT
	mov	edi, 1
	call	exit@PLT
.L127:
	mov	ecx, ebx
	lea	rdx, .LC7[rip]
	mov	esi, 2
	mov	rdi, QWORD PTR stderr[rip]
	mov	eax, 0
	call	__fprintf_chk@PLT
	mov	edi, 1
	call	exit@PLT
.L128:
	mov	r13, QWORD PTR 40[rsp]
	mov	rbx, QWORD PTR 32[rsp]
	mov	rax, QWORD PTR 24[rsp]
	add	rbx, rax
	lea	rbp, 48[rsp]
.L122:
	mov	rdi, QWORD PTR 0[r13]
	mov	rsi, rbp
	call	pthread_join@PLT
	add	r13, 8
	cmp	r13, rbx
	jne	.L122
.L117:
	mov	rax, QWORD PTR 56[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L129
	add	rsp, 72
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
.L129:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE6489:
	.size	db_process_many_requests_parallel, .-db_process_many_requests_parallel
	.globl	db_total_accesses
	.type	db_total_accesses, @function
db_total_accesses:
.LFB6490:
	.cfi_startproc
	endbr64
	mov	eax, DWORD PTR 64[rdi]
	ret
	.cfi_endproc
.LFE6490:
	.size	db_total_accesses, .-db_total_accesses
	.globl	db_sum_individual_accesses
	.type	db_sum_individual_accesses, @function
db_sum_individual_accesses:
.LFB6491:
	.cfi_startproc
	endbr64
	mov	rcx, QWORD PTR 56[rdi]
	mov	edx, DWORD PTR 68[rdi]
	test	edx, edx
	jle	.L134
	mov	rax, rcx
	movsx	rdx, edx
	lea	rcx, [rcx+rdx*4]
	mov	edx, 0
.L133:
	add	edx, DWORD PTR [rax]
	add	rax, 4
	cmp	rax, rcx
	jne	.L133
.L131:
	mov	eax, edx
	ret
.L134:
	mov	edx, 0
	jmp	.L131
	.cfi_endproc
.LFE6491:
	.size	db_sum_individual_accesses, .-db_sum_individual_accesses
	.globl	db_clear_accesses
	.type	db_clear_accesses, @function
db_clear_accesses:
.LFB6492:
	.cfi_startproc
	endbr64
	mov	rcx, QWORD PTR 56[rdi]
	mov	edx, DWORD PTR 68[rdi]
	test	edx, edx
	jle	.L137
	mov	rax, rcx
	movsx	rdx, edx
	lea	rdx, [rcx+rdx*4]
.L138:
	mov	DWORD PTR [rax], 0
	add	rax, 4
	cmp	rax, rdx
	jne	.L138
.L137:
	mov	DWORD PTR 64[rdi], 0
	ret
	.cfi_endproc
.LFE6492:
	.size	db_clear_accesses, .-db_clear_accesses
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC4:
	.long	1065353216
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.1) 13.3.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:
