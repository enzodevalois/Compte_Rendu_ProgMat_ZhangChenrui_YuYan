	.build_version macos, 26, 0	sdk_version 26, 5
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_FLA_Clock                      ; -- Begin function FLA_Clock
	.p2align	2
_FLA_Clock:                             ; @FLA_Clock
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #32
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	x1, sp
	mov	w0, #6                          ; =0x6
	bl	_clock_gettime
	adrp	x8, _gtod_ref_time_sec@PAGE
	ldr	d0, [x8, _gtod_ref_time_sec@PAGEOFF]
	fcmp	d0, #0.0
	b.ne	LBB0_2
; %bb.1:
	ldr	d0, [sp]
	scvtf	d0, d0
	str	d0, [x8, _gtod_ref_time_sec@PAGEOFF]
LBB0_2:
	ldp	d0, d1, [sp]
	scvtf	d0, d0
	ldr	d2, [x8, _gtod_ref_time_sec@PAGEOFF]
	fsub	d0, d0, d2
	scvtf	d1, d1
	mov	x8, #54933                      ; =0xd695
	movk	x8, #59430, lsl #16
	movk	x8, #11787, lsl #32
	movk	x8, #15889, lsl #48
	fmov	d2, x8
	fmadd	d0, d1, d2, d0
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #32
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_generate_random_persons        ; -- Begin function generate_random_persons
	.p2align	2
_generate_random_persons:               ; @generate_random_persons
	.cfi_startproc
; %bb.0:
	stp	x24, x23, [sp, #-64]!           ; 16-byte Folded Spill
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
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x20, x0
	sbfiz	x0, x20, #5, #32
	bl	_malloc
	mov	x19, x0
	mov	w0, #0                          ; =0x0
	bl	_srand
Lloh0:
	adrp	x21, _rands@GOTPAGE
Lloh1:
	ldr	x21, [x21, _rands@GOTPAGEOFF]
	mov	w22, #134217728                 ; =0x8000000
	mov	x23, x21
LBB1_1:                                 ; =>This Inner Loop Header: Depth=1
	bl	_rand
	str	w0, [x23], #4
	subs	x22, x22, #1
	b.ne	LBB1_1
; %bb.2:
	cmp	w20, #1
	b.lt	LBB1_5
; %bb.3:
	mov	x8, #0                          ; =0x0
	mov	w9, w20
	add	x10, x19, #16
Lloh2:
	adrp	x11, _first_names@PAGE
Lloh3:
	add	x11, x11, _first_names@PAGEOFF
Lloh4:
	adrp	x12, _last_names@PAGE
Lloh5:
	add	x12, x12, _last_names@PAGEOFF
LBB1_4:                                 ; =>This Inner Loop Header: Depth=1
	and	x13, x8, #0x7ffffff
	ldr	w13, [x21, x13, lsl #2]
	and	w14, w13, #0x3
	asr	w15, w13, #10
	and	w16, w15, #0x3
	negs	w15, w15
	and	w15, w15, #0x3
	csneg	w15, w16, w15, mi
	negs	w16, w13
	and	w17, w16, #0x3
	csneg	w14, w14, w17, mi
	and	w17, w13, #0x7f
	and	w16, w16, #0x7f
	csneg	w16, w17, w16, mi
	add	w17, w13, #1023
	cmp	w13, #0
	csel	w17, w17, w13, lt
	asr	w0, w17, #10
	and	w17, w17, #0xfffffc00
	sub	w17, w13, w17
	scvtf	s0, w17
	and	w17, w0, #0x3ff
	negs	w0, w0
	and	w0, w0, #0x3ff
	csneg	w17, w17, w0, mi
	scvtf	s1, w17
	add	x14, x11, w14, sxtw #4
	add	x15, x12, w15, sxtw #4
	ubfx	w17, w13, #20, #1
	stp	x14, x15, [x10, #-16]
	strb	w17, [x10]
	tst	w13, #0x7
	cset	w13, eq
	strb	w13, [x10, #1]
	str	w16, [x10, #4]
	stp	s0, s1, [x10, #8]
	add	x8, x8, #1
	add	x10, x10, #32
	cmp	x9, x8
	b.ne	LBB1_4
LBB1_5:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	ret
	.loh AdrpLdrGot	Lloh0, Lloh1
	.loh AdrpAdd	Lloh4, Lloh5
	.loh AdrpAdd	Lloh2, Lloh3
	.cfi_endproc
                                        ; -- End function
	.globl	_main                           ; -- Begin function main
	.p2align	2
_main:                                  ; @main
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #240
	stp	d15, d14, [sp, #80]             ; 16-byte Folded Spill
	stp	d13, d12, [sp, #96]             ; 16-byte Folded Spill
	stp	d11, d10, [sp, #112]            ; 16-byte Folded Spill
	stp	d9, d8, [sp, #128]              ; 16-byte Folded Spill
	stp	x28, x27, [sp, #144]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #160]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #176]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #192]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #208]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #224]            ; 16-byte Folded Spill
	add	x29, sp, #224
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
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	.cfi_offset b10, -120
	.cfi_offset b11, -128
	.cfi_offset b12, -136
	.cfi_offset b13, -144
	.cfi_offset b14, -152
	.cfi_offset b15, -160
	cmp	w0, #2
	b.lt	LBB2_2
; %bb.1:
	ldr	x0, [x1, #8]
	bl	_atoi
	mov	x20, x0
	b	LBB2_3
LBB2_2:
	mov	w20, #24                        ; =0x18
LBB2_3:
	mov	x8, x20
	str	x8, [sp]
Lloh6:
	adrp	x0, l_.str@PAGE
Lloh7:
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	mov	w19, #1                         ; =0x1
	cmp	w20, #6
	b.hs	LBB2_5
; %bb.4:
Lloh8:
	adrp	x0, l_str.18@PAGE
Lloh9:
	add	x0, x0, l_str.18@PAGEOFF
	b	LBB2_68
LBB2_5:
	lsl	x21, x19, x20
	mov	w19, w20
	str	x21, [sp]
Lloh10:
	adrp	x0, l_.str.2@PAGE
Lloh11:
	add	x0, x0, l_.str.2@PAGEOFF
	bl	_printf
	mov	w20, #32                        ; =0x20
	str	x20, [sp]
Lloh12:
	adrp	x0, l_.str.3@PAGE
Lloh13:
	add	x0, x0, l_.str.3@PAGEOFF
	bl	_printf
	lsl	x8, x20, x19
	mov	x9, #4294967296                 ; =0x100000000
	cmp	x8, x9
	b.ls	LBB2_7
; %bb.6:
	mov	w19, #1                         ; =0x1
Lloh14:
	adrp	x0, l_str.17@PAGE
Lloh15:
	add	x0, x0, l_str.17@PAGEOFF
	b	LBB2_68
LBB2_7:
	mov	w9, #10                         ; =0xa
	mov	w10, #20                        ; =0x14
	cmp	x8, #256, lsl #12               ; =1048576
	csel	x9, x10, x9, hi
Lloh16:
	adrp	x10, l_.str.6@PAGE
Lloh17:
	add	x10, x10, l_.str.6@PAGEOFF
Lloh18:
	adrp	x11, l_.str.5@PAGE
Lloh19:
	add	x11, x11, l_.str.5@PAGEOFF
	csel	x0, x11, x10, hi
	lsr	x8, x8, x9
	str	x8, [sp]
	bl	_printf
	mov	x0, x21
	bl	_generate_random_persons
	mov	x20, x0
	mov	x1, x21
	bl	_db_init
	mov	x19, x0
	mov	x0, x20
	bl	_free
	mov	w20, #0                         ; =0x0
	mov	w8, #16777215                   ; =0xffffff
	add	x22, x21, x8
	movi.2d	v8, #0000000000000000
	adrp	x25, _gtod_ref_time_sec@PAGE
	mov	x8, #54933                      ; =0xd695
	movk	x8, #59430, lsl #16
	movk	x8, #11787, lsl #32
	movk	x8, #15889, lsl #48
	fmov	d9, x8
	fmov	d10, #7.00000000
	b	LBB2_9
LBB2_8:                                 ;   in Loop: Header=BB2_9 Depth=1
	add	w20, w20, #1
	cmp	w20, #10
	b.eq	LBB2_17
LBB2_9:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB2_12 Depth 2
	add	x1, sp, #48
	mov	w0, #6                          ; =0x6
	bl	_clock_gettime
	ldr	d0, [x25, _gtod_ref_time_sec@PAGEOFF]
	fcmp	d0, #0.0
	b.ne	LBB2_11
; %bb.10:                               ;   in Loop: Header=BB2_9 Depth=1
	ldr	d0, [sp, #48]
	scvtf	d0, d0
	str	d0, [x25, _gtod_ref_time_sec@PAGEOFF]
LBB2_11:                                ;   in Loop: Header=BB2_9 Depth=1
	mov	x26, #0                         ; =0x0
	ldr	d11, [x25, _gtod_ref_time_sec@PAGEOFF]
	ldp	x24, x23, [sp, #48]
LBB2_12:                                ;   Parent Loop BB2_9 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x8, sp, #48
	and	x1, x22, x26
	mov	x0, x19
	bl	_db_get
	add	x26, x26, #1
	cmp	x26, #2560, lsl #12             ; =10485760
	b.ne	LBB2_12
; %bb.13:                               ;   in Loop: Header=BB2_9 Depth=1
	add	x1, sp, #48
	mov	w0, #6                          ; =0x6
	bl	_clock_gettime
	ldr	d0, [x25, _gtod_ref_time_sec@PAGEOFF]
	fcmp	d0, #0.0
	b.ne	LBB2_15
; %bb.14:                               ;   in Loop: Header=BB2_9 Depth=1
	ldr	d0, [sp, #48]
	scvtf	d0, d0
	str	d0, [x25, _gtod_ref_time_sec@PAGEOFF]
LBB2_15:                                ;   in Loop: Header=BB2_9 Depth=1
	cmp	w20, #2
	b.ls	LBB2_8
; %bb.16:                               ;   in Loop: Header=BB2_9 Depth=1
	scvtf	d0, x24
	fsub	d0, d0, d11
	scvtf	d1, x23
	fmadd	d0, d1, d9, d0
	ldp	x8, x9, [sp, #48]
	scvtf	d1, x9
	scvtf	d2, x8
	ldr	d3, [x25, _gtod_ref_time_sec@PAGEOFF]
	fsub	d2, d2, d3
	fmadd	d1, d1, d9, d2
	fsub	d0, d1, d0
	fdiv	d0, d0, d10
	fadd	d8, d8, d0
	b	LBB2_8
LBB2_17:
	mov	x8, #70368744177664             ; =0x400000000000
	movk	x8, #16527, lsl #48
	fmov	d0, x8
	fmul	d0, d8, d0
	mov	x8, #4711891110136381440        ; =0x4164000000000000
	fmov	d1, x8
	fdiv	d1, d8, d1
	mov	x8, #536870912                  ; =0x20000000
	movk	x8, #41055, lsl #32
	movk	x8, #16898, lsl #48
	fmov	d2, x8
	fmul	d1, d1, d2
Lloh20:
	adrp	x8, l_.str.8@PAGE
Lloh21:
	add	x8, x8, l_.str.8@PAGEOFF
	str	x8, [sp]
	stp	d0, d1, [sp, #8]
Lloh22:
	adrp	x0, l_.str.7@PAGE
Lloh23:
	add	x0, x0, l_.str.7@PAGEOFF
	bl	_printf
	mov	w20, #0                         ; =0x0
	sub	x22, x21, #1
	movi.2d	v8, #0000000000000000
Lloh24:
	adrp	x23, _rands@GOTPAGE
Lloh25:
	ldr	x23, [x23, _rands@GOTPAGEOFF]
	mov	x8, #54933                      ; =0xd695
	movk	x8, #59430, lsl #16
	movk	x8, #11787, lsl #32
	movk	x8, #15889, lsl #48
	fmov	d9, x8
	fmov	d10, #7.00000000
	b	LBB2_19
LBB2_18:                                ;   in Loop: Header=BB2_19 Depth=1
	add	w20, w20, #1
	cmp	w20, #10
	b.eq	LBB2_27
LBB2_19:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB2_22 Depth 2
	add	x1, sp, #48
	mov	w0, #6                          ; =0x6
	bl	_clock_gettime
	ldr	d0, [x25, _gtod_ref_time_sec@PAGEOFF]
	fcmp	d0, #0.0
	b.ne	LBB2_21
; %bb.20:                               ;   in Loop: Header=BB2_19 Depth=1
	ldr	d0, [sp, #48]
	scvtf	d0, d0
	str	d0, [x25, _gtod_ref_time_sec@PAGEOFF]
LBB2_21:                                ;   in Loop: Header=BB2_19 Depth=1
	mov	x27, #0                         ; =0x0
	ldr	d11, [x25, _gtod_ref_time_sec@PAGEOFF]
	ldp	x26, x24, [sp, #48]
LBB2_22:                                ;   Parent Loop BB2_19 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldrsw	x9, [x23, x27, lsl #2]
	add	x8, sp, #48
	and	x1, x22, x9
	mov	x0, x19
	bl	_db_get
	add	x27, x27, #1
	cmp	x27, #2560, lsl #12             ; =10485760
	b.ne	LBB2_22
; %bb.23:                               ;   in Loop: Header=BB2_19 Depth=1
	add	x1, sp, #48
	mov	w0, #6                          ; =0x6
	bl	_clock_gettime
	ldr	d0, [x25, _gtod_ref_time_sec@PAGEOFF]
	fcmp	d0, #0.0
	b.ne	LBB2_25
; %bb.24:                               ;   in Loop: Header=BB2_19 Depth=1
	ldr	d0, [sp, #48]
	scvtf	d0, d0
	str	d0, [x25, _gtod_ref_time_sec@PAGEOFF]
LBB2_25:                                ;   in Loop: Header=BB2_19 Depth=1
	cmp	w20, #2
	b.ls	LBB2_18
; %bb.26:                               ;   in Loop: Header=BB2_19 Depth=1
	scvtf	d0, x26
	fsub	d0, d0, d11
	scvtf	d1, x24
	fmadd	d0, d1, d9, d0
	ldp	x8, x9, [sp, #48]
	scvtf	d1, x9
	scvtf	d2, x8
	ldr	d3, [x25, _gtod_ref_time_sec@PAGEOFF]
	fsub	d2, d2, d3
	fmadd	d1, d1, d9, d2
	fsub	d0, d1, d0
	fdiv	d0, d0, d10
	fadd	d8, d8, d0
	b	LBB2_18
LBB2_27:
	mov	x8, #70368744177664             ; =0x400000000000
	movk	x8, #16527, lsl #48
	fmov	d0, x8
	fmul	d0, d8, d0
	mov	x8, #4711891110136381440        ; =0x4164000000000000
	fmov	d1, x8
	fdiv	d1, d8, d1
	mov	x8, #536870912                  ; =0x20000000
	movk	x8, #41055, lsl #32
	movk	x8, #16898, lsl #48
	fmov	d2, x8
	fmul	d1, d1, d2
Lloh26:
	adrp	x8, l_.str.9@PAGE
Lloh27:
	add	x8, x8, l_.str.9@PAGEOFF
	str	x8, [sp]
	stp	d0, d1, [sp, #8]
Lloh28:
	adrp	x0, l_.str.7@PAGE
Lloh29:
	add	x0, x0, l_.str.7@PAGEOFF
	bl	_printf
	mov	w22, #0                         ; =0x0
	movi.2d	v8, #0000000000000000
	mov	x8, #54933                      ; =0xd695
	movk	x8, #59430, lsl #16
	movk	x8, #11787, lsl #32
	movk	x8, #15889, lsl #48
	fmov	d9, x8
	fmov	d10, #7.00000000
	b	LBB2_29
LBB2_28:                                ;   in Loop: Header=BB2_29 Depth=1
	add	w22, w22, #1
	cmp	w22, #10
	b.eq	LBB2_35
LBB2_29:                                ; =>This Inner Loop Header: Depth=1
	add	x1, sp, #48
	mov	w0, #6                          ; =0x6
	bl	_clock_gettime
	ldr	d0, [x25, _gtod_ref_time_sec@PAGEOFF]
	fcmp	d0, #0.0
	b.ne	LBB2_31
; %bb.30:                               ;   in Loop: Header=BB2_29 Depth=1
	ldr	d0, [sp, #48]
	scvtf	d0, d0
	str	d0, [x25, _gtod_ref_time_sec@PAGEOFF]
LBB2_31:                                ;   in Loop: Header=BB2_29 Depth=1
	ldr	d11, [x25, _gtod_ref_time_sec@PAGEOFF]
	ldp	d13, d12, [sp, #48]
	mov	x0, x19
	bl	_db_count_male
	mov	x20, x0
	add	x1, sp, #48
	mov	w0, #6                          ; =0x6
	bl	_clock_gettime
	ldr	d0, [x25, _gtod_ref_time_sec@PAGEOFF]
	fcmp	d0, #0.0
	b.ne	LBB2_33
; %bb.32:                               ;   in Loop: Header=BB2_29 Depth=1
	ldr	d0, [sp, #48]
	scvtf	d0, d0
	str	d0, [x25, _gtod_ref_time_sec@PAGEOFF]
LBB2_33:                                ;   in Loop: Header=BB2_29 Depth=1
	cmp	w22, #3
	b.lo	LBB2_28
; %bb.34:                               ;   in Loop: Header=BB2_29 Depth=1
	scvtf	d0, d13
	fsub	d0, d0, d11
	scvtf	d1, d12
	fmadd	d0, d1, d9, d0
	ldp	x8, x9, [sp, #48]
	scvtf	d1, x9
	scvtf	d2, x8
	ldr	d3, [x25, _gtod_ref_time_sec@PAGEOFF]
	fsub	d2, d2, d3
	fmadd	d1, d1, d9, d2
	fsub	d0, d1, d0
	fdiv	d0, d0, d10
	fadd	d8, d8, d0
	b	LBB2_28
LBB2_35:
	mov	x8, #70368744177664             ; =0x400000000000
	movk	x8, #16527, lsl #48
	fmov	d0, x8
	fmul	d0, d8, d0
	ucvtf	d9, x21
	fdiv	d1, d8, d9
	mov	x8, #536870912                  ; =0x20000000
	movk	x8, #41055, lsl #32
	movk	x8, #16898, lsl #48
	fmov	d2, x8
	fmul	d1, d1, d2
Lloh30:
	adrp	x8, l_.str.10@PAGE
Lloh31:
	add	x8, x8, l_.str.10@PAGEOFF
	str	x8, [sp]
	stp	d0, d1, [sp, #8]
Lloh32:
	adrp	x0, l_.str.7@PAGE
Lloh33:
	add	x0, x0, l_.str.7@PAGEOFF
	bl	_printf
	mov	w22, #0                         ; =0x0
	movi.2d	v8, #0000000000000000
	mov	x8, #54933                      ; =0xd695
	movk	x8, #59430, lsl #16
	movk	x8, #11787, lsl #32
	movk	x8, #15889, lsl #48
	fmov	d10, x8
	fmov	d11, #7.00000000
	b	LBB2_37
LBB2_36:                                ;   in Loop: Header=BB2_37 Depth=1
	add	w22, w22, #1
	cmp	w22, #10
	b.eq	LBB2_43
LBB2_37:                                ; =>This Inner Loop Header: Depth=1
	add	x1, sp, #48
	mov	w0, #6                          ; =0x6
	bl	_clock_gettime
	ldr	d0, [x25, _gtod_ref_time_sec@PAGEOFF]
	fcmp	d0, #0.0
	b.ne	LBB2_39
; %bb.38:                               ;   in Loop: Header=BB2_37 Depth=1
	ldr	d0, [sp, #48]
	scvtf	d0, d0
	str	d0, [x25, _gtod_ref_time_sec@PAGEOFF]
LBB2_39:                                ;   in Loop: Header=BB2_37 Depth=1
	ldr	d12, [x25, _gtod_ref_time_sec@PAGEOFF]
	ldp	d14, d13, [sp, #48]
	mov	x0, x19
	bl	_db_max_age
	mov	x21, x0
	add	x1, sp, #48
	mov	w0, #6                          ; =0x6
	bl	_clock_gettime
	ldr	d0, [x25, _gtod_ref_time_sec@PAGEOFF]
	fcmp	d0, #0.0
	b.ne	LBB2_41
; %bb.40:                               ;   in Loop: Header=BB2_37 Depth=1
	ldr	d0, [sp, #48]
	scvtf	d0, d0
	str	d0, [x25, _gtod_ref_time_sec@PAGEOFF]
LBB2_41:                                ;   in Loop: Header=BB2_37 Depth=1
	cmp	w22, #3
	b.lo	LBB2_36
; %bb.42:                               ;   in Loop: Header=BB2_37 Depth=1
	scvtf	d0, d14
	fsub	d0, d0, d12
	scvtf	d1, d13
	fmadd	d0, d1, d10, d0
	ldp	x8, x9, [sp, #48]
	scvtf	d1, x9
	scvtf	d2, x8
	ldr	d3, [x25, _gtod_ref_time_sec@PAGEOFF]
	fsub	d2, d2, d3
	fmadd	d1, d1, d10, d2
	fsub	d0, d1, d0
	fdiv	d0, d0, d11
	fadd	d8, d8, d0
	b	LBB2_36
LBB2_43:
	mov	x8, #70368744177664             ; =0x400000000000
	movk	x8, #16527, lsl #48
	fmov	d0, x8
	fmul	d0, d8, d0
	fdiv	d1, d8, d9
	mov	x8, #536870912                  ; =0x20000000
	movk	x8, #41055, lsl #32
	movk	x8, #16898, lsl #48
	fmov	d2, x8
	fmul	d1, d1, d2
Lloh34:
	adrp	x8, l_.str.11@PAGE
Lloh35:
	add	x8, x8, l_.str.11@PAGEOFF
	str	x8, [sp]
	stp	d0, d1, [sp, #8]
Lloh36:
	adrp	x0, l_.str.7@PAGE
Lloh37:
	add	x0, x0, l_.str.7@PAGEOFF
	bl	_printf
	mov	w23, #0                         ; =0x0
	movi.2d	v8, #0000000000000000
	mov	x8, #54933                      ; =0xd695
	movk	x8, #59430, lsl #16
	movk	x8, #11787, lsl #32
	movk	x8, #15889, lsl #48
	fmov	d10, x8
	fmov	d11, #7.00000000
	b	LBB2_45
LBB2_44:                                ;   in Loop: Header=BB2_45 Depth=1
	add	w23, w23, #1
	cmp	w23, #10
	b.eq	LBB2_51
LBB2_45:                                ; =>This Inner Loop Header: Depth=1
	add	x1, sp, #48
	mov	w0, #6                          ; =0x6
	bl	_clock_gettime
	ldr	d0, [x25, _gtod_ref_time_sec@PAGEOFF]
	fcmp	d0, #0.0
	b.ne	LBB2_47
; %bb.46:                               ;   in Loop: Header=BB2_45 Depth=1
	ldr	d0, [sp, #48]
	scvtf	d0, d0
	str	d0, [x25, _gtod_ref_time_sec@PAGEOFF]
LBB2_47:                                ;   in Loop: Header=BB2_45 Depth=1
	ldr	d12, [x25, _gtod_ref_time_sec@PAGEOFF]
	ldp	d14, d13, [sp, #48]
	mov	x0, x19
	bl	_db_oldest
	mov	x22, x0
	add	x1, sp, #48
	mov	w0, #6                          ; =0x6
	bl	_clock_gettime
	ldr	d0, [x25, _gtod_ref_time_sec@PAGEOFF]
	fcmp	d0, #0.0
	b.ne	LBB2_49
; %bb.48:                               ;   in Loop: Header=BB2_45 Depth=1
	ldr	d0, [sp, #48]
	scvtf	d0, d0
	str	d0, [x25, _gtod_ref_time_sec@PAGEOFF]
LBB2_49:                                ;   in Loop: Header=BB2_45 Depth=1
	cmp	w23, #3
	b.lo	LBB2_44
; %bb.50:                               ;   in Loop: Header=BB2_45 Depth=1
	scvtf	d0, d14
	fsub	d0, d0, d12
	scvtf	d1, d13
	fmadd	d0, d1, d10, d0
	ldp	x8, x9, [sp, #48]
	scvtf	d1, x9
	scvtf	d2, x8
	ldr	d3, [x25, _gtod_ref_time_sec@PAGEOFF]
	fsub	d2, d2, d3
	fmadd	d1, d1, d10, d2
	fsub	d0, d1, d0
	fdiv	d0, d0, d11
	fadd	d8, d8, d0
	b	LBB2_44
LBB2_51:
	mov	x8, #70368744177664             ; =0x400000000000
	movk	x8, #16527, lsl #48
	fmov	d0, x8
	fmul	d0, d8, d0
	fdiv	d1, d8, d9
	mov	x8, #536870912                  ; =0x20000000
	movk	x8, #41055, lsl #32
	movk	x8, #16898, lsl #48
	fmov	d2, x8
	fmul	d1, d1, d2
Lloh38:
	adrp	x8, l_.str.12@PAGE
Lloh39:
	add	x8, x8, l_.str.12@PAGEOFF
	str	x8, [sp]
	stp	d0, d1, [sp, #8]
Lloh40:
	adrp	x0, l_.str.7@PAGE
Lloh41:
	add	x0, x0, l_.str.7@PAGEOFF
	bl	_printf
	mov	w24, #0                         ; =0x0
	movi.2d	v10, #0000000000000000
	mov	x8, #54933                      ; =0xd695
	movk	x8, #59430, lsl #16
	movk	x8, #11787, lsl #32
	movk	x8, #15889, lsl #48
	fmov	d11, x8
	fmov	d12, #7.00000000
	b	LBB2_53
LBB2_52:                                ;   in Loop: Header=BB2_53 Depth=1
	add	w24, w24, #1
	cmp	w24, #10
	b.eq	LBB2_59
LBB2_53:                                ; =>This Inner Loop Header: Depth=1
	add	x1, sp, #48
	mov	w0, #6                          ; =0x6
	bl	_clock_gettime
	ldr	d0, [x25, _gtod_ref_time_sec@PAGEOFF]
	fcmp	d0, #0.0
	b.ne	LBB2_55
; %bb.54:                               ;   in Loop: Header=BB2_53 Depth=1
	ldr	d0, [sp, #48]
	scvtf	d0, d0
	str	d0, [x25, _gtod_ref_time_sec@PAGEOFF]
LBB2_55:                                ;   in Loop: Header=BB2_53 Depth=1
	ldr	d13, [x25, _gtod_ref_time_sec@PAGEOFF]
	ldp	d15, d14, [sp, #48]
	bl	_rand
	negs	w8, w0
	and	w8, w8, #0x3ff
	and	w9, w0, #0x3ff
	csneg	w8, w9, w8, mi
	scvtf	s8, w8
	bl	_rand
	negs	w8, w0
	and	w8, w8, #0x3ff
	and	w9, w0, #0x3ff
	csneg	w8, w9, w8, mi
	scvtf	s1, w8
	mov	x0, x19
	mov.16b	v0, v8
	bl	_db_closest
	mov	x23, x0
	add	x1, sp, #48
	mov	w0, #6                          ; =0x6
	bl	_clock_gettime
	ldr	d0, [x25, _gtod_ref_time_sec@PAGEOFF]
	fcmp	d0, #0.0
	b.ne	LBB2_57
; %bb.56:                               ;   in Loop: Header=BB2_53 Depth=1
	ldr	d0, [sp, #48]
	scvtf	d0, d0
	str	d0, [x25, _gtod_ref_time_sec@PAGEOFF]
LBB2_57:                                ;   in Loop: Header=BB2_53 Depth=1
	cmp	w24, #3
	b.lo	LBB2_52
; %bb.58:                               ;   in Loop: Header=BB2_53 Depth=1
	scvtf	d0, d15
	fsub	d0, d0, d13
	scvtf	d1, d14
	fmadd	d0, d1, d11, d0
	ldp	x8, x9, [sp, #48]
	scvtf	d1, x9
	scvtf	d2, x8
	ldr	d3, [x25, _gtod_ref_time_sec@PAGEOFF]
	fsub	d2, d2, d3
	fmadd	d1, d1, d11, d2
	fsub	d0, d1, d0
	fdiv	d0, d0, d12
	fadd	d10, d10, d0
	b	LBB2_52
LBB2_59:
	mov	x8, #70368744177664             ; =0x400000000000
	movk	x8, #16527, lsl #48
	fmov	d0, x8
	fmul	d0, d10, d0
	fdiv	d1, d10, d9
	mov	x8, #536870912                  ; =0x20000000
	movk	x8, #41055, lsl #32
	movk	x8, #16898, lsl #48
	fmov	d2, x8
	fmul	d1, d1, d2
Lloh42:
	adrp	x8, l_.str.13@PAGE
Lloh43:
	add	x8, x8, l_.str.13@PAGEOFF
	str	x8, [sp]
	stp	d0, d1, [sp, #8]
Lloh44:
	adrp	x0, l_.str.7@PAGE
Lloh45:
	add	x0, x0, l_.str.7@PAGEOFF
	bl	_printf
	mov	w26, #0                         ; =0x0
	movi.2d	v8, #0000000000000000
	mov	x8, #54933                      ; =0xd695
	movk	x8, #59430, lsl #16
	movk	x8, #11787, lsl #32
	movk	x8, #15889, lsl #48
	fmov	d10, x8
	fmov	d11, #7.00000000
	b	LBB2_61
LBB2_60:                                ;   in Loop: Header=BB2_61 Depth=1
	add	w26, w26, #1
	cmp	w26, #10
	b.eq	LBB2_67
LBB2_61:                                ; =>This Inner Loop Header: Depth=1
	add	x1, sp, #48
	mov	w0, #6                          ; =0x6
	bl	_clock_gettime
	ldr	d0, [x25, _gtod_ref_time_sec@PAGEOFF]
	fcmp	d0, #0.0
	b.ne	LBB2_63
; %bb.62:                               ;   in Loop: Header=BB2_61 Depth=1
	ldr	d0, [sp, #48]
	scvtf	d0, d0
	str	d0, [x25, _gtod_ref_time_sec@PAGEOFF]
LBB2_63:                                ;   in Loop: Header=BB2_61 Depth=1
	ldr	d12, [x25, _gtod_ref_time_sec@PAGEOFF]
	ldp	d14, d13, [sp, #48]
	mov	x0, x19
	bl	_db_count_female_muggles
	mov	x24, x0
	add	x1, sp, #48
	mov	w0, #6                          ; =0x6
	bl	_clock_gettime
	ldr	d0, [x25, _gtod_ref_time_sec@PAGEOFF]
	fcmp	d0, #0.0
	b.ne	LBB2_65
; %bb.64:                               ;   in Loop: Header=BB2_61 Depth=1
	ldr	d0, [sp, #48]
	scvtf	d0, d0
	str	d0, [x25, _gtod_ref_time_sec@PAGEOFF]
LBB2_65:                                ;   in Loop: Header=BB2_61 Depth=1
	cmp	w26, #3
	b.lo	LBB2_60
; %bb.66:                               ;   in Loop: Header=BB2_61 Depth=1
	scvtf	d0, d14
	fsub	d0, d0, d12
	scvtf	d1, d13
	fmadd	d0, d1, d10, d0
	ldp	x8, x9, [sp, #48]
	scvtf	d1, x9
	scvtf	d2, x8
	ldr	d3, [x25, _gtod_ref_time_sec@PAGEOFF]
	fsub	d2, d2, d3
	fmadd	d1, d1, d10, d2
	fsub	d0, d1, d0
	fdiv	d0, d0, d11
	fadd	d8, d8, d0
	b	LBB2_60
LBB2_67:
	mov	x8, #70368744177664             ; =0x400000000000
	movk	x8, #16527, lsl #48
	fmov	d0, x8
	fmul	d0, d8, d0
	fdiv	d1, d8, d9
	mov	x8, #536870912                  ; =0x20000000
	movk	x8, #41055, lsl #32
	movk	x8, #16898, lsl #48
	fmov	d2, x8
	fmul	d1, d1, d2
Lloh46:
	adrp	x8, l_.str.14@PAGE
Lloh47:
	add	x8, x8, l_.str.14@PAGEOFF
	str	x8, [sp]
	stp	d0, d1, [sp, #8]
Lloh48:
	adrp	x0, l_.str.7@PAGE
Lloh49:
	add	x0, x0, l_.str.7@PAGEOFF
	bl	_printf
	stp	x23, x24, [sp, #24]
	stp	x21, x22, [sp, #8]
	str	x20, [sp]
Lloh50:
	adrp	x0, l_.str.15@PAGE
Lloh51:
	add	x0, x0, l_.str.15@PAGEOFF
	bl	_printf
	mov	w19, #0                         ; =0x0
Lloh52:
	adrp	x0, l_str@PAGE
Lloh53:
	add	x0, x0, l_str@PAGEOFF
LBB2_68:
	bl	_puts
	mov	x0, x19
	ldp	x29, x30, [sp, #224]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #208]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #192]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #176]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #160]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #144]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #128]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #112]            ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #96]             ; 16-byte Folded Reload
	ldp	d15, d14, [sp, #80]             ; 16-byte Folded Reload
	add	sp, sp, #240
	ret
	.loh AdrpAdd	Lloh6, Lloh7
	.loh AdrpAdd	Lloh8, Lloh9
	.loh AdrpAdd	Lloh12, Lloh13
	.loh AdrpAdd	Lloh10, Lloh11
	.loh AdrpAdd	Lloh14, Lloh15
	.loh AdrpAdd	Lloh18, Lloh19
	.loh AdrpAdd	Lloh16, Lloh17
	.loh AdrpLdrGot	Lloh24, Lloh25
	.loh AdrpAdd	Lloh22, Lloh23
	.loh AdrpAdd	Lloh20, Lloh21
	.loh AdrpAdd	Lloh28, Lloh29
	.loh AdrpAdd	Lloh26, Lloh27
	.loh AdrpAdd	Lloh32, Lloh33
	.loh AdrpAdd	Lloh30, Lloh31
	.loh AdrpAdd	Lloh36, Lloh37
	.loh AdrpAdd	Lloh34, Lloh35
	.loh AdrpAdd	Lloh40, Lloh41
	.loh AdrpAdd	Lloh38, Lloh39
	.loh AdrpAdd	Lloh44, Lloh45
	.loh AdrpAdd	Lloh42, Lloh43
	.loh AdrpAdd	Lloh52, Lloh53
	.loh AdrpAdd	Lloh50, Lloh51
	.loh AdrpAdd	Lloh48, Lloh49
	.loh AdrpAdd	Lloh46, Lloh47
	.cfi_endproc
                                        ; -- End function
	.globl	_gtod_ref_time_sec              ; @gtod_ref_time_sec
.zerofill __DATA,__common,_gtod_ref_time_sec,8,3
	.section	__DATA,__data
	.globl	_first_names                    ; @first_names
_first_names:
	.asciz	"Tom\000\000\000\000\000\000\000\000\000\000\000\000"
	.asciz	"Arthur\000\000\000\000\000\000\000\000\000"
	.asciz	"Harry\000\000\000\000\000\000\000\000\000\000"
	.asciz	"Felix\000\000\000\000\000\000\000\000\000\000"

	.globl	_last_names                     ; @last_names
_last_names:
	.asciz	"Bombadil\000\000\000\000\000\000\000"
	.asciz	"Potter\000\000\000\000\000\000\000\000\000"
	.asciz	"Jedusor\000\000\000\000\000\000\000\000"
	.asciz	"Dumbledore\000\000\000\000\000"

	.comm	_rands,536870912,2              ; @rands
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"N = %d\n"

l_.str.2:                               ; @.str.2
	.asciz	"Num elements: %lu\n"

l_.str.3:                               ; @.str.3
	.asciz	"Size of Person: %lu bytes\n"

l_.str.5:                               ; @.str.5
	.asciz	"Total data size: %lu Mo\n"

l_.str.6:                               ; @.str.6
	.asciz	"Total data size: %lu Ko\n"

l_.str.7:                               ; @.str.7
	.asciz	"%-30s: %10.4lf ms\t %6.2lf ns / op\n"

l_.str.8:                               ; @.str.8
	.asciz	"sequential_lookups"

l_.str.9:                               ; @.str.9
	.asciz	"random_lookups"

l_.str.10:                              ; @.str.10
	.asciz	"count_male"

l_.str.11:                              ; @.str.11
	.asciz	"max_age"

l_.str.12:                              ; @.str.12
	.asciz	"oldest"

l_.str.13:                              ; @.str.13
	.asciz	"closest"

l_.str.14:                              ; @.str.14
	.asciz	"female_muggles"

l_.str.15:                              ; @.str.15
	.asciz	"Results of queries: (count_male: %d) (max-age: %d) (oldest: %ld) (closest: %ld) (female-muggles: %d)\n"

l_str:                                  ; @str
	.asciz	"Execution successful"

l_str.17:                               ; @str.17
	.asciz	"More that 4GB requested... be reasonable please."

l_str.18:                               ; @str.18
	.asciz	"Common, ask for something bigger please..."

.subsections_via_symbols
