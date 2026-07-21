
	.globl	map
	.align	8
map: 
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
	j	map_start
map_start: 
	add	t0,zero,a1
	sd	t0,-32(fp)
	add	t0,zero,a2
	sd	t0,-56(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,8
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
	addi	t0,t0,8
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,0
	sd	t0,-1(a0)
	add	t0,zero,a0
	sd	t0,-24(fp)
	li	t0,0
	sd	t0,-48(fp)
	j	test_6
test_6: 
	ld	a0,-56(fp)
	ld	a0,-1(a0)
	ld	t0,-48(fp)
	blt	t0,a0,body_7
	j	cont_8
body_7: 
	ld	t0,-32(fp)
	ld	t0,7(t0)
	sd	t0,-40(fp)
	ld	a0,-56(fp)
	ld	a0,-1(a0)
	ld	t0,-48(fp)
	blt	t0,a0,body_9
	j	orelse_10
body_9: 
	ld	t0,-48(fp)
	li	t1,0
	bge	t0,t1,body_12
	j	orelse_13
body_12: 
	j	cont_14
cont_14: 
	j	cont_11
cont_11: 
	ld	t0,-48(fp)
	addi	a0,t0,2
	slli	a0,a0,2
	ld	t1,-56(fp)
	add	a0,a0,t1
	ld	a1,-1(a0)
	ld	a0,-32(fp)
	ld	t0,-40(fp)
	jalr	t0
	ld	t0,-24(fp)
	sd	t0,-72(fp)
	add	t0,zero,a0
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_15
	j	orelse_16
body_15: 
	j	cont_17
cont_17: 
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
	ld	t0,-72(fp)
	ld	t0,-1(t0)
	sd	t0,-64(fp)
	ld	t0,-24(fp)
	ld	t0,-1(t0)
	sd	t0,-80(fp)
	ld	t0,-64(fp)
	ld	t1,-80(fp)
	add	t0,t0,t1
	sd	t0,-40(fp)
	ld	t0,-40(fp)
	addi	a1,t0,2
	srli	a1,a1,1
	slli	a2,a1,3
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	add	a2,a0,a2
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a2,a0,body_18
	j	orelse_19
body_18: 
	j	cont_20
cont_20: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a1,t0,1
	ld	t0,-40(fp)
	addi	a0,t0,2
	slli	a0,a0,2
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	add	t0,t0,a0
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	ld	t0,-40(fp)
	sd	t0,-1(a1)
	add	a0,zero,a1
	li	a2,0
	li	a1,0
	j	test_21
test_21: 
	ld	t1,-64(fp)
	blt	a2,t1,body_22
	j	cont_23
body_22: 
	addi	a3,a1,2
	slli	a3,a3,2
	add	a3,a3,a0
	addi	a4,a2,2
	slli	a4,a4,2
	ld	t1,-72(fp)
	add	a4,a4,t1
	ld	t0,-1(a4)
	sd	t0,-1(a3)
	addi	a2,a2,2
	addi	a1,a1,2
	j	test_21
cont_23: 
	li	a2,0
	j	test_24
test_24: 
	ld	t1,-80(fp)
	blt	a2,t1,body_25
	j	cont_26
body_25: 
	addi	a3,a1,2
	slli	a3,a3,2
	add	a3,a3,a0
	addi	a4,a2,2
	slli	a4,a4,2
	ld	t1,-24(fp)
	add	a4,a4,t1
	ld	t0,-1(a4)
	sd	t0,-1(a3)
	addi	a2,a2,2
	addi	a1,a1,2
	j	test_24
cont_26: 
	add	t0,zero,a0
	sd	t0,-24(fp)
	ld	t0,-48(fp)
	addi	t0,t0,2
	sd	t0,-48(fp)
	j	test_6
orelse_19: 
	add	a0,zero,sp
	call	gc_collect
	j	cont_20
orelse_16: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_17
orelse_13: 
	call	rt_sys_exit
	j	cont_14
orelse_10: 
	call	rt_sys_exit
	j	cont_11
cont_8: 
	ld	a0,-24(fp)
	j	map_conclusion
	j	map_conclusion
map_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,80
	ret
orelse_4: 
	add	a0,zero,sp
	li	a1,1
	call	gc_collect
	j	cont_5

	.globl	flatten
	.align	8
flatten: 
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
	j	flatten_start
flatten_start: 
	add	t0,zero,a1
	sd	t0,-72(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,8
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_27
	j	orelse_28
body_27: 
	j	cont_29
cont_29: 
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
	li	t0,0
	sd	t0,-40(fp)
	j	test_30
test_30: 
	ld	a0,-72(fp)
	ld	a0,-1(a0)
	ld	t0,-40(fp)
	blt	t0,a0,body_31
	j	cont_32
body_31: 
	add	t0,zero,a1
	sd	t0,-48(fp)
	ld	a0,-72(fp)
	ld	a0,-1(a0)
	ld	t0,-40(fp)
	blt	t0,a0,body_33
	j	orelse_34
body_33: 
	ld	t0,-40(fp)
	li	t1,0
	bge	t0,t1,body_36
	j	orelse_37
body_36: 
	j	cont_38
cont_38: 
	j	cont_35
cont_35: 
	ld	t0,-40(fp)
	addi	a0,t0,2
	slli	a0,a0,2
	ld	t1,-72(fp)
	add	a0,a0,t1
	ld	a0,-1(a0)
	add	t0,zero,a0
	sd	t0,-56(fp)
	ld	t0,-48(fp)
	ld	t0,-1(t0)
	sd	t0,-24(fp)
	ld	t0,-56(fp)
	ld	t0,-1(t0)
	sd	t0,-64(fp)
	ld	t0,-24(fp)
	ld	t1,-64(fp)
	add	t0,t0,t1
	sd	t0,-32(fp)
	ld	t0,-32(fp)
	addi	a1,t0,2
	srli	a1,a1,1
	slli	a0,a1,3
	la	a2,gc_free_ptr
	ld	a2,0(a2)
	add	a2,a2,a0
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a2,a0,body_39
	j	orelse_40
body_39: 
	j	cont_41
cont_41: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a1,t0,1
	ld	t0,-32(fp)
	addi	a0,t0,2
	slli	a0,a0,2
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	add	t0,t0,a0
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	ld	t0,-32(fp)
	sd	t0,-1(a1)
	add	a4,zero,a1
	li	a1,0
	li	a3,0
	j	test_42
test_42: 
	ld	t1,-24(fp)
	blt	a1,t1,body_43
	j	cont_44
body_43: 
	addi	a0,a3,2
	slli	a0,a0,2
	add	a0,a0,a4
	addi	a2,a1,2
	slli	a2,a2,2
	ld	t1,-48(fp)
	add	a2,a2,t1
	ld	t0,-1(a2)
	sd	t0,-1(a0)
	addi	a1,a1,2
	addi	a3,a3,2
	j	test_42
cont_44: 
	li	a1,0
	j	test_45
test_45: 
	ld	t1,-64(fp)
	blt	a1,t1,body_46
	j	cont_47
body_46: 
	addi	a2,a3,2
	slli	a2,a2,2
	add	a2,a2,a4
	addi	a0,a1,2
	slli	a0,a0,2
	ld	t1,-56(fp)
	add	a0,a0,t1
	ld	t0,-1(a0)
	sd	t0,-1(a2)
	addi	a1,a1,2
	addi	a3,a3,2
	j	test_45
cont_47: 
	add	a1,zero,a4
	ld	t0,-40(fp)
	addi	t0,t0,2
	sd	t0,-40(fp)
	j	test_30
orelse_40: 
	add	a0,zero,sp
	call	gc_collect
	j	cont_41
orelse_37: 
	call	rt_sys_exit
	j	cont_38
orelse_34: 
	call	rt_sys_exit
	j	cont_35
cont_32: 
	add	a0,zero,a1
	j	flatten_conclusion
	j	flatten_conclusion
flatten_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,80
	ret
orelse_28: 
	add	a0,zero,sp
	li	a1,1
	call	gc_collect
	j	cont_29

	.globl	eta
	.align	8
eta: 
	addi	sp,sp,-32
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,24(sp)
	sd	fp,16(sp)
	addi	fp,sp,32
	j	eta_start
eta_start: 
	add	a0,zero,a1
	add	t0,zero,a0
	sd	t0,-24(fp)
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
	ld	t0,-24(fp)
	sd	t0,7(a0)
	j	eta_conclusion
	j	eta_conclusion
eta_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,32
	ret
orelse_49: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_50

	.globl	extend
	.align	8
extend: 
	addi	sp,sp,-48
	sd	zero,24(sp)
	sd	zero,16(sp)
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,40(sp)
	sd	fp,32(sp)
	addi	fp,sp,48
	j	extend_start
extend_start: 
	add	t0,zero,a1
	sd	t0,-40(fp)
	add	t0,zero,a2
	sd	t0,-32(fp)
	la	t0,map
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_51
	j	orelse_52
body_51: 
	j	cont_53
cont_53: 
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
	ld	a1,-40(fp)
	ld	a2,-32(fp)
	jalr	a3
	add	t0,zero,a0
	sd	t0,-24(fp)
	la	t0,flatten
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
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
	j	extend_conclusion
	j	extend_conclusion
extend_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	ret
orelse_55: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_56
orelse_52: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_53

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
	sd	t0,-40(fp)
	ld	t0,15(a0)
	sd	t0,-32(fp)
	la	t0,extend
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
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
	j	lambda_0_conclusion
lambda_0_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	ret
orelse_58: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_59

	.globl	reflect
	.align	8
reflect: 
	addi	sp,sp,-32
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,24(sp)
	sd	fp,16(sp)
	addi	fp,sp,32
	j	reflect_start
reflect_start: 
	add	a0,zero,a1
	add	t0,zero,a0
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_60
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
	ld	t0,-24(fp)
	sd	t0,7(a0)
	la	t0,lambda_0
	sd	t0,-24(fp)
	add	t0,zero,a0
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,24
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_63
	j	orelse_64
body_63: 
	j	cont_65
cont_65: 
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
	la	t0,___shift___
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_66
	j	orelse_67
body_66: 
	j	cont_68
cont_68: 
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
	j	reflect_conclusion
reflect_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,32
	ret
orelse_67: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_68
orelse_64: 
	add	a0,zero,sp
	li	a1,3
	call	gc_collect
	j	cont_65
orelse_61: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_62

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
	ld	t0,15(a0)
	sd	t0,-24(fp)
	la	t0,eta
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_69
	j	orelse_70
body_69: 
	j	cont_71
cont_71: 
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
	ld	t0,-40(fp)
	ld	t0,7(t0)
	sd	t0,-32(fp)
	ld	a0,-24(fp)
	ld	a0,7(a0)
	ld	a1,7(a0)
	jalr	a1
	add	a1,zero,a0
	ld	a0,-40(fp)
	ld	t0,-32(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	jr	t0, 0
	j	lambda_1_conclusion
lambda_1_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	ret
orelse_70: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_71

	.globl	reify
	.align	8
reify: 
	addi	sp,sp,-32
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,24(sp)
	sd	fp,16(sp)
	addi	fp,sp,32
	j	reify_start
reify_start: 
	add	a0,zero,a1
	add	t0,zero,a0
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_72
	j	orelse_73
body_72: 
	j	cont_74
cont_74: 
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
	addi	a1,a0,24
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_75
	j	orelse_76
body_75: 
	j	cont_77
cont_77: 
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
	blt	a0,a1,body_78
	j	orelse_79
body_78: 
	j	cont_80
cont_80: 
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
	j	reify_conclusion
reify_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,32
	ret
orelse_79: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_80
orelse_76: 
	add	a0,zero,sp
	li	a1,3
	call	gc_collect
	j	cont_77
orelse_73: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_74

	.globl	test_handler
	.align	8
test_handler: 
	addi	sp,sp,-112
	sd	zero,88(sp)
	sd	zero,80(sp)
	sd	zero,72(sp)
	sd	zero,64(sp)
	sd	zero,56(sp)
	sd	zero,48(sp)
	sd	zero,40(sp)
	sd	zero,32(sp)
	sd	zero,24(sp)
	sd	zero,16(sp)
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,104(sp)
	sd	fp,96(sp)
	addi	fp,sp,112
	j	test_handler_start
test_handler_start: 
	la	t0,reflect
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_81
	j	orelse_82
body_81: 
	j	cont_83
cont_83: 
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
	ld	t0,-32(fp)
	ld	t0,7(t0)
	sd	t0,-64(fp)
	li	t0,2
	sd	t0,-56(fp)
	li	t0,4
	sd	t0,-48(fp)
	li	t0,6
	sd	t0,-96(fp)
	li	t0,8
	sd	t0,-40(fp)
	li	t0,10
	sd	t0,-24(fp)
	li	t0,12
	sd	t0,-88(fp)
	li	t0,14
	sd	t0,-80(fp)
	li	t0,16
	sd	t0,-72(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,72
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_84
	j	orelse_85
body_84: 
	j	cont_86
cont_86: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	t0,t0,72
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,16
	sd	t0,-1(a0)
	add	a1,zero,a0
	ld	t0,-56(fp)
	sd	t0,7(a1)
	ld	t0,-48(fp)
	sd	t0,15(a1)
	ld	t0,-96(fp)
	sd	t0,23(a1)
	ld	t0,-40(fp)
	sd	t0,31(a1)
	ld	t0,-24(fp)
	sd	t0,39(a1)
	ld	t0,-88(fp)
	sd	t0,47(a1)
	ld	t0,-80(fp)
	sd	t0,55(a1)
	ld	t0,-72(fp)
	sd	t0,63(a1)
	ld	a0,-32(fp)
	ld	t0,-64(fp)
	jalr	t0
	add	t0,zero,a0
	sd	t0,-80(fp)
	la	t0,reflect
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_87
	j	orelse_88
body_87: 
	j	cont_89
cont_89: 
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
	sd	t0,-88(fp)
	ld	t0,-88(fp)
	ld	t0,7(t0)
	sd	t0,-56(fp)
	li	t0,2
	sd	t0,-24(fp)
	li	t0,4
	sd	t0,-48(fp)
	li	t0,6
	sd	t0,-104(fp)
	li	t0,8
	sd	t0,-96(fp)
	li	t0,10
	sd	t0,-64(fp)
	li	t0,12
	sd	t0,-40(fp)
	li	t0,14
	sd	t0,-72(fp)
	li	t0,16
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,72
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_90
	j	orelse_91
body_90: 
	j	cont_92
cont_92: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	t0,t0,72
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,16
	sd	t0,-1(a0)
	add	a1,zero,a0
	ld	t0,-24(fp)
	sd	t0,7(a1)
	ld	t0,-48(fp)
	sd	t0,15(a1)
	ld	t0,-104(fp)
	sd	t0,23(a1)
	ld	t0,-96(fp)
	sd	t0,31(a1)
	ld	t0,-64(fp)
	sd	t0,39(a1)
	ld	t0,-40(fp)
	sd	t0,47(a1)
	ld	t0,-72(fp)
	sd	t0,55(a1)
	ld	t0,-32(fp)
	sd	t0,63(a1)
	ld	a0,-88(fp)
	ld	t0,-56(fp)
	jalr	t0
	add	t0,zero,a0
	sd	t0,-104(fp)
	la	t0,reflect
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_93
	j	orelse_94
body_93: 
	j	cont_95
cont_95: 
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
	sd	t0,-96(fp)
	li	t0,2
	sd	t0,-32(fp)
	li	t0,4
	sd	t0,-88(fp)
	li	t0,6
	sd	t0,-64(fp)
	li	t0,8
	sd	t0,-72(fp)
	li	t0,10
	sd	t0,-56(fp)
	li	t0,12
	sd	t0,-40(fp)
	li	t0,14
	sd	t0,-48(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,64
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_96
	j	orelse_97
body_96: 
	j	cont_98
cont_98: 
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	t0,t0,64
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,14
	sd	t0,-1(a0)
	add	a1,zero,a0
	ld	t0,-32(fp)
	sd	t0,7(a1)
	ld	t0,-88(fp)
	sd	t0,15(a1)
	ld	t0,-64(fp)
	sd	t0,23(a1)
	ld	t0,-72(fp)
	sd	t0,31(a1)
	ld	t0,-56(fp)
	sd	t0,39(a1)
	ld	t0,-40(fp)
	sd	t0,47(a1)
	ld	t0,-48(fp)
	sd	t0,55(a1)
	ld	a0,-24(fp)
	ld	t0,-96(fp)
	jalr	t0
	ld	t0,-80(fp)
	ld	t1,-104(fp)
	add	a1,t0,t1
	add	t0,a1,a0
	sd	t0,-24(fp)
	ld	t0,-80(fp)
	sd	t0,-32(fp)
	ld	t0,-104(fp)
	sd	t0,-48(fp)
	add	t0,zero,a0
	sd	t0,-40(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,32
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_99
	j	orelse_100
body_99: 
	j	cont_101
cont_101: 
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
	ld	t0,-48(fp)
	sd	t0,15(a0)
	ld	t0,-40(fp)
	sd	t0,23(a0)
	addi	a0,a0,-1
	call	rt_print_list
	ld	a0,-24(fp)
	j	test_handler_conclusion
	j	test_handler_conclusion
test_handler_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,112
	ret
orelse_100: 
	add	a0,zero,sp
	li	a1,4
	call	gc_collect
	j	cont_101
orelse_97: 
	add	a0,zero,sp
	li	a1,8
	call	gc_collect
	j	cont_98
orelse_94: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_95
orelse_91: 
	add	a0,zero,sp
	li	a1,9
	call	gc_collect
	j	cont_92
orelse_88: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_89
orelse_85: 
	add	a0,zero,sp
	li	a1,9
	call	gc_collect
	j	cont_86
orelse_82: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_83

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
	sd	t0,-32(fp)
	ld	t0,15(a0)
	sd	t0,-24(fp)
	la	t0,___invoke_delimited_cont___
	sd	t0,-40(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_102
	j	orelse_103
body_102: 
	j	cont_104
cont_104: 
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
	ld	a3,7(a0)
	ld	a1,-24(fp)
	ld	a1,7(a1)
	ld	a2,-32(fp)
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
orelse_103: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_104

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
	sd	t0,-32(fp)
	add	a0,zero,a2
	add	t0,zero,a0
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_105
	j	orelse_106
body_105: 
	j	cont_107
cont_107: 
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
	la	t0,lambda_2
	sd	t0,-24(fp)
	add	t0,zero,a0
	sd	t0,-40(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,24
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_108
	j	orelse_109
body_108: 
	j	cont_110
cont_110: 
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
	ld	t0,-40(fp)
	sd	t0,15(a0)
	add	a1,zero,a0
	ld	a0,-32(fp)
	ld	a2,7(a0)
	jalr	a2
	j	___shift_handler_trampoline____conclusion
	j	___shift_handler_trampoline____conclusion
___shift_handler_trampoline____conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	ret
orelse_109: 
	add	a0,zero,sp
	li	a1,3
	call	gc_collect
	j	cont_110
orelse_106: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_107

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
	addi	sp,sp,-128
	sd	zero,16(sp)
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,120(sp)
	sd	fp,112(sp)
	addi	fp,sp,128
	sd	s4,-24(fp)
	sd	s11,-32(fp)
	sd	s8,-40(fp)
	sd	s6,-48(fp)
	sd	s7,-56(fp)
	sd	s2,-64(fp)
	sd	s9,-72(fp)
	sd	s5,-80(fp)
	sd	s1,-88(fp)
	sd	s10,-96(fp)
	sd	s3,-104(fp)
	add	s4,zero,zero
	add	s11,zero,zero
	add	s8,zero,zero
	add	s6,zero,zero
	add	s7,zero,zero
	add	s2,zero,zero
	add	s9,zero,zero
	add	s5,zero,zero
	add	s1,zero,zero
	add	s10,zero,zero
	add	s3,zero,zero
	addi	a0,fp,-104
	li	a1,16
	call	gc_init
	j	main_start
main_start: 
	la	t0,reify
	sd	t0,-112(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_111
	j	orelse_112
body_111: 
	j	cont_113
cont_113: 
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
	la	t0,test_handler
	sd	t0,-120(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_114
	j	orelse_115
body_114: 
	j	cont_116
cont_116: 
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
	ld	t0,-120(fp)
	sd	t0,7(a1)
	ld	a0,-112(fp)
	ld	t0,-128(fp)
	jalr	t0
	addi	a0,a0,-1
	call	rt_print_list
	j	main_conclusion
main_conclusion: 
	ld	s4,-24(fp)
	ld	s11,-32(fp)
	ld	s8,-40(fp)
	ld	s6,-48(fp)
	ld	s7,-56(fp)
	ld	s2,-64(fp)
	ld	s9,-72(fp)
	ld	s5,-80(fp)
	ld	s1,-88(fp)
	ld	s10,-96(fp)
	ld	s3,-104(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,128
	addi	a0,zero,0
	ret
orelse_115: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_116
orelse_112: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_113