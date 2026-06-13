	.build_version macos, 26, 0	sdk_version 26, 5
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_db_init                        ; -- Begin function db_init
	.p2align	2
_db_init:                               ; @db_init
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #64
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x21, x1
	mov	x20, x0
	mov	w0, #16                         ; =0x10
	bl	_malloc
	mov	x19, x0
	str	w21, [x0, #8]
	sbfiz	x0, x21, #5, #32
	bl	_malloc
	neg	w8, w0
	and	x8, x8, #0x3f
	add	x8, x8, x0
	str	x8, [x19]
	cmp	w21, #1
	b.lt	LBB0_3
; %bb.1:
	mov	w9, w21
	mov	x10, x8
LBB0_2:                                 ; =>This Inner Loop Header: Depth=1
	ldp	q0, q1, [x20], #32
	stp	q0, q1, [x10], #32
	subs	x9, x9, #1
	b.ne	LBB0_2
LBB0_3:
	add	x20, x8, #32
	and	x9, x8, #0x3f
	stp	x8, x9, [sp]
Lloh0:
	adrp	x0, l_.str@PAGE
Lloh1:
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	and	x8, x20, #0x3f
	stp	x20, x8, [sp]
Lloh2:
	adrp	x0, l_.str.1@PAGE
Lloh3:
	add	x0, x0, l_.str.1@PAGEOFF
	bl	_printf
	mov	w8, #32                         ; =0x20
	str	x8, [sp]
Lloh4:
	adrp	x0, l_.str.2@PAGE
Lloh5:
	add	x0, x0, l_.str.2@PAGEOFF
	bl	_printf
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	ret
	.loh AdrpAdd	Lloh4, Lloh5
	.loh AdrpAdd	Lloh2, Lloh3
	.loh AdrpAdd	Lloh0, Lloh1
	.cfi_endproc
                                        ; -- End function
	.globl	_db_get                         ; -- Begin function db_get
	.p2align	2
_db_get:                                ; @db_get
	.cfi_startproc
; %bb.0:
	ldr	x9, [x0]
	add	x9, x9, x1, lsl #5
	ldp	q0, q1, [x9]
	stp	q0, q1, [x8]
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_db_count_male                  ; -- Begin function db_count_male
	.p2align	2
_db_count_male:                         ; @db_count_male
	.cfi_startproc
; %bb.0:
	ldr	w9, [x0, #8]
	cmp	w9, #1
	b.lt	LBB2_4
; %bb.1:
	mov	x8, x0
	mov	w0, #0                          ; =0x0
	ldr	x8, [x8]
	add	x8, x8, #16
LBB2_2:                                 ; =>This Inner Loop Header: Depth=1
	ldrb	w10, [x8], #32
	cmp	w10, #1
	cinc	w0, w0, eq
	subs	x9, x9, #1
	b.ne	LBB2_2
; %bb.3:
	ret
LBB2_4:
	mov	w0, #0                          ; =0x0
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
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	b	_free
	.cfi_endproc
                                        ; -- End function
	.globl	_db_max_age                     ; -- Begin function db_max_age
	.p2align	2
_db_max_age:                            ; @db_max_age
	.cfi_startproc
; %bb.0:
	ldr	w9, [x0, #8]
	cmp	w9, #1
	b.lt	LBB4_4
; %bb.1:
	mov	x8, x0
	mov	w0, #0                          ; =0x0
	ldr	x8, [x8]
	add	x8, x8, #20
LBB4_2:                                 ; =>This Inner Loop Header: Depth=1
	ldr	w10, [x8], #32
	cmp	w10, w0
	csel	w0, w10, w0, hi
	subs	x9, x9, #1
	b.ne	LBB4_2
; %bb.3:
	ret
LBB4_4:
	mov	w0, #0                          ; =0x0
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_db_oldest                      ; -- Begin function db_oldest
	.p2align	2
_db_oldest:                             ; @db_oldest
	.cfi_startproc
; %bb.0:
	ldr	w8, [x0, #8]
	cmp	w8, #1
	b.lt	LBB5_4
; %bb.1:
	mov	x9, #0                          ; =0x0
	mov	w10, #0                         ; =0x0
	ldr	x11, [x0]
	add	x11, x11, #20
	mov	x0, #-1                         ; =0xffffffffffffffff
LBB5_2:                                 ; =>This Inner Loop Header: Depth=1
	ldr	w12, [x11], #32
	cmp	w12, w10
	csel	w10, w12, w10, hi
	csel	x0, x0, x9, lo
	add	x9, x9, #1
	cmp	x8, x9
	b.ne	LBB5_2
; %bb.3:
	ret
LBB5_4:
	mov	x0, #-1                         ; =0xffffffffffffffff
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_db_closest                     ; -- Begin function db_closest
	.p2align	2
_db_closest:                            ; @db_closest
	.cfi_startproc
; %bb.0:
	ldr	w8, [x0, #8]
	cmp	w8, #1
	b.lt	LBB6_4
; %bb.1:
	mov	x9, #0                          ; =0x0
	ldr	x10, [x0]
	add	x11, x10, #28
	mov	w10, #-1                        ; =0xffffffff
	mov	w12, #2139095040                ; =0x7f800000
	fmov	s2, w12
LBB6_2:                                 ; =>This Inner Loop Header: Depth=1
	ldp	s3, s4, [x11, #-4]
	fsub	s3, s0, s3
	fsub	s4, s1, s4
	fmul	s4, s4, s4
	fmadd	s3, s3, s3, s4
	fsqrt	s3, s3
	fcmp	s3, s2
	csel	w10, w9, w10, mi
	fcsel	s2, s3, s2, mi
	add	x9, x9, #1
	add	x11, x11, #32
	cmp	x8, x9
	b.ne	LBB6_2
; %bb.3:
	sxtw	x0, w10
	ret
LBB6_4:
	mov	x0, #-1                         ; =0xffffffffffffffff
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_db_count_female_muggles        ; -- Begin function db_count_female_muggles
	.p2align	2
_db_count_female_muggles:               ; @db_count_female_muggles
	.cfi_startproc
; %bb.0:
	ldr	w9, [x0, #8]
	cmp	w9, #1
	b.lt	LBB7_5
; %bb.1:
	mov	x8, x0
	mov	w0, #0                          ; =0x0
	ldr	x8, [x8]
	add	x8, x8, #17
	b	LBB7_3
LBB7_2:                                 ;   in Loop: Header=BB7_3 Depth=1
	add	x8, x8, #32
	subs	x9, x9, #1
	b.eq	LBB7_6
LBB7_3:                                 ; =>This Inner Loop Header: Depth=1
	ldurb	w10, [x8, #-1]
	cmp	w10, #1
	b.eq	LBB7_2
; %bb.4:                                ;   in Loop: Header=BB7_3 Depth=1
	ldrb	w10, [x8]
	cmp	w10, #0
	cinc	w0, w0, eq
	b	LBB7_2
LBB7_5:
	mov	w0, #0                          ; =0x0
LBB7_6:
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"Address of person[0]: %lu, offset in cache line: %lu\n"

l_.str.1:                               ; @.str.1
	.asciz	"Address of person[1]: %lu, offset in cache line: %lu\n"

l_.str.2:                               ; @.str.2
	.asciz	"Size of Person: %lu\n"

.subsections_via_symbols
