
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
	sd	t0,-24(fp)
	add	t0,zero,a2
	sd	t0,-32(fp)
	ld	a0,-24(fp)
	ld	a2,7(a0)
	li	a1,10
	jalr	a2
	ld	a1,-32(fp)
	ld	a1,15(a1)
	li	t0,118
	add	a1,t0,a1
	add	t0,a1,a0
	ld	t1,-32(fp)
	sd	t0,7(t1)
	ld	a0,-24(fp)
	ld	a2,7(a0)
	ld	a1,-32(fp)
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
	sd	t0,-48(fp)
	add	t0,zero,a2
	sd	t0,-32(fp)
	la	t0,___make_gen___
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_5
	j	orelse_6
body_5: 
	j	cont_7
cont_7: 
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
	sd	t0,-56(fp)
	ld	t0,-56(fp)
	ld	t0,7(t0)
	sd	t0,-40(fp)
	la	t0,gen_c
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_8
	j	orelse_9
body_8: 
	j	cont_10
cont_10: 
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
	sd	t0,-64(fp)
	ld	t0,-24(fp)
	ld	t1,-64(fp)
	sd	t0,7(t1)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,8
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_11
	j	orelse_12
body_11: 
	j	cont_13
cont_13: 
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
	ld	a0,-56(fp)
	ld	a1,-64(fp)
	ld	t0,-40(fp)
	jalr	t0
	add	t0,zero,a0
	sd	t0,-40(fp)
	ld	a0,-32(fp)
	ld	a0,15(a0)
	li	t1,0
	bne	a0,t1,body_14
	j	orelse_15
body_14: 
	li	t0,0
	sd	t0,-24(fp)
	j	test_17
test_17: 
	j	body_18
body_18: 
	ld	a0,-48(fp)
	ld	a2,7(a0)
	ld	a1,-24(fp)
	jalr	a2
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	ld	a0,-32(fp)
	ld	a0,7(a0)
	ld	t0,-24(fp)
	add	t0,t0,a0
	sd	t0,-24(fp)
	ld	a0,-40(fp)
	ld	a2,7(a0)
	li	a1,0
	jalr	a2
	ld	t0,-24(fp)
	add	t0,t0,a0
	sd	t0,-24(fp)
	j	test_17
orelse_15: 
	ld	a0,-48(fp)
	ld	a2,7(a0)
	li	a1,-2
	jalr	a2
	li	a0,40
	j	gen_b_conclusion
	j	cont_16
cont_16: 
	li	a0,10
	j	gen_b_conclusion
	j	gen_b_conclusion
gen_b_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,64
	ret
orelse_12: 
	add	a0,zero,sp
	li	a1,1
	call	gc_collect
	j	cont_13
orelse_9: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_10
orelse_6: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_7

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
	j	test_20
test_20: 
	j	body_21
body_21: 
	ld	a0,-24(fp)
	ld	a2,7(a0)
	ld	a1,-32(fp)
	jalr	a2
	ld	t0,-32(fp)
	addi	t0,t0,2
	sd	t0,-32(fp)
	j	test_20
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
	sd	t0,-32(fp)
	ld	t0,15(a0)
	sd	t0,-56(fp)
	ld	t0,23(a0)
	sd	t0,-48(fp)
	ld	t0,31(a0)
	sd	t0,-40(fp)
	la	t0,___make_gen_trampoline___
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_23
	j	orelse_24
body_23: 
	j	cont_25
cont_25: 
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
	ld	a5,7(a0)
	ld	a1,-40(fp)
	ld	a1,7(a1)
	ld	a2,-56(fp)
	ld	a2,7(a2)
	ld	a4,-48(fp)
	ld	a4,7(a4)
	ld	a3,-32(fp)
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
orelse_24: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_25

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
	sd	t0,-32(fp)
	add	t0,zero,a2
	sd	t0,-24(fp)
	li	t0,0
	sd	t0,-40(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_26
	j	orelse_27
body_26: 
	j	cont_28
cont_28: 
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
	sd	t0,-48(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_29
	j	orelse_30
body_29: 
	j	cont_31
cont_31: 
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
	blt	a1,a0,body_32
	j	orelse_33
body_32: 
	j	cont_34
cont_34: 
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
	sd	t0,-40(fp)
	li	t0,0
	sd	t0,-56(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,32
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_35
	j	orelse_36
body_35: 
	j	cont_37
cont_37: 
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
	ld	t0,-40(fp)
	sd	t0,15(a0)
	ld	t0,-56(fp)
	sd	t0,23(a0)
	add	t0,zero,a0
	ld	t1,-48(fp)
	sd	t0,7(t1)
	la	t0,lambda_0
	sd	t0,-40(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,40
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_38
	j	orelse_39
body_38: 
	j	cont_40
cont_40: 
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
	ld	t0,-40(fp)
	sd	t0,7(a0)
	ld	t0,-48(fp)
	sd	t0,15(a0)
	ld	t0,-24(fp)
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
orelse_39: 
	add	a0,zero,sp
	li	a1,5
	call	gc_collect
	j	cont_40
orelse_36: 
	add	a0,zero,sp
	li	a1,4
	call	gc_collect
	j	cont_37
orelse_33: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_34
orelse_30: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_31
orelse_27: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_28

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
	sd	t0,-40(fp)
	ld	t0,23(a0)
	sd	t0,-64(fp)
	ld	t0,31(a0)
	sd	t0,-48(fp)
	ld	t0,39(a0)
	sd	t0,-24(fp)
	la	t0,___step___
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_41
	j	orelse_42
body_41: 
	j	cont_43
cont_43: 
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
	ld	a1,-24(fp)
	ld	a1,7(a1)
	ld	a3,-64(fp)
	ld	a3,7(a3)
	ld	a4,-48(fp)
	ld	a4,7(a4)
	ld	a5,-40(fp)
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
orelse_42: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_43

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
	sd	t0,-32(fp)
	add	t0,zero,a2
	sd	t0,-56(fp)
	add	t0,zero,a3
	sd	t0,-24(fp)
	add	t0,zero,a4
	sd	t0,-48(fp)
	ld	t0,-48(fp)
	sd	t0,-40(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_44
	j	orelse_45
body_44: 
	j	cont_46
cont_46: 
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
	sd	t0,-48(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_47
	j	orelse_48
body_47: 
	j	cont_49
cont_49: 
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
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_50
	j	orelse_51
body_50: 
	j	cont_52
cont_52: 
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
	sd	t0,-40(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_53
	j	orelse_54
body_53: 
	j	cont_55
cont_55: 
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
	sd	t0,-56(fp)
	la	t0,lambda_1
	sd	t0,-40(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,48
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_56
	j	orelse_57
body_56: 
	j	cont_58
cont_58: 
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
	ld	t0,-40(fp)
	sd	t0,7(a0)
	ld	t0,-48(fp)
	sd	t0,15(a0)
	ld	t0,-32(fp)
	sd	t0,23(a0)
	ld	t0,-24(fp)
	sd	t0,31(a0)
	ld	t0,-56(fp)
	sd	t0,39(a0)
	add	t0,zero,a0
	sd	t0,-24(fp)
	la	t0,___callcc___
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_59
	j	orelse_60
body_59: 
	j	cont_61
cont_61: 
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
	j	___make_gen_trampoline____conclusion
	j	___make_gen_trampoline____conclusion
___make_gen_trampoline____conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,64
	ret
orelse_60: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_61
orelse_57: 
	add	a0,zero,sp
	li	a1,6
	call	gc_collect
	j	cont_58
orelse_54: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_55
orelse_51: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_52
orelse_48: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_49
orelse_45: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_46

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
	sd	t0,-40(fp)
	ld	t0,15(a0)
	sd	t0,-32(fp)
	la	t0,___gen_step_trampoline___
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_62
	j	orelse_63
body_62: 
	j	cont_64
cont_64: 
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
	ld	a3,7(a0)
	ld	a2,-32(fp)
	ld	a2,7(a2)
	ld	a1,-40(fp)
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
orelse_63: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_64

	.globl	___step___
	.align	8
___step___: 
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
	j	___step____start
___step____start: 
	add	t0,zero,a1
	sd	t0,-32(fp)
	add	t0,zero,a2
	sd	t0,-56(fp)
	add	t0,zero,a3
	sd	t0,-40(fp)
	add	t0,zero,a4
	sd	t0,-24(fp)
	add	t0,zero,a5
	sd	t0,-48(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_65
	j	orelse_66
body_65: 
	j	cont_67
cont_67: 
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
	ld	a0,-32(fp)
	ld	a0,7(a0)
	ld	t0,-56(fp)
	sd	t0,15(a0)
	ld	a0,-32(fp)
	ld	a0,7(a0)
	ld	a0,23(a0)
	li	t1,2
	beq	a0,t1,body_68
	j	orelse_69
body_68: 
	ld	a0,-32(fp)
	ld	a0,7(a0)
	ld	a0,7(a0)
	ld	a2,7(a0)
	ld	a1,-24(fp)
	jalr	a2
	j	cont_70
cont_70: 
	j	___step____conclusion
___step____conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,64
	ret
orelse_69: 
	ld	a0,-32(fp)
	ld	a0,7(a0)
	ld	a0,23(a0)
	li	t1,0
	beq	a0,t1,body_71
	j	orelse_72
body_71: 
	ld	a0,-32(fp)
	ld	a0,7(a0)
	li	t0,2
	sd	t0,23(a0)
	la	t0,lambda_2
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,24
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_74
	j	orelse_75
body_74: 
	j	cont_76
cont_76: 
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
	ld	t0,-24(fp)
	sd	t0,7(a0)
	ld	t0,-32(fp)
	sd	t0,15(a0)
	add	a1,zero,a0
	ld	a0,-40(fp)
	ld	a3,7(a0)
	ld	a2,-48(fp)
	jalr	a3
	add	a1,zero,a0
	ld	a0,-32(fp)
	ld	a0,7(a0)
	li	t0,4
	sd	t0,23(a0)
	ld	a0,-32(fp)
	ld	a0,7(a0)
	ld	a0,15(a0)
	ld	a2,7(a0)
	jalr	a2
	j	cont_73
cont_73: 
	j	cont_70
orelse_75: 
	add	a0,zero,sp
	li	a1,3
	call	gc_collect
	j	cont_76
orelse_72: 
	li	a0,-2
	j	___step____conclusion
	j	cont_73
orelse_66: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_67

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
	sd	t0,-40(fp)
	ld	t0,15(a0)
	sd	t0,-48(fp)
	ld	t0,23(a0)
	sd	t0,-32(fp)
	la	t0,___gen_step___
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_77
	j	orelse_78
body_77: 
	j	cont_79
cont_79: 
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
	ld	a4,7(a0)
	ld	a1,-32(fp)
	ld	a1,7(a1)
	ld	a3,-48(fp)
	ld	a3,7(a3)
	ld	a2,-40(fp)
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
orelse_78: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_79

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
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_80
	j	orelse_81
body_80: 
	j	cont_82
cont_82: 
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
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_83
	j	orelse_84
body_83: 
	j	cont_85
cont_85: 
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
	la	t0,lambda_3
	sd	t0,-40(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,32
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_86
	j	orelse_87
body_86: 
	j	cont_88
cont_88: 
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
	ld	t0,-40(fp)
	sd	t0,7(a0)
	ld	t0,-32(fp)
	sd	t0,15(a0)
	ld	t0,-24(fp)
	sd	t0,23(a0)
	add	t0,zero,a0
	sd	t0,-32(fp)
	la	t0,___callcc___
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_89
	j	orelse_90
body_89: 
	j	cont_91
cont_91: 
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
	j	___gen_step_trampoline____conclusion
	j	___gen_step_trampoline____conclusion
___gen_step_trampoline____conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	ret
orelse_90: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_91
orelse_87: 
	add	a0,zero,sp
	li	a1,4
	call	gc_collect
	j	cont_88
orelse_84: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_85
orelse_81: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_82

	.globl	___gen_step___
	.align	8
___gen_step___: 
	addi	sp,sp,-16
	sd	ra,8(sp)
	sd	fp,0(sp)
	addi	fp,sp,16
	j	___gen_step____start
___gen_step____start: 
	add	a0,zero,a1
	add	a1,zero,a2
	add	t0,zero,a1
	sd	t0,7(a0)
	ld	a0,15(a0)
	ld	a2,7(a0)
	add	a1,zero,a3
	jalr	a2
	li	a0,0
	j	___gen_step____conclusion
	j	___gen_step____conclusion
___gen_step____conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,16
	ret

	.globl	lambda_4
	.align	8
lambda_4: 
	addi	sp,sp,-48
	sd	zero,0(sp)
	sd	ra,40(sp)
	sd	fp,32(sp)
	addi	fp,sp,48
	sd	s1,-24(fp)
	sd	s3,-32(fp)
	sd	s2,-40(fp)
	j	lambda_4_start
lambda_4_start: 
	add	s1,zero,a1
	ld	a0,15(a0)
	ld	s2,7(a0)
	add	a0,zero,sp
	add	a1,zero,s2
	call	rt_create_stack_trampoline
	add	sp,zero,a0
	add	a0,zero,s2
	add	a1,zero,s1
	call	rt_invoke_cont
	j	___callcc___invoke_cont_cleanup___
	add	a0,zero,s3
	j	lambda_4_conclusion
	j	lambda_4_conclusion
lambda_4_conclusion: 
	ld	s1,-24(fp)
	ld	s3,-32(fp)
	ld	s2,-40(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	ret

	.globl	___callcc___
	.align	8
___callcc___: 
	addi	sp,sp,-128
	sd	zero,16(sp)
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,120(sp)
	sd	fp,112(sp)
	addi	fp,sp,128
	sd	s1,-24(fp)
	sd	s4,-32(fp)
	sd	s3,-40(fp)
	sd	s2,-48(fp)
	sd	s5,-56(fp)
	sd	s11,-64(fp)
	sd	s6,-72(fp)
	sd	s10,-80(fp)
	sd	s9,-88(fp)
	sd	s8,-96(fp)
	sd	s7,-104(fp)
	j	___callcc____start
___callcc____start: 
	add	t0,zero,a1
	sd	t0,-120(fp)
	li	t0,0
	sd	t0,-112(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_92
	j	orelse_93
body_92: 
	j	cont_94
cont_94: 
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
	sd	t0,-128(fp)
	add	a0,zero,sp
	add	a1,zero,fp
	call	rt_capture_cont
	add	t0,zero,a0
	ld	t1,-128(fp)
	sd	t0,7(t1)
	la	t0,lambda_4
	sd	t0,-112(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,24
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_95
	j	orelse_96
body_95: 
	j	cont_97
cont_97: 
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
	ld	t0,-112(fp)
	sd	t0,7(a0)
	ld	t0,-128(fp)
	sd	t0,15(a0)
	add	a1,zero,a0
	ld	a0,-120(fp)
	ld	a2,7(a0)
	jalr	a2
	j	___callcc____conclusion
	j	___callcc____conclusion
___callcc____conclusion: 
	ld	s1,-24(fp)
	ld	s4,-32(fp)
	ld	s3,-40(fp)
	ld	s2,-48(fp)
	ld	s5,-56(fp)
	ld	s11,-64(fp)
	ld	s6,-72(fp)
	ld	s10,-80(fp)
	ld	s9,-88(fp)
	ld	s8,-96(fp)
	ld	s7,-104(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,128
	ret
orelse_96: 
	add	a0,zero,sp
	li	a1,3
	call	gc_collect
	j	cont_97
orelse_93: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_94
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
	sd	s1,-24(fp)
	sd	s4,-32(fp)
	sd	s3,-40(fp)
	sd	s2,-48(fp)
	sd	s5,-56(fp)
	sd	s11,-64(fp)
	sd	s6,-72(fp)
	sd	s10,-80(fp)
	sd	s9,-88(fp)
	sd	s8,-96(fp)
	sd	s7,-104(fp)
	add	s1,zero,zero
	add	s4,zero,zero
	add	s3,zero,zero
	add	s2,zero,zero
	add	s5,zero,zero
	add	s11,zero,zero
	add	s6,zero,zero
	add	s10,zero,zero
	add	s9,zero,zero
	add	s8,zero,zero
	add	s7,zero,zero
	addi	a0,fp,-104
	li	a1,16
	call	gc_init
	j	main_start
main_start: 
	la	t0,___make_gen___
	sd	t0,-112(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_98
	j	orelse_99
body_98: 
	j	cont_100
cont_100: 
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
	sd	t0,-112(fp)
	ld	t0,-112(fp)
	ld	t0,7(t0)
	sd	t0,-128(fp)
	la	t0,gen_a
	sd	t0,-120(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_101
	j	orelse_102
body_101: 
	j	cont_103
cont_103: 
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
	li	t0,16
	sd	t0,-144(fp)
	li	t0,42
	sd	t0,-120(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,24
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_104
	j	orelse_105
body_104: 
	j	cont_106
cont_106: 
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
	ld	t0,-144(fp)
	sd	t0,7(a2)
	ld	t0,-120(fp)
	sd	t0,15(a2)
	ld	a0,-112(fp)
	ld	a1,-136(fp)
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
	blt	a1,a0,body_107
	j	orelse_108
body_107: 
	j	cont_109
cont_109: 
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
	sd	t0,-136(fp)
	ld	t0,-136(fp)
	ld	t0,7(t0)
	sd	t0,-128(fp)
	la	t0,gen_b
	sd	t0,-120(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_110
	j	orelse_111
body_110: 
	j	cont_112
cont_112: 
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
	ld	t0,-120(fp)
	ld	t1,-144(fp)
	sd	t0,7(t1)
	li	t0,10
	sd	t0,-152(fp)
	li	t0,2
	sd	t0,-120(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,24
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_113
	j	orelse_114
body_113: 
	j	cont_115
cont_115: 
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
	ld	a0,-136(fp)
	ld	a1,-144(fp)
	ld	t0,-128(fp)
	jalr	t0
	add	t0,zero,a0
	sd	t0,-128(fp)
	ld	t0,-112(fp)
	ld	t0,7(t0)
	sd	t0,-120(fp)
	ld	a0,-128(fp)
	ld	a2,7(a0)
	li	a1,20
	jalr	a2
	add	a1,zero,a0
	ld	a0,-112(fp)
	ld	t0,-120(fp)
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
	sd	t0,-120(fp)
	ld	t0,-120(fp)
	ld	t0,7(t0)
	sd	t0,-112(fp)
	ld	a0,-128(fp)
	ld	a2,7(a0)
	li	a1,18
	jalr	a2
	add	a1,zero,a0
	ld	a0,-120(fp)
	ld	t0,-112(fp)
	jalr	t0
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	ld	a0,-128(fp)
	ld	a2,7(a0)
	li	a1,18
	jalr	a2
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	li	t0,0
	sd	t0,-112(fp)
	j	test_116
test_116: 
	ld	t0,-112(fp)
	li	t1,1000
	blt	t0,t1,body_117
	j	cont_118
body_117: 
	ld	a0,-128(fp)
	ld	a2,7(a0)
	ld	a1,-112(fp)
	jalr	a2
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	ld	t0,-112(fp)
	addi	t0,t0,2
	sd	t0,-112(fp)
	j	test_116
cont_118: 
	j	main_conclusion
main_conclusion: 
	ld	s1,-24(fp)
	ld	s4,-32(fp)
	ld	s3,-40(fp)
	ld	s2,-48(fp)
	ld	s5,-56(fp)
	ld	s11,-64(fp)
	ld	s6,-72(fp)
	ld	s10,-80(fp)
	ld	s9,-88(fp)
	ld	s8,-96(fp)
	ld	s7,-104(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,160
	addi	a0,zero,0
	ret
orelse_114: 
	add	a0,zero,sp
	li	a1,3
	call	gc_collect
	j	cont_115
orelse_111: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_112
orelse_108: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_109
orelse_105: 
	add	a0,zero,sp
	li	a1,3
	call	gc_collect
	j	cont_106
orelse_102: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_103
orelse_99: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_100