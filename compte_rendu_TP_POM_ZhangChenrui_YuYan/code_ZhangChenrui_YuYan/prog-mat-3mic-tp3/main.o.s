	.file	"main.c"
	.intel_syntax noprefix
	.text
	.globl	FLA_Clock
	.type	FLA_Clock, @function
FLA_Clock:
.LFB53:
	.cfi_startproc
	endbr64
	sub	rsp, 40
	.cfi_def_cfa_offset 48
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 24[rsp], rax
	xor	eax, eax
	mov	rsi, rsp
	mov	edi, 1
	call	clock_gettime@PLT
	vxorpd	xmm0, xmm0, xmm0
	vucomisd	xmm0, QWORD PTR gtod_ref_time_sec[rip]
	jp	.L2
	jne	.L2
	vxorpd	xmm3, xmm3, xmm3
	vcvtsi2sd	xmm0, xmm3, QWORD PTR [rsp]
	vmovsd	QWORD PTR gtod_ref_time_sec[rip], xmm0
.L2:
	vxorpd	xmm2, xmm2, xmm2
	vcvtsi2sd	xmm0, xmm2, QWORD PTR [rsp]
	vsubsd	xmm0, xmm0, QWORD PTR gtod_ref_time_sec[rip]
	vcvtsi2sd	xmm1, xmm2, QWORD PTR 8[rsp]
	vmulsd	xmm1, xmm1, QWORD PTR .LC1[rip]
	vaddsd	xmm0, xmm0, xmm1
	mov	rax, QWORD PTR 24[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L7
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L7:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE53:
	.size	FLA_Clock, .-FLA_Clock
	.globl	generate_random_persons
	.type	generate_random_persons, @function
generate_random_persons:
.LFB54:
	.cfi_startproc
	endbr64
	push	r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	push	r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	push	rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	push	rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	sub	rsp, 8
	.cfi_def_cfa_offset 48
	mov	ebp, edi
	movsx	rdi, edi
	sal	rdi, 5
	call	malloc@PLT
	mov	r12, rax
	mov	edi, 0
	call	srand@PLT
	lea	rbx, rands[rip]
	lea	r13, 536870912[rbx]
.L9:
	call	rand@PLT
	mov	DWORD PTR [rbx], eax
	add	rbx, 4
	cmp	rbx, r13
	jne	.L9
	test	ebp, ebp
	jle	.L8
	vxorps	xmm1, xmm1, xmm1
	mov	rcx, r12
	mov	edi, 0
	lea	r10, rands[rip]
	lea	r9, first_names[rip]
	lea	r8, last_names[rip]
.L11:
	mov	edx, edi
	sar	edx, 31
	shr	edx, 5
	lea	eax, [rdi+rdx]
	and	eax, 134217727
	sub	eax, edx
	cdqe
	mov	edx, DWORD PTR [r10+rax*4]
	mov	esi, edx
	sar	esi, 31
	mov	r11d, esi
	shr	r11d, 30
	lea	eax, [rdx+r11]
	and	eax, 3
	sub	eax, r11d
	cdqe
	sal	rax, 4
	add	rax, r9
	mov	QWORD PTR [rcx], rax
	mov	eax, edx
	sar	eax, 10
	add	eax, r11d
	and	eax, 3
	sub	eax, r11d
	cdqe
	sal	rax, 4
	add	rax, r8
	mov	QWORD PTR 8[rcx], rax
	mov	eax, edx
	sar	eax, 20
	and	eax, 1
	mov	BYTE PTR 16[rcx], al
	test	dl, 7
	sete	BYTE PTR 17[rcx]
	mov	r11d, esi
	shr	r11d, 25
	lea	eax, [rdx+r11]
	and	eax, 127
	sub	eax, r11d
	mov	DWORD PTR 20[rcx], eax
	shr	esi, 22
	lea	eax, [rdx+rsi]
	and	eax, 1023
	sub	eax, esi
	vcvtsi2ss	xmm0, xmm1, eax
	vmovss	DWORD PTR 24[rcx], xmm0
	lea	eax, 1023[rdx]
	test	edx, edx
	cmovns	eax, edx
	mov	edx, eax
	sar	edx, 10
	sar	eax, 31
	shr	eax, 22
	add	edx, eax
	and	edx, 1023
	sub	edx, eax
	vcvtsi2ss	xmm0, xmm1, edx
	vmovss	DWORD PTR 28[rcx], xmm0
	add	edi, 1
	add	rcx, 32
	cmp	ebp, edi
	jne	.L11
.L8:
	mov	rax, r12
	add	rsp, 8
	.cfi_def_cfa_offset 40
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE54:
	.size	generate_random_persons, .-generate_random_persons
	.globl	generate_random_requests
	.type	generate_random_requests, @function
generate_random_requests:
.LFB55:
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
	sub	rsp, 24
	.cfi_def_cfa_offset 80
	mov	DWORD PTR 4[rsp], edi
	mov	r13d, esi
	movsx	rdi, edi
	sal	rdi, 3
	call	malloc@PLT
	mov	r14, rax
	movsx	rdi, r13d
	sal	rdi, 5
	call	malloc@PLT
	mov	QWORD PTR 8[rsp], rax
	test	r13d, r13d
	jle	.L15
	mov	rbx, rax
	mov	ebp, 0
	lea	r15, rands[rip]
	jmp	.L18
.L17:
	call	rand@PLT
	mov	al, 0
	mov	edx, 0
	div	DWORD PTR 4[rsp]
	mov	DWORD PTR [rbx], r12d
	mov	eax, edx
	mov	QWORD PTR 8[rbx], rax
	mov	DWORD PTR 16[rbx], 20
	mov	edx, edx
	lea	rax, [r14+rdx*8]
	mov	QWORD PTR 24[rbx], rax
	add	ebp, 1
	add	rbx, 32
	cmp	r13d, ebp
	je	.L15
.L18:
	mov	edx, ebp
	sar	edx, 31
	shr	edx, 5
	lea	eax, 0[rbp+rdx]
	and	eax, 134217727
	sub	eax, edx
	cdqe
	mov	edx, DWORD PTR [r15+rax*4]
	movsx	rax, edx
	imul	rax, rax, 1374389535
	sar	rax, 37
	mov	ecx, edx
	sar	ecx, 31
	sub	eax, ecx
	imul	ecx, eax, 100
	mov	eax, edx
	sub	eax, ecx
	mov	r12d, 3
	cmp	eax, 69
	jle	.L17
	cmp	eax, 80
	setg	r12b
	movzx	r12d, r12b
	jmp	.L17
.L15:
	mov	rax, QWORD PTR 8[rsp]
	add	rsp, 24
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
.LFE55:
	.size	generate_random_requests, .-generate_random_requests
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC2:
	.string	"Total"
.LC3:
	.string	"Sum individual"
.LC4:
	.string	"Expected"
.LC5:
	.string	"%20s\t%20s\t%20s\n"
.LC6:
	.string	"%20u\t%20u\t%20u\n"
	.text
	.globl	report_accesses_and_clear
	.type	report_accesses_and_clear, @function
report_accesses_and_clear:
.LFB56:
	.cfi_startproc
	endbr64
	push	r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	push	r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	push	rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	push	rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	sub	rsp, 8
	.cfi_def_cfa_offset 48
	mov	rbx, rdi
	mov	ebp, esi
	call	db_total_accesses@PLT
	mov	r13d, eax
	mov	rdi, rbx
	call	db_sum_individual_accesses@PLT
	mov	r12d, eax
	lea	r8, .LC2[rip]
	lea	rcx, .LC3[rip]
	lea	rdx, .LC4[rip]
	lea	rsi, .LC5[rip]
	mov	edi, 2
	mov	eax, 0
	call	__printf_chk@PLT
	lea	edx, 0[0+rbp*4]
	mov	r8d, r13d
	mov	ecx, r12d
	lea	rsi, .LC6[rip]
	mov	edi, 2
	mov	eax, 0
	call	__printf_chk@PLT
	mov	rdi, rbx
	call	db_clear_accesses@PLT
	add	rsp, 8
	.cfi_def_cfa_offset 40
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE56:
	.size	report_accesses_and_clear, .-report_accesses_and_clear
	.section	.rodata.str1.1
.LC7:
	.string	"N = %d\n"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC8:
	.string	"Common, ask for something bigger please..."
	.section	.rodata.str1.1
.LC9:
	.string	"Num elements: %lu\n"
.LC10:
	.string	"Size of Person: %lu bytes\n"
	.section	.rodata.str1.8
	.align 8
.LC11:
	.string	"More that 4GB requested... be reasonable please."
	.section	.rodata.str1.1
.LC12:
	.string	"Total data size: %lu Mo\n"
.LC13:
	.string	"Total data size: %lu Ko\n"
.LC14:
	.string	"\n======= SIMD ======="
.LC18:
	.string	"max_age"
	.section	.rodata.str1.8
	.align 8
.LC19:
	.string	"%-30s: %10.4lf ms\t %6.2lf ns / op\n"
	.section	.rodata.str1.1
.LC22:
	.string	"min_dist"
.LC25:
	.string	"min_dist_simd"
.LC26:
	.string	"closest"
	.section	.rodata.str1.8
	.align 8
.LC27:
	.string	"Results of queries: (max-age: %d) (min-dist: %.2f) (closest: %ld) \n"
	.align 8
.LC28:
	.string	"\n======= Multithreading (%d threads) =======\n"
	.section	.rodata.str1.1
.LC30:
	.string	"many_requests"
.LC31:
	.string	"many_requests_par"
.LC32:
	.string	"many_requests_par_split"
	.section	.rodata.str1.8
	.align 8
.LC33:
	.string	"\nExecution successful, exiting."
	.text
	.globl	main
	.type	main, @function
main:
.LFB57:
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
	sub	rsp, 32
	.cfi_def_cfa_offset 80
	cmp	edi, 1
	jg	.L63
	mov	edx, 24
	lea	rsi, .LC7[rip]
	mov	edi, 2
	mov	eax, 0
	call	__printf_chk@PLT
	mov	edx, 16777216
	lea	rsi, .LC9[rip]
	mov	edi, 2
	mov	eax, 0
	call	__printf_chk@PLT
	mov	edx, 32
	lea	rsi, .LC10[rip]
	mov	edi, 2
	mov	eax, 0
	call	__printf_chk@PLT
	mov	edx, 536870912
	mov	r13d, 16777216
.L54:
	shr	rdx, 20
	lea	rsi, .LC12[rip]
	mov	edi, 2
	mov	eax, 0
	call	__printf_chk@PLT
.L30:
	mov	r14d, r13d
	mov	edi, r13d
	call	generate_random_persons
	mov	rbp, rax
	mov	esi, r13d
	mov	rdi, rax
	call	db_init@PLT
	mov	rbx, rax
	mov	rdi, rbp
	call	free@PLT
	lea	rdi, .LC14[rip]
	call	puts@PLT
	mov	ebp, 0
	mov	QWORD PTR 8[rsp], 0x000000000
.L33:
	mov	eax, 0
	call	FLA_Clock
	vmovsd	QWORD PTR [rsp], xmm0
	mov	rdi, rbx
	call	db_max_age@PLT
	mov	r12d, eax
	mov	eax, 0
	call	FLA_Clock
	vsubsd	xmm0, xmm0, QWORD PTR [rsp]
	test	ebp, ebp
	jle	.L31
	vdivsd	xmm0, xmm0, QWORD PTR .LC15[rip]
	vaddsd	xmm3, xmm0, QWORD PTR 8[rsp]
	vmovsd	QWORD PTR 8[rsp], xmm3
	add	ebp, 1
	cmp	ebp, 4
	jne	.L33
	vxorps	xmm0, xmm0, xmm0
	test	r13, r13
	js	.L34
	vcvtsi2sd	xmm0, xmm0, r13
	vmovsd	QWORD PTR 16[rsp], xmm0
.L35:
	vmovsd	xmm6, QWORD PTR 8[rsp]
	vdivsd	xmm1, xmm6, QWORD PTR 16[rsp]
	vmulsd	xmm0, xmm6, QWORD PTR .LC17[rip]
	vmulsd	xmm1, xmm1, QWORD PTR .LC16[rip]
	lea	rdx, .LC18[rip]
	lea	rsi, .LC19[rip]
	mov	edi, 2
	mov	eax, 2
	call	__printf_chk@PLT
	mov	ebp, 0
	mov	QWORD PTR 8[rsp], 0x000000000
.L38:
	mov	eax, 0
	call	FLA_Clock
	vmovsd	QWORD PTR [rsp], xmm0
	vmovss	xmm1, DWORD PTR .LC20[rip]
	vmovss	xmm0, DWORD PTR .LC21[rip]
	mov	rdi, rbx
	call	db_min_dist@PLT
	vmovss	DWORD PTR 28[rsp], xmm0
	mov	eax, 0
	call	FLA_Clock
	vsubsd	xmm0, xmm0, QWORD PTR [rsp]
	test	ebp, ebp
	jle	.L36
	vdivsd	xmm0, xmm0, QWORD PTR .LC15[rip]
	vaddsd	xmm5, xmm0, QWORD PTR 8[rsp]
	vmovsd	QWORD PTR 8[rsp], xmm5
	add	ebp, 1
	cmp	ebp, 4
	jne	.L38
	vdivsd	xmm1, xmm5, QWORD PTR 16[rsp]
	vmulsd	xmm0, xmm5, QWORD PTR .LC17[rip]
	vmulsd	xmm1, xmm1, QWORD PTR .LC16[rip]
	lea	rdx, .LC22[rip]
	lea	rsi, .LC19[rip]
	mov	edi, 2
	mov	eax, 2
	call	__printf_chk@PLT
	mov	ebp, 0
	mov	QWORD PTR 8[rsp], 0x000000000
.L41:
	mov	eax, 0
	call	FLA_Clock
	vmovsd	QWORD PTR [rsp], xmm0
	vmovsd	xmm1, QWORD PTR .LC23[rip]
	vmovsd	xmm0, QWORD PTR .LC24[rip]
	mov	rdi, rbx
	mov	eax, 2
	call	db_min_dist_simd@PLT
	mov	eax, 0
	call	FLA_Clock
	vsubsd	xmm0, xmm0, QWORD PTR [rsp]
	test	ebp, ebp
	jle	.L39
	vdivsd	xmm0, xmm0, QWORD PTR .LC15[rip]
	vaddsd	xmm7, xmm0, QWORD PTR 8[rsp]
	vmovsd	QWORD PTR 8[rsp], xmm7
	add	ebp, 1
	cmp	ebp, 4
	jne	.L41
	vdivsd	xmm1, xmm7, QWORD PTR 16[rsp]
	vmulsd	xmm0, xmm7, QWORD PTR .LC17[rip]
	vmulsd	xmm1, xmm1, QWORD PTR .LC16[rip]
	lea	rdx, .LC25[rip]
	lea	rsi, .LC19[rip]
	mov	edi, 2
	mov	eax, 2
	call	__printf_chk@PLT
	mov	ebp, 0
	mov	QWORD PTR [rsp], 0x000000000
.L44:
	mov	eax, 0
	call	FLA_Clock
	vmovsd	QWORD PTR 8[rsp], xmm0
	vmovss	xmm1, DWORD PTR .LC20[rip]
	vmovss	xmm0, DWORD PTR .LC21[rip]
	mov	rdi, rbx
	call	db_closest@PLT
	mov	r13, rax
	mov	eax, 0
	call	FLA_Clock
	vsubsd	xmm0, xmm0, QWORD PTR 8[rsp]
	test	ebp, ebp
	jle	.L42
	vdivsd	xmm0, xmm0, QWORD PTR .LC15[rip]
	vaddsd	xmm4, xmm0, QWORD PTR [rsp]
	vmovsd	QWORD PTR [rsp], xmm4
	add	ebp, 1
	cmp	ebp, 4
	jne	.L44
	vdivsd	xmm1, xmm4, QWORD PTR 16[rsp]
	vmulsd	xmm0, xmm4, QWORD PTR .LC17[rip]
	vmulsd	xmm1, xmm1, QWORD PTR .LC16[rip]
	lea	rdx, .LC26[rip]
	lea	rsi, .LC19[rip]
	mov	edi, 2
	mov	eax, 2
	call	__printf_chk@PLT
	vcvtss2sd	xmm0, xmm0, DWORD PTR 28[rsp]
	mov	rcx, r13
	mov	edx, r12d
	lea	rsi, .LC27[rip]
	mov	edi, 2
	mov	eax, 1
	call	__printf_chk@PLT
	mov	edx, 4
	lea	rsi, .LC28[rip]
	mov	edi, 2
	mov	eax, 0
	call	__printf_chk@PLT
	mov	esi, 10485760
	mov	edi, r14d
	call	generate_random_requests
	mov	rbp, rax
	mov	r12d, 0
	mov	QWORD PTR [rsp], 0x000000000
.L47:
	mov	eax, 0
	call	FLA_Clock
	vmovsd	QWORD PTR 8[rsp], xmm0
	mov	edx, 10485760
	mov	rsi, rbp
	mov	rdi, rbx
	call	db_process_many_requests@PLT
	mov	eax, 0
	call	FLA_Clock
	vsubsd	xmm0, xmm0, QWORD PTR 8[rsp]
	test	r12d, r12d
	jle	.L45
	vdivsd	xmm0, xmm0, QWORD PTR .LC15[rip]
	vaddsd	xmm6, xmm0, QWORD PTR [rsp]
	vmovsd	QWORD PTR [rsp], xmm6
	add	r12d, 1
	cmp	r12d, 4
	jne	.L47
	vdivsd	xmm1, xmm6, QWORD PTR .LC29[rip]
	vmulsd	xmm0, xmm6, QWORD PTR .LC17[rip]
	vmulsd	xmm1, xmm1, QWORD PTR .LC16[rip]
	lea	rdx, .LC30[rip]
	lea	rsi, .LC19[rip]
	mov	edi, 2
	mov	eax, 2
	call	__printf_chk@PLT
	mov	esi, 10485760
	mov	rdi, rbx
	call	report_accesses_and_clear
	mov	r12d, 0
	mov	QWORD PTR [rsp], 0x000000000
.L50:
	mov	eax, 0
	call	FLA_Clock
	vmovsd	QWORD PTR 8[rsp], xmm0
	mov	r8d, 0
	mov	ecx, 4
	mov	edx, 10485760
	mov	rsi, rbp
	mov	rdi, rbx
	call	db_process_many_requests_parallel@PLT
	mov	eax, 0
	call	FLA_Clock
	vsubsd	xmm0, xmm0, QWORD PTR 8[rsp]
	test	r12d, r12d
	jle	.L48
	vdivsd	xmm0, xmm0, QWORD PTR .LC15[rip]
	vaddsd	xmm2, xmm0, QWORD PTR [rsp]
	vmovsd	QWORD PTR [rsp], xmm2
	add	r12d, 1
	cmp	r12d, 4
	jne	.L50
	vdivsd	xmm1, xmm2, QWORD PTR .LC29[rip]
	vmulsd	xmm0, xmm2, QWORD PTR .LC17[rip]
	vmulsd	xmm1, xmm1, QWORD PTR .LC16[rip]
	lea	rdx, .LC31[rip]
	lea	rsi, .LC19[rip]
	mov	edi, 2
	mov	eax, 2
	call	__printf_chk@PLT
	mov	esi, 10485760
	mov	rdi, rbx
	call	report_accesses_and_clear
	mov	r12d, 0
	mov	QWORD PTR 8[rsp], 0x000000000
.L53:
	mov	eax, 0
	call	FLA_Clock
	vmovsd	QWORD PTR [rsp], xmm0
	mov	r8d, 1
	mov	ecx, 4
	mov	edx, 10485760
	mov	rsi, rbp
	mov	rdi, rbx
	call	db_process_many_requests_parallel@PLT
	mov	eax, 0
	call	FLA_Clock
	vsubsd	xmm0, xmm0, QWORD PTR [rsp]
	test	r12d, r12d
	jle	.L51
	vdivsd	xmm0, xmm0, QWORD PTR .LC15[rip]
	vaddsd	xmm4, xmm0, QWORD PTR 8[rsp]
	vmovsd	QWORD PTR 8[rsp], xmm4
	add	r12d, 1
	cmp	r12d, 4
	jne	.L53
	vdivsd	xmm1, xmm4, QWORD PTR .LC29[rip]
	vmulsd	xmm0, xmm4, QWORD PTR .LC17[rip]
	vmulsd	xmm1, xmm1, QWORD PTR .LC16[rip]
	lea	rdx, .LC32[rip]
	lea	rsi, .LC19[rip]
	mov	edi, 2
	mov	eax, 2
	call	__printf_chk@PLT
	mov	esi, 10485760
	mov	rdi, rbx
	call	report_accesses_and_clear
	lea	rdi, .LC33[rip]
	call	puts@PLT
	mov	eax, 0
.L24:
	add	rsp, 32
	.cfi_remember_state
	.cfi_def_cfa_offset 48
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
.L63:
	.cfi_restore_state
	mov	rdi, QWORD PTR 8[rsi]
	mov	edx, 10
	mov	esi, 0
	call	strtol@PLT
	mov	rbx, rax
	mov	edx, eax
	lea	rsi, .LC7[rip]
	mov	edi, 2
	mov	eax, 0
	call	__printf_chk@PLT
	mov	r13d, 1
	mov	ecx, ebx
	sal	r13, cl
	cmp	r13, 63
	ja	.L26
	lea	rdi, .LC8[rip]
	call	puts@PLT
	mov	eax, 1
	jmp	.L24
.L26:
	mov	rdx, r13
	lea	rsi, .LC9[rip]
	mov	edi, 2
	mov	eax, 0
	call	__printf_chk@PLT
	mov	edx, 32
	lea	rsi, .LC10[rip]
	mov	edi, 2
	mov	eax, 0
	call	__printf_chk@PLT
	mov	edx, 32
	mov	ecx, ebx
	sal	rdx, cl
	movabs	rax, 4294967296
	cmp	rax, rdx
	jb	.L64
	cmp	rdx, 1048576
	ja	.L54
	shr	rdx, 10
	lea	rsi, .LC13[rip]
	mov	edi, 2
	mov	eax, 0
	call	__printf_chk@PLT
	jmp	.L30
.L64:
	lea	rdi, .LC11[rip]
	call	puts@PLT
	mov	eax, 1
	jmp	.L24
.L34:
	mov	rax, r13
	shr	rax
	and	r13d, 1
	or	rax, r13
	vcvtsi2sd	xmm0, xmm0, rax
	vaddsd	xmm7, xmm0, xmm0
	vmovsd	QWORD PTR 16[rsp], xmm7
	jmp	.L35
.L51:
	add	r12d, 1
	jmp	.L53
.L48:
	add	r12d, 1
	jmp	.L50
.L45:
	add	r12d, 1
	jmp	.L47
.L42:
	add	ebp, 1
	jmp	.L44
.L39:
	add	ebp, 1
	jmp	.L41
.L36:
	add	ebp, 1
	jmp	.L38
.L31:
	add	ebp, 1
	jmp	.L33
	.cfi_endproc
.LFE57:
	.size	main, .-main
	.globl	rands
	.bss
	.align 32
	.type	rands, @object
	.size	rands, 536870912
rands:
	.zero	536870912
	.globl	last_names
	.data
	.align 32
	.type	last_names, @object
	.size	last_names, 64
last_names:
	.string	"Bombadil"
	.zero	7
	.string	"Potter"
	.zero	9
	.string	"Jedusor"
	.zero	8
	.string	"Dumbledore"
	.zero	5
	.globl	first_names
	.align 32
	.type	first_names, @object
	.size	first_names, 64
first_names:
	.string	"Tom"
	.zero	12
	.string	"Arthur"
	.zero	9
	.string	"Harry"
	.zero	10
	.string	"Felix"
	.zero	10
	.globl	gtod_ref_time_sec
	.bss
	.align 8
	.type	gtod_ref_time_sec, @object
	.size	gtod_ref_time_sec, 8
gtod_ref_time_sec:
	.zero	8
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC1:
	.long	-400107883
	.long	1041313291
	.align 8
.LC15:
	.long	0
	.long	1074266112
	.align 8
.LC16:
	.long	536870912
	.long	1107468383
	.align 8
.LC17:
	.long	0
	.long	1083129856
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC20:
	.long	-1073322394
	.align 4
.LC21:
	.long	-1081291571
	.section	.rodata.cst8
	.align 8
.LC23:
	.long	-858993459
	.long	-1073689396
	.align 8
.LC24:
	.long	-1717986918
	.long	-1074685543
	.align 8
.LC29:
	.long	0
	.long	1097072640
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
