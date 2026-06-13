	.build_version macos, 26, 0	sdk_version 26, 5
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_malloc_aligned                 ; -- Begin function malloc_aligned
	.p2align	2
_malloc_aligned:                        ; @malloc_aligned
	.cfi_startproc
; %bb.0:
	and	x8, x0, #0xffffffffffffffe0
	add	x1, x8, #32
	mov	w0, #32                         ; =0x20
	b	_aligned_alloc
	.cfi_endproc
                                        ; -- End function
	.globl	_db_init                        ; -- Begin function db_init
	.p2align	2
_db_init:                               ; @db_init
	.cfi_startproc
; %bb.0:
	stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	mov	x23, x1
	mov	x22, x0
	mov	w0, #64                         ; =0x40
	bl	_malloc
	mov	x27, x0
	sxtw	x24, w23
	sbfiz	x8, x23, #3, #32
	and	x20, x8, #0xffffffffffffffe0
	add	x1, x20, #32
	mov	w0, #32                         ; =0x20
	bl	_aligned_alloc
	mov	x19, x0
	str	x0, [x27]
	add	x1, x20, #32
	mov	w0, #32                         ; =0x20
	bl	_aligned_alloc
	mov	x20, x0
	str	x0, [x27, #8]
	sbfiz	x8, x23, #2, #32
	and	x28, x8, #0xffffffffffffffe0
	add	x1, x28, #32
	mov	w0, #32                         ; =0x20
	bl	_aligned_alloc
	mov	x21, x0
	str	x0, [x27, #16]
	and	x25, x24, #0xffffffffffffffe0
	add	x1, x25, #32
	mov	w0, #32                         ; =0x20
	bl	_aligned_alloc
	mov	x24, x0
	str	x0, [x27, #24]
	add	x1, x25, #32
	mov	w0, #32                         ; =0x20
	bl	_aligned_alloc
	mov	x25, x0
	str	x0, [x27, #32]
	add	x1, x28, #32
	mov	w0, #32                         ; =0x20
	bl	_aligned_alloc
	mov	x26, x0
	str	x0, [x27, #40]
	add	x1, x28, #32
	mov	w0, #32                         ; =0x20
	bl	_aligned_alloc
	str	x0, [x27, #48]
	str	w23, [x27, #56]
	cmp	w23, #1
	b.lt	LBB1_3
; %bb.1:
	mov	x8, x0
	mov	x9, #0                          ; =0x0
	mov	w10, w23
	add	x11, x22, #16
LBB1_2:                                 ; =>This Inner Loop Header: Depth=1
	ldp	s0, s1, [x11, #8]
	str	s0, [x26, x9, lsl #2]
	ldp	x12, x13, [x11, #-16]
	str	x12, [x19, x9, lsl #3]
	str	x13, [x20, x9, lsl #3]
	ldr	w12, [x11, #4]
	str	w12, [x21, x9, lsl #2]
	ldrb	w12, [x11]
	strb	w12, [x24, x9]
	ldrb	w12, [x11, #1]
	strb	w12, [x25, x9]
	str	s1, [x8, x9, lsl #2]
	add	x9, x9, #1
	add	x11, x11, #32
	cmp	x10, x9
	b.ne	LBB1_2
LBB1_3:
	mov	x0, x27
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_db_free                        ; -- Begin function db_free
	.p2align	2
_db_free:                               ; @db_free
	.cfi_startproc
; %bb.0:
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
	ldr	x0, [x0]
	bl	_free
	ldr	x0, [x19, #8]
	bl	_free
	ldr	x0, [x19, #16]
	bl	_free
	ldr	x0, [x19, #24]
	bl	_free
	ldr	x0, [x19, #32]
	bl	_free
	ldr	x0, [x19, #40]
	bl	_free
	ldr	x0, [x19, #48]
	bl	_free
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	b	_free
	.cfi_endproc
                                        ; -- End function
	.globl	_db_get                         ; -- Begin function db_get
	.p2align	2
_db_get:                                ; @db_get
	.cfi_startproc
; %bb.0:
	ldp	x9, x10, [x0]
	ldr	x9, [x9, x1, lsl #3]
	ldr	x10, [x10, x1, lsl #3]
	ldp	x12, x11, [x0, #16]
	ldrb	w11, [x11, x1]
	stp	x9, x10, [x8]
	strb	w11, [x8, #16]
	ldp	x9, x10, [x0, #32]
	ldrb	w9, [x9, x1]
	strb	w9, [x8, #17]
	ldr	s0, [x10, x1, lsl #2]
	strh	wzr, [x8, #18]
	ldr	w9, [x12, x1, lsl #2]
	str	w9, [x8, #20]
	ldr	x9, [x0, #48]
	ldr	s1, [x9, x1, lsl #2]
	stp	s0, s1, [x8, #24]
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_db_count_male                  ; -- Begin function db_count_male
	.p2align	2
_db_count_male:                         ; @db_count_male
	.cfi_startproc
; %bb.0:
	ldr	w8, [x0, #56]
	cmp	w8, #1
	b.lt	LBB4_4
; %bb.1:
	mov	x11, #0                         ; =0x0
	mov	w9, #0                          ; =0x0
	mov	w10, #0                         ; =0x0
	mov	w12, #0                         ; =0x0
	mov	w13, #0                         ; =0x0
	ldr	x14, [x0, #24]
	add	x14, x14, #3
LBB4_2:                                 ; =>This Inner Loop Header: Depth=1
	ldurb	w15, [x14, #-3]
	add	w13, w13, w15
	ldurb	w15, [x14, #-2]
	add	w12, w12, w15
	ldurb	w15, [x14, #-1]
	add	w10, w10, w15
	ldrb	w15, [x14], #4
	add	w9, w9, w15
	add	x11, x11, #4
	cmp	x11, x8
	b.lo	LBB4_2
; %bb.3:
	add	w8, w12, w13
	add	w9, w10, w9
	add	w0, w8, w9
	ret
LBB4_4:
	mov	w0, #0                          ; =0x0
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_db_max_age                     ; -- Begin function db_max_age
	.p2align	2
_db_max_age:                            ; @db_max_age
	.cfi_startproc
; %bb.0:
	mov	w0, #0                          ; =0x0
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_db_oldest                      ; -- Begin function db_oldest
	.p2align	2
_db_oldest:                             ; @db_oldest
	.cfi_startproc
; %bb.0:
	mov	x0, #-1                         ; =0xffffffffffffffff
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_db_closest                     ; -- Begin function db_closest
	.p2align	2
_db_closest:                            ; @db_closest
	.cfi_startproc
; %bb.0:
	mov	x0, #-1                         ; =0xffffffffffffffff
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_db_count_female_muggles        ; -- Begin function db_count_female_muggles
	.p2align	2
_db_count_female_muggles:               ; @db_count_female_muggles
	.cfi_startproc
; %bb.0:
	mov	w0, #0                          ; =0x0
	ret
	.cfi_endproc
                                        ; -- End function
.subsections_via_symbols
