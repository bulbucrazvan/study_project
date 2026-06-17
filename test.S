
	.globl	gen_a
	.align	8
gen_a: 
	addi	sp,sp,-32
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,24(sp)
	sd	fp,16(sp)
	addi	fp,sp,32
	j	gen_a_start
gen_a_start: 
	add	t0,zero,a1
	sd	t0,-32(fp)
	add	t0,zero,a2
	sd	t0,-24(fp)
	ld	a0,-32(fp)
	ld	a2,7(a0)
	li	a1,10
	jalr	a2
	add	a1,zero,a0
	ld	a0,-24(fp)
	ld	a0,15(a0)
	li	t0,118
	add	a0,t0,a0
	add	t0,a0,a1
	ld	t1,-24(fp)
	sd	t0,7(t1)
	ld	a0,-32(fp)
	ld	a2,7(a0)
	ld	a1,-24(fp)
	ld	a1,7(a1)
	addi	a1,a1,4
	jalr	a2
	j	gen_a_conclusion
	j	gen_a_conclusion
gen_a_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,32
	ret

	.globl	gen_b
	.align	8
gen_b: 
	addi	sp,sp,-64
	sd	zero,40(sp)
	sd	zero,32(sp)
	sd	zero,24(sp)
	sd	zero,16(sp)
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,56(sp)
	sd	fp,48(sp)
	addi	fp,sp,64
	j	gen_b_start
gen_b_start: 
	add	t0,zero,a1
	sd	t0,-32(fp)
	add	t0,zero,a2
	sd	t0,-40(fp)
	la	t0,___make_gen___
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_4
	j	orelse_5
body_4: 
	j	cont_6
cont_6: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	t0,t0,16
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,2
	sd	t0,-1(a0)
	ld	t0,-24(fp)
	sd	t0,7(a0)
	add	t0,zero,a0
	sd	t0,-48(fp)
	ld	t0,-48(fp)
	ld	t0,7(t0)
	sd	t0,-56(fp)
	la	t0,gen_c
	sd	t0,-64(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_7
	j	orelse_8
body_7: 
	j	cont_9
cont_9: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	t0,t0,16
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,2
	sd	t0,-1(a0)
	add	t0,zero,a0
	sd	t0,-24(fp)
	ld	t0,-64(fp)
	ld	t1,-24(fp)
	sd	t0,7(t1)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,8
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_10
	j	orelse_11
body_10: 
	j	cont_12
cont_12: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	t0,t0,8
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,0
	sd	t0,-1(a0)
	add	a2,zero,a0
	ld	a0,-48(fp)
	ld	a1,-24(fp)
	ld	t0,-56(fp)
	jalr	t0
	add	t0,zero,a0
	sd	t0,-48(fp)
	ld	a0,-40(fp)
	ld	a0,15(a0)
	li	t1,0
	bne	a0,t1,body_13
	j	orelse_14
body_13: 
	li	t0,0
	sd	t0,-24(fp)
	j	test_16
test_16: 
	j	body_17
body_17: 
	ld	a0,-32(fp)
	ld	a2,7(a0)
	ld	a1,-24(fp)
	jalr	a2
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	ld	a0,-40(fp)
	ld	a0,7(a0)
	ld	t0,-24(fp)
	add	t0,t0,a0
	sd	t0,-24(fp)
	ld	a0,-48(fp)
	ld	a2,7(a0)
	li	a1,0
	jalr	a2
	ld	t0,-24(fp)
	add	t0,t0,a0
	sd	t0,-24(fp)
	j	test_16
orelse_14: 
	ld	a0,-32(fp)
	ld	a2,7(a0)
	li	a1,-2
	jalr	a2
	li	a0,40
	j	gen_b_conclusion
	j	cont_15
cont_15: 
	li	a0,10
	j	gen_b_conclusion
	j	gen_b_conclusion
gen_b_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,64
	ret
orelse_11: 
	add	a0,zero,sp
	li	a1,1
	call	gc_collect
	j	cont_12
orelse_8: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_9
orelse_5: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_6

	.globl	gen_c
	.align	8
gen_c: 
	addi	sp,sp,-32
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,24(sp)
	sd	fp,16(sp)
	addi	fp,sp,32
	j	gen_c_start
gen_c_start: 
	add	t0,zero,a1
	sd	t0,-24(fp)
	add	a0,zero,a2
	li	t0,0
	sd	t0,-32(fp)
	j	test_19
test_19: 
	j	body_20
body_20: 
	ld	a0,-24(fp)
	ld	a2,7(a0)
	ld	a1,-32(fp)
	jalr	a2
	ld	t0,-32(fp)
	addi	t0,t0,2
	sd	t0,-32(fp)
	j	test_19
gen_c_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,32
	ret

	.globl	lambda_0
	.align	8
lambda_0: 
	addi	sp,sp,-64
	sd	zero,40(sp)
	sd	zero,32(sp)
	sd	zero,24(sp)
	sd	zero,16(sp)
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,56(sp)
	sd	fp,48(sp)
	addi	fp,sp,64
	j	lambda_0_start
lambda_0_start: 
	add	t0,zero,a1
	sd	t0,-48(fp)
	ld	t0,15(a0)
	sd	t0,-32(fp)
	ld	t0,23(a0)
	sd	t0,-24(fp)
	ld	t0,31(a0)
	sd	t0,-40(fp)
	la	t0,___make_gen_trampoline___
	sd	t0,-56(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_22
	j	orelse_23
body_22: 
	j	cont_24
cont_24: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	t0,t0,16
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,2
	sd	t0,-1(a0)
	ld	t0,-56(fp)
	sd	t0,7(a0)
	ld	a5,7(a0)
	ld	a1,-24(fp)
	ld	a1,7(a1)
	ld	a2,-32(fp)
	ld	a2,7(a2)
	ld	a4,-40(fp)
	ld	a4,7(a4)
	ld	a3,-48(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,64
	jr	a5, 0
	j	lambda_0_conclusion
lambda_0_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,64
	ret
orelse_23: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_24

	.globl	___make_gen___
	.align	8
___make_gen___: 
	addi	sp,sp,-64
	sd	zero,40(sp)
	sd	zero,32(sp)
	sd	zero,24(sp)
	sd	zero,16(sp)
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,56(sp)
	sd	fp,48(sp)
	addi	fp,sp,64
	j	___make_gen____start
___make_gen____start: 
	add	t0,zero,a1
	sd	t0,-40(fp)
	add	t0,zero,a2
	sd	t0,-32(fp)
	li	t0,0
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_25
	j	orelse_26
body_25: 
	j	cont_27
cont_27: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	t0,t0,16
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,2
	sd	t0,-1(a0)
	ld	t0,-24(fp)
	sd	t0,7(a0)
	add	t0,zero,a0
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_28
	j	orelse_29
body_28: 
	j	cont_30
cont_30: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	t0,t0,16
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,2
	sd	t0,-1(a0)
	ld	t0,-40(fp)
	sd	t0,7(a0)
	add	t0,zero,a0
	sd	t0,-40(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_31
	j	orelse_32
body_31: 
	j	cont_33
cont_33: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	t0,t0,16
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,2
	sd	t0,-1(a0)
	ld	t0,-32(fp)
	sd	t0,7(a0)
	add	t0,zero,a0
	sd	t0,-32(fp)
	li	t0,0
	sd	t0,-64(fp)
	li	t0,0
	sd	t0,-48(fp)
	li	t0,0
	sd	t0,-56(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,32
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_34
	j	orelse_35
body_34: 
	j	cont_36
cont_36: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	t0,t0,32
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,6
	sd	t0,-1(a0)
	ld	t0,-64(fp)
	sd	t0,7(a0)
	ld	t0,-48(fp)
	sd	t0,15(a0)
	ld	t0,-56(fp)
	sd	t0,23(a0)
	add	t0,zero,a0
	ld	t1,-24(fp)
	sd	t0,7(t1)
	la	t0,lambda_0
	sd	t0,-48(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,40
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_37
	j	orelse_38
body_37: 
	j	cont_39
cont_39: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	t0,t0,40
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,8
	sd	t0,-1(a0)
	ld	t0,-48(fp)
	sd	t0,7(a0)
	ld	t0,-24(fp)
	sd	t0,15(a0)
	ld	t0,-40(fp)
	sd	t0,23(a0)
	ld	t0,-32(fp)
	sd	t0,31(a0)
	j	___make_gen____conclusion
	j	___make_gen____conclusion
___make_gen____conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,64
	ret
orelse_38: 
	add	a0,zero,sp
	li	a1,5
	call	gc_collect
	j	cont_39
orelse_35: 
	add	a0,zero,sp
	li	a1,4
	call	gc_collect
	j	cont_36
orelse_32: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_33
orelse_29: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_30
orelse_26: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_27

	.globl	lambda_1
	.align	8
lambda_1: 
	addi	sp,sp,-64
	sd	zero,40(sp)
	sd	zero,32(sp)
	sd	zero,24(sp)
	sd	zero,16(sp)
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,56(sp)
	sd	fp,48(sp)
	addi	fp,sp,64
	j	lambda_1_start
lambda_1_start: 
	add	t0,zero,a1
	sd	t0,-56(fp)
	ld	t0,15(a0)
	sd	t0,-24(fp)
	ld	t0,23(a0)
	sd	t0,-64(fp)
	ld	t0,31(a0)
	sd	t0,-48(fp)
	ld	t0,39(a0)
	sd	t0,-40(fp)
	la	t0,___step___
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_40
	j	orelse_41
body_40: 
	j	cont_42
cont_42: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	t0,t0,16
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,2
	sd	t0,-1(a0)
	ld	t0,-32(fp)
	sd	t0,7(a0)
	ld	a6,7(a0)
	ld	a1,-40(fp)
	ld	a1,7(a1)
	ld	a3,-24(fp)
	ld	a3,7(a3)
	ld	a4,-64(fp)
	ld	a4,7(a4)
	ld	a5,-48(fp)
	ld	a5,7(a5)
	ld	a2,-56(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,64
	jr	a6, 0
	j	lambda_1_conclusion
lambda_1_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,64
	ret
orelse_41: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_42

	.globl	___make_gen_trampoline___
	.align	8
___make_gen_trampoline___: 
	addi	sp,sp,-64
	sd	zero,40(sp)
	sd	zero,32(sp)
	sd	zero,24(sp)
	sd	zero,16(sp)
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,56(sp)
	sd	fp,48(sp)
	addi	fp,sp,64
	j	___make_gen_trampoline____start
___make_gen_trampoline____start: 
	add	t0,zero,a1
	sd	t0,-56(fp)
	add	t0,zero,a2
	sd	t0,-40(fp)
	add	t0,zero,a3
	sd	t0,-24(fp)
	add	t0,zero,a4
	sd	t0,-48(fp)
	ld	t0,-48(fp)
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_43
	j	orelse_44
body_43: 
	j	cont_45
cont_45: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	t0,t0,16
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,2
	sd	t0,-1(a0)
	ld	t0,-32(fp)
	sd	t0,7(a0)
	add	t0,zero,a0
	sd	t0,-48(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_46
	j	orelse_47
body_46: 
	j	cont_48
cont_48: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	t0,t0,16
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,2
	sd	t0,-1(a0)
	ld	t0,-24(fp)
	sd	t0,7(a0)
	add	t0,zero,a0
	sd	t0,-24(fp)
	ld	t0,-56(fp)
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_49
	j	orelse_50
body_49: 
	j	cont_51
cont_51: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	t0,t0,16
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,2
	sd	t0,-1(a0)
	ld	t0,-32(fp)
	sd	t0,7(a0)
	add	t0,zero,a0
	sd	t0,-56(fp)
	ld	t0,-40(fp)
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_52
	j	orelse_53
body_52: 
	j	cont_54
cont_54: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	t0,t0,16
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,2
	sd	t0,-1(a0)
	ld	t0,-32(fp)
	sd	t0,7(a0)
	add	t0,zero,a0
	sd	t0,-40(fp)
	la	t0,lambda_1
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,48
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_55
	j	orelse_56
body_55: 
	j	cont_57
cont_57: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	t0,t0,48
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,10
	sd	t0,-1(a0)
	ld	t0,-32(fp)
	sd	t0,7(a0)
	ld	t0,-56(fp)
	sd	t0,15(a0)
	ld	t0,-24(fp)
	sd	t0,23(a0)
	ld	t0,-48(fp)
	sd	t0,31(a0)
	ld	t0,-40(fp)
	sd	t0,39(a0)
	add	t0,zero,a0
	sd	t0,-32(fp)
	la	t0,___callcc___
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_58
	j	orelse_59
body_58: 
	j	cont_60
cont_60: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	t0,t0,16
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,2
	sd	t0,-1(a0)
	ld	t0,-24(fp)
	sd	t0,7(a0)
	ld	a2,7(a0)
	ld	a1,-32(fp)
	jalr	a2
	j	___make_gen_trampoline____conclusion
	j	___make_gen_trampoline____conclusion
___make_gen_trampoline____conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,64
	ret
orelse_59: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_60
orelse_56: 
	add	a0,zero,sp
	li	a1,6
	call	gc_collect
	j	cont_57
orelse_53: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_54
orelse_50: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_51
orelse_47: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_48
orelse_44: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_45

	.globl	lambda_2
	.align	8
lambda_2: 
	addi	sp,sp,-48
	sd	zero,24(sp)
	sd	zero,16(sp)
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,40(sp)
	sd	fp,32(sp)
	addi	fp,sp,48
	j	lambda_2_start
lambda_2_start: 
	add	t0,zero,a1
	sd	t0,-24(fp)
	ld	t0,15(a0)
	sd	t0,-40(fp)
	la	t0,___gen_step_trampoline___
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_61
	j	orelse_62
body_61: 
	j	cont_63
cont_63: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	t0,t0,16
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,2
	sd	t0,-1(a0)
	ld	t0,-32(fp)
	sd	t0,7(a0)
	ld	a3,7(a0)
	ld	a2,-40(fp)
	ld	a2,7(a2)
	ld	a1,-24(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	jr	a3, 0
	j	lambda_2_conclusion
lambda_2_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	ret
orelse_62: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_63

	.globl	___step___
	.align	8
___step___: 
	addi	sp,sp,-80
	sd	zero,40(sp)
	sd	zero,32(sp)
	sd	zero,24(sp)
	sd	zero,16(sp)
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,72(sp)
	sd	fp,64(sp)
	addi	fp,sp,80
	sd	s1,-24(fp)
	sd	s2,-32(fp)
	j	___step____start
___step____start: 
	add	t0,zero,a1
	sd	t0,-64(fp)
	add	t0,zero,a2
	sd	t0,-72(fp)
	add	t0,zero,a3
	sd	t0,-48(fp)
	add	t0,zero,a4
	sd	t0,-40(fp)
	add	t0,zero,a5
	sd	t0,-56(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_64
	j	orelse_65
body_64: 
	j	cont_66
cont_66: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	t0,t0,16
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,2
	sd	t0,-1(a0)
	ld	t0,-64(fp)
	sd	t0,7(a0)
	add	t0,zero,a0
	sd	t0,-64(fp)
	ld	a0,-64(fp)
	ld	a0,7(a0)
	ld	t0,-72(fp)
	sd	t0,15(a0)
	ld	a0,-64(fp)
	ld	a0,7(a0)
	ld	a0,23(a0)
	li	t1,2
	beq	a0,t1,body_67
	j	orelse_68
body_67: 
	ld	a0,-64(fp)
	ld	a0,7(a0)
	ld	s1,7(a0)
	add	a0,zero,sp
	add	a1,zero,s1
	call	rt_create_stack_trampoline
	add	sp,zero,a0
	add	a0,zero,s1
	ld	a1,-40(fp)
	call	rt_invoke_cont
	j	___callcc___invoke_cont_cleanup___
	j	cont_69
cont_69: 
	j	___step____conclusion
___step____conclusion: 
	ld	s1,-24(fp)
	ld	s2,-32(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,80
	ret
orelse_68: 
	ld	a0,-64(fp)
	ld	a0,7(a0)
	ld	a0,23(a0)
	li	t1,0
	beq	a0,t1,body_70
	j	orelse_71
body_70: 
	ld	a0,-64(fp)
	ld	a0,7(a0)
	li	t0,2
	sd	t0,23(a0)
	la	t0,lambda_2
	sd	t0,-40(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,24
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_73
	j	orelse_74
body_73: 
	j	cont_75
cont_75: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	t0,t0,24
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,4
	sd	t0,-1(a0)
	ld	t0,-40(fp)
	sd	t0,7(a0)
	ld	t0,-64(fp)
	sd	t0,15(a0)
	add	a1,zero,a0
	ld	a0,-48(fp)
	ld	a3,7(a0)
	ld	a2,-56(fp)
	jalr	a3
	add	s1,zero,a0
	ld	a0,-64(fp)
	ld	a0,7(a0)
	li	t0,4
	sd	t0,23(a0)
	ld	a0,-64(fp)
	ld	a0,7(a0)
	ld	s2,15(a0)
	add	a0,zero,sp
	add	a1,zero,s2
	call	rt_create_stack_trampoline
	add	sp,zero,a0
	add	a0,zero,s2
	add	a1,zero,s1
	call	rt_invoke_cont
	j	___callcc___invoke_cont_cleanup___
	j	cont_72
cont_72: 
	j	cont_69
orelse_74: 
	add	a0,zero,sp
	li	a1,3
	call	gc_collect
	j	cont_75
orelse_71: 
	li	a0,-2
	j	___step____conclusion
	j	cont_72
orelse_65: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_66

	.globl	lambda_3
	.align	8
lambda_3: 
	addi	sp,sp,-48
	sd	zero,24(sp)
	sd	zero,16(sp)
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,40(sp)
	sd	fp,32(sp)
	addi	fp,sp,48
	j	lambda_3_start
lambda_3_start: 
	add	t0,zero,a1
	sd	t0,-24(fp)
	ld	t0,15(a0)
	sd	t0,-40(fp)
	ld	t0,23(a0)
	sd	t0,-32(fp)
	la	t0,___gen_step___
	sd	t0,-48(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_76
	j	orelse_77
body_76: 
	j	cont_78
cont_78: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	t0,t0,16
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,2
	sd	t0,-1(a0)
	ld	t0,-48(fp)
	sd	t0,7(a0)
	ld	a4,7(a0)
	ld	a1,-40(fp)
	ld	a1,7(a1)
	ld	a3,-32(fp)
	ld	a3,7(a3)
	ld	a2,-24(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	jr	a4, 0
	j	lambda_3_conclusion
lambda_3_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	ret
orelse_77: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_78

	.globl	___gen_step_trampoline___
	.align	8
___gen_step_trampoline___: 
	addi	sp,sp,-48
	sd	zero,24(sp)
	sd	zero,16(sp)
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,40(sp)
	sd	fp,32(sp)
	addi	fp,sp,48
	j	___gen_step_trampoline____start
___gen_step_trampoline____start: 
	add	t0,zero,a1
	sd	t0,-32(fp)
	add	t0,zero,a2
	sd	t0,-40(fp)
	ld	t0,-40(fp)
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_79
	j	orelse_80
body_79: 
	j	cont_81
cont_81: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	t0,t0,16
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,2
	sd	t0,-1(a0)
	ld	t0,-24(fp)
	sd	t0,7(a0)
	add	t0,zero,a0
	sd	t0,-40(fp)
	ld	t0,-32(fp)
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_82
	j	orelse_83
body_82: 
	j	cont_84
cont_84: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	t0,t0,16
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,2
	sd	t0,-1(a0)
	ld	t0,-24(fp)
	sd	t0,7(a0)
	add	t0,zero,a0
	sd	t0,-32(fp)
	la	t0,lambda_3
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,32
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_85
	j	orelse_86
body_85: 
	j	cont_87
cont_87: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	t0,t0,32
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,6
	sd	t0,-1(a0)
	ld	t0,-24(fp)
	sd	t0,7(a0)
	ld	t0,-40(fp)
	sd	t0,15(a0)
	ld	t0,-32(fp)
	sd	t0,23(a0)
	add	t0,zero,a0
	sd	t0,-24(fp)
	la	t0,___callcc___
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_88
	j	orelse_89
body_88: 
	j	cont_90
cont_90: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	t0,t0,16
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,2
	sd	t0,-1(a0)
	ld	t0,-32(fp)
	sd	t0,7(a0)
	ld	a2,7(a0)
	ld	a1,-24(fp)
	jalr	a2
	j	___gen_step_trampoline____conclusion
	j	___gen_step_trampoline____conclusion
___gen_step_trampoline____conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	ret
orelse_89: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_90
orelse_86: 
	add	a0,zero,sp
	li	a1,4
	call	gc_collect
	j	cont_87
orelse_83: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_84
orelse_80: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_81

	.globl	___gen_step___
	.align	8
___gen_step___: 
	addi	sp,sp,-32
	sd	ra,24(sp)
	sd	fp,16(sp)
	addi	fp,sp,32
	sd	s1,-24(fp)
	sd	s2,-32(fp)
	j	___gen_step____start
___gen_step____start: 
	add	a0,zero,a1
	add	a1,zero,a2
	add	s2,zero,a3
	add	t0,zero,a1
	sd	t0,7(a0)
	ld	s1,15(a0)
	add	a0,zero,sp
	add	a1,zero,s1
	call	rt_create_stack_trampoline
	add	sp,zero,a0
	add	a0,zero,s1
	add	a1,zero,s2
	call	rt_invoke_cont
	j	___callcc___invoke_cont_cleanup___
	li	a0,0
	j	___gen_step____conclusion
	j	___gen_step____conclusion
___gen_step____conclusion: 
	ld	s1,-24(fp)
	ld	s2,-32(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,32
	ret

	.globl	___callcc___
	.align	8
___callcc___: 
	addi	sp,sp,-112
	sd	zero,0(sp)
	sd	ra,104(sp)
	sd	fp,96(sp)
	addi	fp,sp,112
	sd	s8,-24(fp)
	sd	s7,-32(fp)
	sd	s2,-40(fp)
	sd	s1,-48(fp)
	sd	s9,-56(fp)
	sd	s10,-64(fp)
	sd	s6,-72(fp)
	sd	s11,-80(fp)
	sd	s3,-88(fp)
	sd	s4,-96(fp)
	sd	s5,-104(fp)
	j	___callcc____start
___callcc____start: 
	add	t0,zero,a1
	sd	t0,-112(fp)
	add	a0,zero,sp
	add	a1,zero,fp
	call	rt_capture_cont
	add	a1,zero,a0
	ld	a0,-112(fp)
	ld	a2,7(a0)
	jalr	a2
	j	___callcc____conclusion
	j	___callcc____conclusion
___callcc____conclusion: 
	ld	s8,-24(fp)
	ld	s7,-32(fp)
	ld	s2,-40(fp)
	ld	s1,-48(fp)
	ld	s9,-56(fp)
	ld	s10,-64(fp)
	ld	s6,-72(fp)
	ld	s11,-80(fp)
	ld	s3,-88(fp)
	ld	s4,-96(fp)
	ld	s5,-104(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,112
	ret
___callcc___invoke_cont_cleanup___: 
	ld	sp,8(a0)
	ld	fp,16(a0)
	ld	a0,24(a0)
	j	___callcc____conclusion

	.globl	main
	.align	8
main: 
	addi	sp,sp,-160
	sd	zero,48(sp)
	sd	zero,40(sp)
	sd	zero,32(sp)
	sd	zero,24(sp)
	sd	zero,16(sp)
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,152(sp)
	sd	fp,144(sp)
	addi	fp,sp,160
	sd	s8,-24(fp)
	sd	s7,-32(fp)
	sd	s2,-40(fp)
	sd	s1,-48(fp)
	sd	s9,-56(fp)
	sd	s10,-64(fp)
	sd	s6,-72(fp)
	sd	s11,-80(fp)
	sd	s3,-88(fp)
	sd	s4,-96(fp)
	sd	s5,-104(fp)
	add	s8,zero,zero
	add	s7,zero,zero
	add	s2,zero,zero
	add	s1,zero,zero
	add	s9,zero,zero
	add	s10,zero,zero
	add	s6,zero,zero
	add	s11,zero,zero
	add	s3,zero,zero
	add	s4,zero,zero
	add	s5,zero,zero
	addi	a0,fp,-104
	li	a1,16
	call	gc_init
	j	main_start
main_start: 
	la	t0,___make_gen___
	sd	t0,-112(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_91
	j	orelse_92
body_91: 
	j	cont_93
cont_93: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	t0,t0,16
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,2
	sd	t0,-1(a0)
	ld	t0,-112(fp)
	sd	t0,7(a0)
	add	t0,zero,a0
	sd	t0,-136(fp)
	ld	t0,-136(fp)
	ld	t0,7(t0)
	sd	t0,-128(fp)
	la	t0,gen_a
	sd	t0,-112(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_94
	j	orelse_95
body_94: 
	j	cont_96
cont_96: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	t0,t0,16
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,2
	sd	t0,-1(a0)
	add	t0,zero,a0
	sd	t0,-144(fp)
	ld	t0,-112(fp)
	ld	t1,-144(fp)
	sd	t0,7(t1)
	li	t0,16
	sd	t0,-120(fp)
	li	t0,42
	sd	t0,-112(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,24
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_97
	j	orelse_98
body_97: 
	j	cont_99
cont_99: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	t0,t0,24
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,4
	sd	t0,-1(a0)
	add	a2,zero,a0
	ld	t0,-120(fp)
	sd	t0,7(a2)
	ld	t0,-112(fp)
	sd	t0,15(a2)
	ld	a0,-136(fp)
	ld	a1,-144(fp)
	ld	t0,-128(fp)
	jalr	t0
	add	t0,zero,a0
	sd	t0,-112(fp)
	la	t0,___make_gen___
	sd	t0,-120(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_100
	j	orelse_101
body_100: 
	j	cont_102
cont_102: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	t0,t0,16
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,2
	sd	t0,-1(a0)
	ld	t0,-120(fp)
	sd	t0,7(a0)
	add	t0,zero,a0
	sd	t0,-128(fp)
	ld	t0,-128(fp)
	ld	t0,7(t0)
	sd	t0,-144(fp)
	la	t0,gen_b
	sd	t0,-120(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_103
	j	orelse_104
body_103: 
	j	cont_105
cont_105: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	t0,t0,16
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,2
	sd	t0,-1(a0)
	add	t0,zero,a0
	sd	t0,-136(fp)
	ld	t0,-120(fp)
	ld	t1,-136(fp)
	sd	t0,7(t1)
	li	t0,10
	sd	t0,-152(fp)
	li	t0,2
	sd	t0,-120(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,24
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_106
	j	orelse_107
body_106: 
	j	cont_108
cont_108: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	t0,t0,24
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,4
	sd	t0,-1(a0)
	add	a2,zero,a0
	ld	t0,-152(fp)
	sd	t0,7(a2)
	ld	t0,-120(fp)
	sd	t0,15(a2)
	ld	a0,-128(fp)
	ld	a1,-136(fp)
	ld	t0,-144(fp)
	jalr	t0
	add	t0,zero,a0
	sd	t0,-120(fp)
	ld	t0,-112(fp)
	ld	t0,7(t0)
	sd	t0,-128(fp)
	ld	a0,-120(fp)
	ld	a2,7(a0)
	li	a1,20
	jalr	a2
	add	a1,zero,a0
	ld	a0,-112(fp)
	ld	t0,-128(fp)
	jalr	t0
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	ld	a0,-112(fp)
	ld	a2,7(a0)
	li	a1,10
	jalr	a2
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	ld	t0,-112(fp)
	sd	t0,-128(fp)
	ld	t0,-128(fp)
	ld	t0,7(t0)
	sd	t0,-112(fp)
	ld	a0,-120(fp)
	ld	a2,7(a0)
	li	a1,18
	jalr	a2
	add	a1,zero,a0
	ld	a0,-128(fp)
	ld	t0,-112(fp)
	jalr	t0
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	ld	a0,-120(fp)
	ld	a2,7(a0)
	li	a1,18
	jalr	a2
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	li	t0,0
	sd	t0,-112(fp)
	j	test_109
test_109: 
	ld	t0,-112(fp)
	li	t1,1000
	blt	t0,t1,body_110
	j	cont_111
body_110: 
	ld	a0,-120(fp)
	ld	a2,7(a0)
	ld	a1,-112(fp)
	jalr	a2
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	ld	t0,-112(fp)
	addi	t0,t0,2
	sd	t0,-112(fp)
	j	test_109
cont_111: 
	j	main_conclusion
main_conclusion: 
	ld	s8,-24(fp)
	ld	s7,-32(fp)
	ld	s2,-40(fp)
	ld	s1,-48(fp)
	ld	s9,-56(fp)
	ld	s10,-64(fp)
	ld	s6,-72(fp)
	ld	s11,-80(fp)
	ld	s3,-88(fp)
	ld	s4,-96(fp)
	ld	s5,-104(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,160
	addi	a0,zero,0
	ret
orelse_107: 
	add	a0,zero,sp
	li	a1,3
	call	gc_collect
	j	cont_108
orelse_104: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_105
orelse_101: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_102
orelse_98: 
	add	a0,zero,sp
	li	a1,3
	call	gc_collect
	j	cont_99
orelse_95: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_96
orelse_92: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_93