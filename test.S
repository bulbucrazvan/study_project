
	.globl	id_cont
	.align	8
id_cont: 
	addi	sp,sp,-16
	sd	ra,8(sp)
	sd	fp,0(sp)
	addi	fp,sp,16
	j	id_cont_start
id_cont_start: 
	add	a0,zero,a1
	j	id_cont_conclusion
	j	id_cont_conclusion
id_cont_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,16
	ret

	.globl	lambda_0
	.align	8
lambda_0: 
	addi	sp,sp,-48
	sd	zero,24(sp)
	sd	zero,16(sp)
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,40(sp)
	sd	fp,32(sp)
	addi	fp,sp,48
	j	lambda_0_start
lambda_0_start: 
	add	t0,zero,a1
	sd	t0,-32(fp)
	ld	t0,15(a0)
	sd	t0,-48(fp)
	ld	t0,23(a0)
	sd	t0,-24(fp)
	la	t0,gen_step
	sd	t0,-40(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_3
	j	orelse_4
body_3: 
	j	cont_5
cont_5: 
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
	ld	a4,7(a0)
	ld	a1,-48(fp)
	ld	a1,7(a1)
	ld	a3,-24(fp)
	ld	a3,7(a3)
	ld	a2,-32(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	jr	a4, 0
	j	lambda_0_conclusion
lambda_0_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	ret
orelse_4: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_5

	.globl	step
	.align	8
step: 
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
	j	step_start
step_start: 
	add	t0,zero,a1
	sd	t0,-32(fp)
	add	t0,zero,a2
	sd	t0,-24(fp)
	add	t0,zero,a3
	sd	t0,-48(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_6
	j	orelse_7
body_6: 
	j	cont_8
cont_8: 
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
	sd	t0,-40(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_9
	j	orelse_10
body_9: 
	j	cont_11
cont_11: 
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
	ld	a0,-32(fp)
	ld	a0,7(a0)
	ld	t0,-24(fp)
	sd	t0,15(a0)
	ld	a0,-32(fp)
	ld	a0,7(a0)
	ld	a0,23(a0)
	li	t1,0
	bne	a0,t1,body_12
	j	orelse_13
body_12: 
	ld	a0,-32(fp)
	ld	a0,7(a0)
	ld	t0,7(a0)
	sd	t0,-24(fp)
	add	a0,zero,sp
	ld	a1,-24(fp)
	ld	a1,0(a1)
	call	rt_create_stack_trampoline
	add	sp,zero,a0
	ld	a0,-24(fp)
	li	a1,220
	call	rt_invoke_cont
	j	___invoke_cont_cleanup___
	j	cont_14
cont_14: 
	li	a0,20
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	li	a0,-2
	j	step_conclusion
	j	step_conclusion
step_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,64
	ret
orelse_13: 
	ld	a0,-32(fp)
	ld	a0,7(a0)
	li	t0,2
	sd	t0,23(a0)
	li	t0,0
	ld	t1,-40(fp)
	sd	t0,7(t1)
	j	test_15
test_15: 
	ld	a0,-40(fp)
	ld	a0,7(a0)
	ld	t1,-48(fp)
	blt	a0,t1,body_16
	j	cont_17
body_16: 
	la	t0,lambda_0
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,32
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_18
	j	orelse_19
body_18: 
	j	cont_20
cont_20: 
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
	ld	t0,-32(fp)
	sd	t0,15(a0)
	ld	t0,-40(fp)
	sd	t0,23(a0)
	add	t0,zero,a0
	sd	t0,-56(fp)
	la	t0,___callcc___
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_21
	j	orelse_22
body_21: 
	j	cont_23
cont_23: 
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
	ld	a1,-56(fp)
	jalr	a2
	ld	a0,-40(fp)
	ld	a0,7(a0)
	addi	t0,a0,2
	ld	t1,-40(fp)
	sd	t0,7(t1)
	j	test_15
orelse_22: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_23
orelse_19: 
	add	a0,zero,sp
	li	a1,4
	call	gc_collect
	j	cont_20
cont_17: 
	li	a0,-2
	j	step_conclusion
	j	cont_14
orelse_10: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_11
orelse_7: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_8

	.globl	gen_step
	.align	8
gen_step: 
	addi	sp,sp,-32
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,24(sp)
	sd	fp,16(sp)
	addi	fp,sp,32
	j	gen_step_start
gen_step_start: 
	add	a0,zero,a1
	add	a1,zero,a2
	add	t0,zero,a3
	sd	t0,-32(fp)
	add	t0,zero,a1
	sd	t0,7(a0)
	ld	t0,15(a0)
	sd	t0,-24(fp)
	add	a0,zero,sp
	ld	a1,-24(fp)
	ld	a1,0(a1)
	call	rt_create_stack_trampoline
	add	sp,zero,a0
	ld	a0,-24(fp)
	ld	a1,-32(fp)
	call	rt_invoke_cont
	j	___invoke_cont_cleanup___
	li	a0,0
	j	gen_step_conclusion
	j	gen_step_conclusion
gen_step_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,32
	ret

	.globl	lambda_1
	.align	8
lambda_1: 
	addi	sp,sp,-48
	sd	zero,24(sp)
	sd	zero,16(sp)
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,40(sp)
	sd	fp,32(sp)
	addi	fp,sp,48
	j	lambda_1_start
lambda_1_start: 
	add	t0,zero,a1
	sd	t0,-40(fp)
	ld	t0,15(a0)
	sd	t0,-24(fp)
	ld	t0,23(a0)
	sd	t0,-32(fp)
	la	t0,step
	sd	t0,-48(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_24
	j	orelse_25
body_24: 
	j	cont_26
cont_26: 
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
	ld	a1,-24(fp)
	ld	a1,7(a1)
	ld	a3,-32(fp)
	ld	a3,7(a3)
	ld	a2,-40(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	jr	a4, 0
	j	lambda_1_conclusion
lambda_1_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	ret
orelse_25: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_26

	.globl	lambda_2
	.align	8
lambda_2: 
	addi	sp,sp,-32
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,24(sp)
	sd	fp,16(sp)
	addi	fp,sp,32
	j	lambda_2_start
lambda_2_start: 
	ld	t0,15(a0)
	sd	t0,-24(fp)
	la	t0,___callcc___
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_27
	j	orelse_28
body_27: 
	j	cont_29
cont_29: 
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
	ld	a1,7(a1)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,32
	jr	a2, 0
	j	lambda_2_conclusion
lambda_2_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,32
	ret
orelse_28: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_29

	.globl	make_gen
	.align	8
make_gen: 
	addi	sp,sp,-80
	sd	zero,56(sp)
	sd	zero,48(sp)
	sd	zero,40(sp)
	sd	zero,32(sp)
	sd	zero,24(sp)
	sd	zero,16(sp)
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,72(sp)
	sd	fp,64(sp)
	addi	fp,sp,80
	j	make_gen_start
make_gen_start: 
	add	t0,zero,a1
	sd	t0,-32(fp)
	li	t0,0
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_30
	j	orelse_31
body_30: 
	j	cont_32
cont_32: 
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
	li	t0,0
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_33
	j	orelse_34
body_33: 
	j	cont_35
cont_35: 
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
	ld	t0,-32(fp)
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_36
	j	orelse_37
body_36: 
	j	cont_38
cont_38: 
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
	la	t0,___callcc___
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_39
	j	orelse_40
body_39: 
	j	cont_41
cont_41: 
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
	sd	t0,-24(fp)
	la	t0,id_cont
	sd	t0,-64(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_42
	j	orelse_43
body_42: 
	j	cont_44
cont_44: 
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
	add	a1,zero,a0
	ld	t0,-64(fp)
	sd	t0,7(a1)
	ld	a0,-56(fp)
	ld	t0,-24(fp)
	jalr	t0
	add	t0,zero,a0
	sd	t0,-64(fp)
	la	t0,___callcc___
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_45
	j	orelse_46
body_45: 
	j	cont_47
cont_47: 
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
	ld	t0,-24(fp)
	ld	t0,7(t0)
	sd	t0,-56(fp)
	la	t0,id_cont
	sd	t0,-72(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_48
	j	orelse_49
body_48: 
	j	cont_50
cont_50: 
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
	add	a1,zero,a0
	ld	t0,-72(fp)
	sd	t0,7(a1)
	ld	a0,-24(fp)
	ld	t0,-56(fp)
	jalr	t0
	add	a1,zero,a0
	li	a0,0
	ld	t0,-64(fp)
	sd	t0,-56(fp)
	add	t0,zero,a1
	sd	t0,-24(fp)
	add	t0,zero,a0
	sd	t0,-64(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,32
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_51
	j	orelse_52
body_51: 
	j	cont_53
cont_53: 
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
	ld	t0,-56(fp)
	sd	t0,7(a0)
	ld	t0,-24(fp)
	sd	t0,15(a0)
	ld	t0,-64(fp)
	sd	t0,23(a0)
	add	t0,zero,a0
	ld	t1,-48(fp)
	sd	t0,7(t1)
	la	t0,lambda_1
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,32
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_54
	j	orelse_55
body_54: 
	j	cont_56
cont_56: 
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
	ld	t0,-48(fp)
	sd	t0,15(a0)
	ld	t0,-32(fp)
	sd	t0,23(a0)
	add	t0,zero,a0
	ld	t1,-40(fp)
	sd	t0,7(t1)
	la	t0,lambda_2
	sd	t0,-24(fp)
	ld	t0,-40(fp)
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,24
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_57
	j	orelse_58
body_57: 
	j	cont_59
cont_59: 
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
	j	make_gen_conclusion
	j	make_gen_conclusion
make_gen_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,80
	ret
orelse_58: 
	add	a0,zero,sp
	li	a1,3
	call	gc_collect
	j	cont_59
orelse_55: 
	add	a0,zero,sp
	li	a1,4
	call	gc_collect
	j	cont_56
orelse_52: 
	add	a0,zero,sp
	li	a1,4
	call	gc_collect
	j	cont_53
orelse_49: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_50
orelse_46: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_47
orelse_43: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_44
orelse_40: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_41
orelse_37: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_38
orelse_34: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_35
orelse_31: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_32

	.globl	main
	.align	8
main: 
	addi	sp,sp,-112
	sd	zero,0(sp)
	sd	ra,104(sp)
	sd	fp,96(sp)
	addi	fp,sp,112
	sd	s11,-24(fp)
	sd	s2,-32(fp)
	sd	s7,-40(fp)
	sd	s1,-48(fp)
	sd	s9,-56(fp)
	sd	s4,-64(fp)
	sd	s6,-72(fp)
	sd	s10,-80(fp)
	sd	s5,-88(fp)
	sd	s3,-96(fp)
	sd	s8,-104(fp)
	add	s11,zero,zero
	add	s2,zero,zero
	add	s7,zero,zero
	add	s1,zero,zero
	add	s9,zero,zero
	add	s4,zero,zero
	add	s6,zero,zero
	add	s10,zero,zero
	add	s5,zero,zero
	add	s3,zero,zero
	add	s8,zero,zero
	addi	a0,fp,-104
	li	a1,16384
	call	gc_init
	j	main_start
main_start: 
	la	t0,make_gen
	sd	t0,-112(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_60
	j	orelse_61
body_60: 
	j	cont_62
cont_62: 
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
	ld	a2,7(a0)
	li	a1,10
	jalr	a2
	add	s1,zero,a0
	ld	a1,7(a0)
	jalr	a1
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	add	a0,zero,s1
	ld	a1,7(a0)
	jalr	a1
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	add	a0,zero,s1
	ld	a1,7(a0)
	jalr	a1
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	add	a0,zero,s1
	ld	a1,7(a0)
	jalr	a1
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	add	a0,zero,s1
	ld	a1,7(a0)
	jalr	a1
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	add	a0,zero,s1
	ld	a1,7(a0)
	jalr	a1
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	li	a0,10
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	j	main_conclusion
main_conclusion: 
	ld	s11,-24(fp)
	ld	s2,-32(fp)
	ld	s7,-40(fp)
	ld	s1,-48(fp)
	ld	s9,-56(fp)
	ld	s4,-64(fp)
	ld	s6,-72(fp)
	ld	s10,-80(fp)
	ld	s5,-88(fp)
	ld	s3,-96(fp)
	ld	s8,-104(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,112
	addi	a0,zero,0
	ret
orelse_61: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_62

	.globl	___callcc___
	.align	8
___callcc___: 
	addi	sp,sp,-224
	sd	ra,216(sp)
	sd	fp,208(sp)
	addi	fp,sp,224
	sd	s9,-24(fp)
	sd	t3,-32(fp)
	sd	s6,-40(fp)
	sd	a5,-48(fp)
	sd	a2,-56(fp)
	sd	t1,-64(fp)
	sd	t4,-72(fp)
	sd	s7,-80(fp)
	sd	s11,-88(fp)
	sd	s2,-96(fp)
	sd	s1,-104(fp)
	sd	t0,-112(fp)
	sd	a1,-120(fp)
	sd	s4,-128(fp)
	sd	a7,-136(fp)
	sd	t5,-144(fp)
	sd	a6,-152(fp)
	sd	t6,-160(fp)
	sd	s10,-168(fp)
	sd	a3,-176(fp)
	sd	a4,-184(fp)
	sd	s5,-192(fp)
	sd	s3,-200(fp)
	sd	s8,-208(fp)
	sd	t2,-216(fp)
	j	___callcc____start
___callcc____start: 
	add	t0,zero,a1
	sd	t0,-24(fp)
	add	a0,zero,sp
	add	a1,zero,ra
	add	a2,zero,fp
	call	rt_capture_cont
	add	a1,zero,a0
	ld	a0,-24(fp)
	ld	a2,7(a0)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,32
	jr	a2, 0
	j	___callcc____conclusion
___callcc____conclusion: 
	ld	s9,-24(fp)
	ld	t3,-32(fp)
	ld	s6,-40(fp)
	ld	a5,-48(fp)
	ld	a2,-56(fp)
	ld	t1,-64(fp)
	ld	t4,-72(fp)
	ld	s7,-80(fp)
	ld	s11,-88(fp)
	ld	s2,-96(fp)
	ld	s1,-104(fp)
	ld	t0,-112(fp)
	ld	a1,-120(fp)
	ld	s4,-128(fp)
	ld	a7,-136(fp)
	ld	t5,-144(fp)
	ld	a6,-152(fp)
	ld	t6,-160(fp)
	ld	s10,-168(fp)
	ld	a3,-176(fp)
	ld	a4,-184(fp)
	ld	s5,-192(fp)
	ld	s3,-200(fp)
	ld	s8,-208(fp)
	ld	t2,-216(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,224
	ret
	.align	8
___invoke_cont_cleanup___: 
	ld	sp,0(a0)
	ld	ra,8(a0)
	ld	fp,16(a0)
	ld	a0,24(a0)
	j	___callcc____conclusion