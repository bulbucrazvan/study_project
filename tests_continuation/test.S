
	.globl	tail
	.align	8
tail: 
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
	j	tail_start
tail_start: 
	add	t0,zero,a1
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,8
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
	addi	t0,t0,8
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,0
	sd	t0,-1(a0)
	add	a1,zero,a0
	li	t0,2
	sd	t0,-64(fp)
	j	test_8
test_8: 
	ld	a0,-24(fp)
	ld	a0,-1(a0)
	ld	t0,-64(fp)
	blt	t0,a0,body_9
	j	cont_10
body_9: 
	add	t0,zero,a1
	sd	t0,-56(fp)
	ld	t0,-64(fp)
	sd	t0,-32(fp)
	ld	a0,-24(fp)
	ld	a0,-1(a0)
	ld	t0,-32(fp)
	blt	t0,a0,body_11
	j	orelse_12
body_11: 
	ld	t0,-32(fp)
	li	t1,0
	bge	t0,t1,body_14
	j	orelse_15
body_14: 
	j	cont_16
cont_16: 
	j	cont_13
cont_13: 
	ld	t0,-32(fp)
	addi	a0,t0,2
	slli	a0,a0,2
	ld	t1,-24(fp)
	add	a0,a0,t1
	ld	a0,-1(a0)
	add	t0,zero,a0
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_17
	j	orelse_18
body_17: 
	j	cont_19
cont_19: 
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
	ld	t0,-56(fp)
	ld	t0,-1(t0)
	sd	t0,-48(fp)
	ld	t0,-32(fp)
	ld	t0,-1(t0)
	sd	t0,-40(fp)
	ld	t0,-48(fp)
	ld	t1,-40(fp)
	add	t0,t0,t1
	sd	t0,-72(fp)
	ld	t0,-72(fp)
	addi	a1,t0,2
	srli	a1,a1,1
	slli	a0,a1,3
	la	a2,gc_free_ptr
	ld	a2,0(a2)
	add	a2,a2,a0
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a2,a0,body_20
	j	orelse_21
body_20: 
	j	cont_22
cont_22: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	ld	t0,-72(fp)
	addi	a1,t0,2
	slli	a1,a1,2
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	add	t0,t0,a1
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	ld	t0,-72(fp)
	sd	t0,-1(a0)
	li	a3,0
	li	a1,0
	j	test_23
test_23: 
	ld	t1,-48(fp)
	blt	a3,t1,body_24
	j	cont_25
body_24: 
	addi	a4,a1,2
	slli	a4,a4,2
	add	a4,a4,a0
	addi	a2,a3,2
	slli	a2,a2,2
	ld	t1,-56(fp)
	add	a2,a2,t1
	ld	t0,-1(a2)
	sd	t0,-1(a4)
	addi	a3,a3,2
	addi	a1,a1,2
	j	test_23
cont_25: 
	li	a3,0
	j	test_26
test_26: 
	ld	t1,-40(fp)
	blt	a3,t1,body_27
	j	cont_28
body_27: 
	addi	a2,a1,2
	slli	a2,a2,2
	add	a2,a2,a0
	addi	a4,a3,2
	slli	a4,a4,2
	ld	t1,-32(fp)
	add	a4,a4,t1
	ld	t0,-1(a4)
	sd	t0,-1(a2)
	addi	a3,a3,2
	addi	a1,a1,2
	j	test_26
cont_28: 
	add	a1,zero,a0
	ld	t0,-64(fp)
	addi	t0,t0,2
	sd	t0,-64(fp)
	j	test_8
orelse_21: 
	add	a0,zero,sp
	call	gc_collect
	j	cont_22
orelse_18: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_19
orelse_15: 
	call	rt_sys_exit
	j	cont_16
orelse_12: 
	call	rt_sys_exit
	j	cont_13
cont_10: 
	add	a0,zero,a1
	j	tail_conclusion
	j	tail_conclusion
tail_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,80
	ret
orelse_6: 
	add	a0,zero,sp
	li	a1,1
	call	gc_collect
	j	cont_7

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
	add	a2,zero,a0
	add	t0,zero,a1
	sd	t0,-24(fp)
	ld	a0,15(a2)
	ld	t0,23(a2)
	sd	t0,-56(fp)
	ld	t0,7(a0)
	sd	t0,-40(fp)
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
	add	t0,zero,a0
	sd	t0,-32(fp)
	ld	t0,-40(fp)
	ld	t1,-32(fp)
	sd	t0,7(t1)
	ld	t0,-24(fp)
	sd	t0,-48(fp)
	ld	t0,-48(fp)
	ld	t0,7(t0)
	sd	t0,-40(fp)
	la	t0,visit
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_32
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
	ld	t0,-24(fp)
	sd	t0,7(a0)
	ld	a2,7(a0)
	ld	a1,-56(fp)
	ld	a1,7(a1)
	jalr	a2
	add	a1,zero,a0
	ld	a0,-48(fp)
	ld	t0,-40(fp)
	jalr	t0
	ld	t0,-32(fp)
	add	a0,t0,a0
	j	lambda_0_conclusion
	j	lambda_0_conclusion
lambda_0_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,64
	ret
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

	.globl	visit
	.align	8
visit: 
	addi	sp,sp,-48
	sd	zero,24(sp)
	sd	zero,16(sp)
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,40(sp)
	sd	fp,32(sp)
	addi	fp,sp,48
	j	visit_start
visit_start: 
	add	t0,zero,a1
	sd	t0,-32(fp)
	li	t0,0
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_35
	j	orelse_36
body_35: 
	j	cont_37
cont_37: 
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
	li	t0,0
	sd	t0,-40(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_38
	j	orelse_39
body_38: 
	j	cont_40
cont_40: 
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
	ld	a0,-1(a0)
	li	t1,0
	beq	a0,t1,body_41
	j	orelse_42
body_41: 
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,8
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_44
	j	orelse_45
body_44: 
	j	cont_46
cont_46: 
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
	j	visit_conclusion
	j	cont_43
cont_43: 
	ld	t0,-32(fp)
	ld	t0,7(t0)
	ld	t1,-24(fp)
	sd	t0,7(t1)
	la	t0,tail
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
	ld	t0,-48(fp)
	sd	t0,7(a0)
	ld	a2,7(a0)
	ld	a1,-32(fp)
	jalr	a2
	add	t0,zero,a0
	ld	t1,-40(fp)
	sd	t0,7(t1)
	la	t0,lambda_0
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,32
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
	addi	t0,t0,32
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,6
	sd	t0,-1(a0)
	ld	t0,-32(fp)
	sd	t0,7(a0)
	ld	t0,-24(fp)
	sd	t0,15(a0)
	ld	t0,-40(fp)
	sd	t0,23(a0)
	add	t0,zero,a0
	sd	t0,-24(fp)
	la	t0,___shift___
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_53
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
	ld	t0,-32(fp)
	sd	t0,7(a0)
	ld	a2,7(a0)
	ld	a1,-24(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	jr	a2, 0
	j	visit_conclusion
visit_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	ret
orelse_54: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_55
orelse_51: 
	add	a0,zero,sp
	li	a1,4
	call	gc_collect
	j	cont_52
orelse_48: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_49
orelse_45: 
	add	a0,zero,sp
	li	a1,1
	call	gc_collect
	j	cont_46
orelse_42: 
	j	cont_43
orelse_39: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_40
orelse_36: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_37

	.globl	lambda_1
	.align	8
lambda_1: 
	addi	sp,sp,-32
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,24(sp)
	sd	fp,16(sp)
	addi	fp,sp,32
	j	lambda_1_start
lambda_1_start: 
	ld	t0,15(a0)
	sd	t0,-24(fp)
	la	t0,visit
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_56
	j	orelse_57
body_56: 
	j	cont_58
cont_58: 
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
	j	lambda_1_conclusion
lambda_1_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,32
	ret
orelse_57: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_58

	.globl	reverse
	.align	8
reverse: 
	addi	sp,sp,-32
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,24(sp)
	sd	fp,16(sp)
	addi	fp,sp,32
	j	reverse_start
reverse_start: 
	add	a0,zero,a1
	add	t0,zero,a0
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_59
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
	ld	t0,-24(fp)
	sd	t0,7(a0)
	la	t0,lambda_1
	sd	t0,-24(fp)
	add	t0,zero,a0
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,24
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
	addi	t0,t0,24
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,4
	sd	t0,-1(a0)
	ld	t0,-24(fp)
	sd	t0,7(a0)
	ld	t0,-32(fp)
	sd	t0,15(a0)
	add	t0,zero,a0
	sd	t0,-24(fp)
	la	t0,___reset___
	sd	t0,-32(fp)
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
	ld	a2,7(a0)
	ld	a1,-24(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,32
	jr	a2, 0
	j	reverse_conclusion
reverse_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,32
	ret
orelse_66: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_67
orelse_63: 
	add	a0,zero,sp
	li	a1,3
	call	gc_collect
	j	cont_64
orelse_60: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_61

	.globl	lambda_2
	.align	8
lambda_2: 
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
	j	lambda_2_start
lambda_2_start: 
	add	t0,zero,a1
	sd	t0,-24(fp)
	ld	t0,15(a0)
	sd	t0,-40(fp)
	ld	t0,23(a0)
	sd	t0,-56(fp)
	ld	t0,-40(fp)
	ld	t0,7(t0)
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_68
	j	orelse_69
body_68: 
	j	cont_70
cont_70: 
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
	ld	t0,-32(fp)
	ld	t1,-64(fp)
	sd	t0,7(t1)
	ld	t0,-24(fp)
	ld	t0,7(t0)
	sd	t0,-32(fp)
	ld	t0,-40(fp)
	ld	t0,7(t0)
	sd	t0,-40(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_71
	j	orelse_72
body_71: 
	j	cont_73
cont_73: 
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
	sd	t0,-48(fp)
	ld	t0,-40(fp)
	ld	t1,-48(fp)
	sd	t0,7(t1)
	la	t0,mirror
	sd	t0,-40(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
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
	addi	t0,t0,16
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,2
	sd	t0,-1(a0)
	ld	t0,-40(fp)
	sd	t0,7(a0)
	ld	a2,7(a0)
	ld	a1,-56(fp)
	ld	a1,7(a1)
	jalr	a2
	ld	t0,-48(fp)
	add	a1,t0,a0
	ld	a0,-24(fp)
	ld	t0,-32(fp)
	jalr	t0
	ld	t0,-64(fp)
	add	a0,t0,a0
	j	lambda_2_conclusion
	j	lambda_2_conclusion
lambda_2_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,64
	ret
orelse_75: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_76
orelse_72: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_73
orelse_69: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_70

	.globl	mirror
	.align	8
mirror: 
	addi	sp,sp,-48
	sd	zero,24(sp)
	sd	zero,16(sp)
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,40(sp)
	sd	fp,32(sp)
	addi	fp,sp,48
	j	mirror_start
mirror_start: 
	add	t0,zero,a1
	sd	t0,-48(fp)
	li	t0,0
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
	add	t0,zero,a0
	sd	t0,-40(fp)
	li	t0,0
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_80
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
	ld	t0,-24(fp)
	sd	t0,7(a0)
	add	t0,zero,a0
	sd	t0,-32(fp)
	ld	a0,-48(fp)
	ld	a0,-1(a0)
	li	t1,0
	beq	a0,t1,body_83
	j	orelse_84
body_83: 
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,8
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
	addi	t0,t0,8
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,0
	sd	t0,-1(a0)
	j	mirror_conclusion
	j	cont_85
cont_85: 
	ld	t0,-48(fp)
	ld	t0,7(t0)
	ld	t1,-40(fp)
	sd	t0,7(t1)
	la	t0,tail
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_89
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
	ld	a1,-48(fp)
	jalr	a2
	add	t0,zero,a0
	ld	t1,-32(fp)
	sd	t0,7(t1)
	la	t0,lambda_2
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,32
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_92
	j	orelse_93
body_92: 
	j	cont_94
cont_94: 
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
	la	t0,___shift___
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_95
	j	orelse_96
body_95: 
	j	cont_97
cont_97: 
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
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	jr	a2, 0
	j	mirror_conclusion
mirror_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	ret
orelse_96: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_97
orelse_93: 
	add	a0,zero,sp
	li	a1,4
	call	gc_collect
	j	cont_94
orelse_90: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_91
orelse_87: 
	add	a0,zero,sp
	li	a1,1
	call	gc_collect
	j	cont_88
orelse_84: 
	j	cont_85
orelse_81: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_82
orelse_78: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_79

	.globl	lambda_3
	.align	8
lambda_3: 
	addi	sp,sp,-32
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,24(sp)
	sd	fp,16(sp)
	addi	fp,sp,32
	j	lambda_3_start
lambda_3_start: 
	ld	t0,15(a0)
	sd	t0,-32(fp)
	la	t0,mirror
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_98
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
	ld	t0,-24(fp)
	sd	t0,7(a0)
	ld	a2,7(a0)
	ld	a1,-32(fp)
	ld	a1,7(a1)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,32
	jr	a2, 0
	j	lambda_3_conclusion
lambda_3_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,32
	ret
orelse_99: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_100

	.globl	palindrome
	.align	8
palindrome: 
	addi	sp,sp,-32
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,24(sp)
	sd	fp,16(sp)
	addi	fp,sp,32
	j	palindrome_start
palindrome_start: 
	add	a0,zero,a1
	add	t0,zero,a0
	sd	t0,-24(fp)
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
	ld	t0,-24(fp)
	sd	t0,7(a0)
	la	t0,lambda_3
	sd	t0,-24(fp)
	add	t0,zero,a0
	sd	t0,-32(fp)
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
	ld	t0,-24(fp)
	sd	t0,7(a0)
	ld	t0,-32(fp)
	sd	t0,15(a0)
	add	t0,zero,a0
	sd	t0,-32(fp)
	la	t0,___reset___
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_107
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
	ld	t0,-24(fp)
	sd	t0,7(a0)
	ld	a2,7(a0)
	ld	a1,-32(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,32
	jr	a2, 0
	j	palindrome_conclusion
palindrome_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,32
	ret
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

	.globl	___reset___
	.align	8
___reset___: 
	addi	sp,sp,-32
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,24(sp)
	sd	fp,16(sp)
	addi	fp,sp,32
	j	___reset____start
___reset____start: 
	sd	a1,-24(fp)
	add	a0,zero,fp
	add	a1,zero,sp
	la	a2,___reset___resume
	call	rt_push_reset_delimiter
	ld	a0,-24(fp)
	ld	a1,7(a0)
	jalr	a1
	j	___reset___resume
___reset____conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,32
	ret
___reset___resume: 
	sd	a0,-24(fp)
	call	rt_pop_reset_delimiter
	ld	a0,-24(fp)
	j	___reset____conclusion

	.globl	___shift___
	.align	8
___shift___: 
	addi	sp,sp,-32
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,24(sp)
	sd	fp,16(sp)
	addi	fp,sp,32
	j	___shift____start
___shift____start: 
	sd	a1,-24(fp)
	add	a0,zero,fp
	add	a1,zero,sp
	add	a2,zero,ra
	call	rt_capture_delimited_cont
	addi	t0,a0,31
	sd	s1,0(t0)
	addi	t0,t0,8
	sd	s2,0(t0)
	addi	t0,t0,8
	sd	s3,0(t0)
	addi	t0,t0,8
	sd	s4,0(t0)
	addi	t0,t0,8
	sd	s5,0(t0)
	addi	t0,t0,8
	sd	s6,0(t0)
	addi	t0,t0,8
	sd	s7,0(t0)
	addi	t0,t0,8
	sd	s8,0(t0)
	addi	t0,t0,8
	sd	s9,0(t0)
	addi	t0,t0,8
	sd	s10,0(t0)
	addi	t0,t0,8
	sd	s11,0(t0)
	add	a2,zero,a0
	ld	a1,-24(fp)
	la	a0,rt_reset_context
	ld	a0,0(a0)
	ld	sp,0(a0)
	ld	fp,8(a0)
	call	___shift_handler_trampoline___
	j	___shift____conclusion
___shift____conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,32
	ret

	.globl	lambda_4
	.align	8
lambda_4: 
	addi	sp,sp,-48
	sd	zero,24(sp)
	sd	zero,16(sp)
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,40(sp)
	sd	fp,32(sp)
	addi	fp,sp,48
	j	lambda_4_start
lambda_4_start: 
	add	t0,zero,a1
	sd	t0,-24(fp)
	ld	t0,15(a0)
	sd	t0,-40(fp)
	la	t0,___invoke_delimited_cont___
	sd	t0,-32(fp)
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
	ld	t0,-32(fp)
	sd	t0,7(a0)
	ld	a3,7(a0)
	ld	a1,-40(fp)
	ld	a1,7(a1)
	ld	a2,-24(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	jr	a3, 0
	j	lambda_4_conclusion
lambda_4_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	ret
orelse_111: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_112

	.globl	___shift_handler_trampoline___
	.align	8
___shift_handler_trampoline___: 
	addi	sp,sp,-48
	sd	zero,24(sp)
	sd	zero,16(sp)
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,40(sp)
	sd	fp,32(sp)
	addi	fp,sp,48
	j	___shift_handler_trampoline____start
___shift_handler_trampoline____start: 
	la	t0,rt_reset_context
	ld	t0,0(t0)
	ld	t0,16(t0)
	sd	t0,-8(fp)
	add	t0,zero,a1
	sd	t0,-40(fp)
	add	a0,zero,a2
	add	t0,zero,a0
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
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
	addi	t0,t0,16
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,2
	sd	t0,-1(a0)
	ld	t0,-24(fp)
	sd	t0,7(a0)
	la	t0,lambda_4
	sd	t0,-32(fp)
	add	t0,zero,a0
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,24
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_116
	j	orelse_117
body_116: 
	j	cont_118
cont_118: 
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
	ld	t0,-32(fp)
	sd	t0,7(a0)
	ld	t0,-24(fp)
	sd	t0,15(a0)
	add	a1,zero,a0
	ld	a0,-40(fp)
	ld	a2,7(a0)
	jalr	a2
	j	___shift_handler_trampoline____conclusion
	j	___shift_handler_trampoline____conclusion
___shift_handler_trampoline____conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	ret
orelse_117: 
	add	a0,zero,sp
	li	a1,3
	call	gc_collect
	j	cont_118
orelse_114: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_115

	.globl	___invoke_delimited_cont___
	.align	8
___invoke_delimited_cont___: 
	addi	sp,sp,-32
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,24(sp)
	sd	fp,16(sp)
	addi	fp,sp,32
	j	___invoke_delimited_cont____start
___invoke_delimited_cont____start: 
	sd	a2,-24(fp)
	addi	a0,a1,-1
	sd	a0,-32(fp)
	add	a0,zero,fp
	add	a1,zero,sp
	la	a2,___invoke_delimited_cont___resume
	call	rt_push_reset_delimiter
	ld	t0,-32(fp)
	addi	a0,t0,24
	ld	t1,0(a0)
	slli	t1,t1,2
	addi	a2,t0,120
	sub	a3,sp,t1
	li	a4,0
	j	___invoke_delimited_cont___loop
___invoke_delimited_cont____conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,32
	ret
___invoke_delimited_cont___loop: 
	beq	a4,t1,___invoke_delimited_cont___cont
	ld	a5,0(a2)
	sd	a5,0(a3)
	addi	a2,a2,8
	addi	a3,a3,8
	addi	a4,a4,8
	j	___invoke_delimited_cont___loop
___invoke_delimited_cont___cont: 
	addi	a0,t0,8
	ld	t2,0(a0)
	srli	t2,t2,1
	addi	a0,t0,120
	add	a0,a0,t1
	ld	a1,0(a0)
	add	a2,zero,sp
	sub	a3,a2,a1
	li	a4,1
	j	___invoke_delimited_cont___loop_2
___invoke_delimited_cont___loop_2: 
	beq	a4,t2,___invoke_delimited_cont___cont_2
	sd	a2,-16(a3)
	sub	a2,a2,a1
	addi	a0,a0,8
	ld	a1,0(a0)
	sub	a3,a3,a1
	addi	a4,a4,1
	j	___invoke_delimited_cont___loop_2
___invoke_delimited_cont___cont_2: 
	addi	a0,t0,32
	ld	s1,0(a0)
	addi	a0,a0,8
	ld	s2,0(a0)
	addi	a0,a0,8
	ld	s3,0(a0)
	addi	a0,a0,8
	ld	s4,0(a0)
	addi	a0,a0,8
	ld	s5,0(a0)
	addi	a0,a0,8
	ld	s6,0(a0)
	addi	a0,a0,8
	ld	s7,0(a0)
	addi	a0,a0,8
	ld	s8,0(a0)
	addi	a0,a0,8
	ld	s9,0(a0)
	addi	a0,a0,8
	ld	s10,0(a0)
	addi	a0,a0,8
	ld	s11,0(a0)
	la	a0,___invoke_delimited_cont___resume
	sd	a0,-8(sp)
	sd	fp,-16(sp)
	addi	a0,t0,16
	ld	t2,0(a0)
	ld	a0,-24(fp)
	sub	sp,sp,t1
	add	fp,sp,a1
	jr	t2, 0
___invoke_delimited_cont___resume: 
	sd	a0,-24(fp)
	call	rt_pop_reset_delimiter
	ld	a0,-24(fp)
	j	___invoke_delimited_cont____conclusion

	.globl	main
	.align	8
main: 
	addi	sp,sp,-144
	sd	zero,32(sp)
	sd	zero,24(sp)
	sd	zero,16(sp)
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,136(sp)
	sd	fp,128(sp)
	addi	fp,sp,144
	sd	s11,-24(fp)
	sd	s4,-32(fp)
	sd	s8,-40(fp)
	sd	s2,-48(fp)
	sd	s9,-56(fp)
	sd	s6,-64(fp)
	sd	s7,-72(fp)
	sd	s10,-80(fp)
	sd	s3,-88(fp)
	sd	s1,-96(fp)
	sd	s5,-104(fp)
	add	s11,zero,zero
	add	s4,zero,zero
	add	s8,zero,zero
	add	s2,zero,zero
	add	s9,zero,zero
	add	s6,zero,zero
	add	s7,zero,zero
	add	s10,zero,zero
	add	s3,zero,zero
	add	s1,zero,zero
	add	s5,zero,zero
	addi	a0,fp,-104
	li	a1,16
	call	gc_init
	j	main_start
main_start: 
	li	t0,2
	sd	t0,-128(fp)
	li	t0,4
	sd	t0,-144(fp)
	li	t0,6
	sd	t0,-136(fp)
	li	t0,8
	sd	t0,-120(fp)
	li	t0,10
	sd	t0,-112(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,48
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_119
	j	orelse_120
body_119: 
	j	cont_121
cont_121: 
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
	ld	t0,-128(fp)
	sd	t0,7(a0)
	ld	t0,-144(fp)
	sd	t0,15(a0)
	ld	t0,-136(fp)
	sd	t0,23(a0)
	ld	t0,-120(fp)
	sd	t0,31(a0)
	ld	t0,-112(fp)
	sd	t0,39(a0)
	add	t0,zero,a0
	sd	t0,-120(fp)
	addi	a0,a0,-1
	call	rt_print_list
	la	t0,reverse
	sd	t0,-112(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_122
	j	orelse_123
body_122: 
	j	cont_124
cont_124: 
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
	ld	a1,-120(fp)
	jalr	a2
	addi	a0,a0,-1
	call	rt_print_list
	la	t0,palindrome
	sd	t0,-112(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_125
	j	orelse_126
body_125: 
	j	cont_127
cont_127: 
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
	ld	a1,-120(fp)
	jalr	a2
	addi	a0,a0,-1
	call	rt_print_list
	j	main_conclusion
main_conclusion: 
	ld	s11,-24(fp)
	ld	s4,-32(fp)
	ld	s8,-40(fp)
	ld	s2,-48(fp)
	ld	s9,-56(fp)
	ld	s6,-64(fp)
	ld	s7,-72(fp)
	ld	s10,-80(fp)
	ld	s3,-88(fp)
	ld	s1,-96(fp)
	ld	s5,-104(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,144
	addi	a0,zero,0
	ret
orelse_126: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_127
orelse_123: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_124
orelse_120: 
	add	a0,zero,sp
	li	a1,6
	call	gc_collect
	j	cont_121