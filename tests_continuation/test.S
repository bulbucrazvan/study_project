
	.globl	test
	.align	8
test: 
	addi	sp,sp,-48
	sd	zero,24(sp)
	sd	zero,16(sp)
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,40(sp)
	sd	fp,32(sp)
	addi	fp,sp,48
	j	test_start
test_start: 
	la	t0,___shift___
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
	sd	t0,-24(fp)
	ld	t0,-24(fp)
	ld	t0,7(t0)
	sd	t0,-32(fp)
	la	t0,test2
	sd	t0,-40(fp)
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
	add	a1,zero,a0
	ld	t0,-40(fp)
	sd	t0,7(a1)
	ld	a0,-24(fp)
	ld	t0,-32(fp)
	jalr	t0
	addi	a0,a0,20
	j	test_conclusion
	j	test_conclusion
test_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	ret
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

	.globl	test2
	.align	8
test2: 
	addi	sp,sp,-32
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,24(sp)
	sd	fp,16(sp)
	addi	fp,sp,32
	j	test2_start
test2_start: 
	add	t0,zero,a1
	sd	t0,-32(fp)
	la	t0,test3
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_10
	j	orelse_11
body_10: 
	j	cont_12
cont_12: 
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
	add	t0,zero,a0
	sd	t0,-24(fp)
	ld	a0,-32(fp)
	ld	a2,7(a0)
	li	a1,10
	jalr	a2
	ld	t0,-24(fp)
	add	a0,t0,a0
	addi	a0,a0,20
	j	test2_conclusion
	j	test2_conclusion
test2_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,32
	ret
orelse_11: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_12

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
	la	t0,test4
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_13
	j	orelse_14
body_13: 
	j	cont_15
cont_15: 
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
	ld	a1,-32(fp)
	ld	a1,7(a1)
	ld	a2,-40(fp)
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
orelse_14: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_15

	.globl	test3
	.align	8
test3: 
	addi	sp,sp,-48
	sd	zero,24(sp)
	sd	zero,16(sp)
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,40(sp)
	sd	fp,32(sp)
	addi	fp,sp,48
	j	test3_start
test3_start: 
	add	a0,zero,a1
	add	t0,zero,a0
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_16
	j	orelse_17
body_16: 
	j	cont_18
cont_18: 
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
	li	t0,40
	sd	t0,-32(fp)
	la	t0,lambda_0
	sd	t0,-24(fp)
	add	t0,zero,a0
	sd	t0,-40(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,24
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_19
	j	orelse_20
body_19: 
	j	cont_21
cont_21: 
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
	add	t0,zero,a0
	sd	t0,-40(fp)
	la	t0,___shift___
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_22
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
	ld	t0,-24(fp)
	sd	t0,7(a0)
	ld	a2,7(a0)
	ld	a1,-40(fp)
	jalr	a2
	ld	t0,-32(fp)
	add	a0,t0,a0
	addi	a0,a0,2
	j	test3_conclusion
	j	test3_conclusion
test3_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	ret
orelse_23: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_24
orelse_20: 
	add	a0,zero,sp
	li	a1,3
	call	gc_collect
	j	cont_21
orelse_17: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_18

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
	la	t0,test5
	sd	t0,-32(fp)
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
orelse_26: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_27

	.globl	test4
	.align	8
test4: 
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
	j	test4_start
test4_start: 
	add	t0,zero,a1
	sd	t0,-32(fp)
	add	t0,zero,a2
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
	ld	t0,-24(fp)
	sd	t0,7(a0)
	add	t0,zero,a0
	sd	t0,-24(fp)
	ld	a0,-32(fp)
	ld	a2,7(a0)
	li	a1,10
	jalr	a2
	add	t0,zero,a0
	sd	t0,-32(fp)
	ld	a0,-24(fp)
	ld	a0,7(a0)
	ld	a2,7(a0)
	li	a1,20
	jalr	a2
	ld	t0,-32(fp)
	add	t0,t0,a0
	sd	t0,-56(fp)
	la	t0,___reset___
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_31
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
	sd	t0,-48(fp)
	ld	t0,-48(fp)
	ld	t0,7(t0)
	sd	t0,-40(fp)
	la	t0,lambda_1
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,24
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_34
	j	orelse_35
body_34: 
	j	cont_36
cont_36: 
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
	add	a1,zero,a0
	ld	t0,-32(fp)
	sd	t0,7(a1)
	ld	t0,-24(fp)
	sd	t0,15(a1)
	ld	a0,-48(fp)
	ld	t0,-40(fp)
	jalr	t0
	ld	t0,-56(fp)
	add	a0,t0,a0
	j	test4_conclusion
	j	test4_conclusion
test4_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,64
	ret
orelse_35: 
	add	a0,zero,sp
	li	a1,3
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

	.globl	lambda_2
	.align	8
lambda_2: 
	addi	sp,sp,-16
	sd	ra,8(sp)
	sd	fp,0(sp)
	addi	fp,sp,16
	j	lambda_2_start
lambda_2_start: 
	add	a0,zero,a1
	ld	a2,7(a0)
	li	a1,20
	jalr	a2
	li	t0,10
	add	a0,t0,a0
	j	lambda_2_conclusion
	j	lambda_2_conclusion
lambda_2_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,16
	ret

	.globl	test5
	.align	8
test5: 
	addi	sp,sp,-48
	sd	zero,24(sp)
	sd	zero,16(sp)
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,40(sp)
	sd	fp,32(sp)
	addi	fp,sp,48
	j	test5_start
test5_start: 
	add	t0,zero,a1
	sd	t0,-40(fp)
	la	t0,lambda_2
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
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
	addi	t0,t0,16
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,2
	sd	t0,-1(a0)
	ld	t0,-24(fp)
	sd	t0,7(a0)
	add	t0,zero,a0
	sd	t0,-32(fp)
	la	t0,___shift___
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_40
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
	ld	t0,-24(fp)
	sd	t0,7(a0)
	ld	a2,7(a0)
	ld	a1,-32(fp)
	jalr	a2
	add	t0,zero,a0
	sd	t0,-24(fp)
	ld	a0,-40(fp)
	ld	a2,7(a0)
	li	a1,20
	jalr	a2
	ld	t0,-24(fp)
	add	a0,t0,a0
	j	test5_conclusion
	j	test5_conclusion
test5_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	ret
orelse_41: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_42
orelse_38: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_39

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
	la	t0,___invoke_delimited_cont___
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_43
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
	ld	a3,7(a0)
	ld	a1,-40(fp)
	ld	a1,7(a1)
	ld	a2,-24(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	jr	a3, 0
	j	lambda_3_conclusion
lambda_3_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	ret
orelse_44: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_45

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
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_46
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
	la	t0,lambda_3
	sd	t0,-40(fp)
	add	t0,zero,a0
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,24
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
	addi	t0,t0,24
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,4
	sd	t0,-1(a0)
	ld	t0,-40(fp)
	sd	t0,7(a0)
	ld	t0,-24(fp)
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
orelse_50: 
	add	a0,zero,sp
	li	a1,3
	call	gc_collect
	j	cont_51
orelse_47: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_48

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
	sd	s5,-24(fp)
	sd	s2,-32(fp)
	sd	s1,-40(fp)
	sd	s6,-48(fp)
	sd	s4,-56(fp)
	sd	s9,-64(fp)
	sd	s10,-72(fp)
	sd	s7,-80(fp)
	sd	s3,-88(fp)
	sd	s11,-96(fp)
	sd	s8,-104(fp)
	add	s5,zero,zero
	add	s2,zero,zero
	add	s1,zero,zero
	add	s6,zero,zero
	add	s4,zero,zero
	add	s9,zero,zero
	add	s10,zero,zero
	add	s7,zero,zero
	add	s3,zero,zero
	add	s11,zero,zero
	add	s8,zero,zero
	addi	a0,fp,-104
	li	a1,16
	call	gc_init
	j	main_start
main_start: 
	la	t0,___reset___
	sd	t0,-112(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_52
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
	ld	t0,-112(fp)
	sd	t0,7(a0)
	add	t0,zero,a0
	sd	t0,-120(fp)
	ld	t0,-120(fp)
	ld	t0,7(t0)
	sd	t0,-128(fp)
	la	t0,test
	sd	t0,-112(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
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
	addi	t0,t0,16
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,2
	sd	t0,-1(a0)
	add	a1,zero,a0
	ld	t0,-112(fp)
	sd	t0,7(a1)
	ld	a0,-120(fp)
	ld	t0,-128(fp)
	jalr	t0
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	j	main_conclusion
main_conclusion: 
	ld	s5,-24(fp)
	ld	s2,-32(fp)
	ld	s1,-40(fp)
	ld	s6,-48(fp)
	ld	s4,-56(fp)
	ld	s9,-64(fp)
	ld	s10,-72(fp)
	ld	s7,-80(fp)
	ld	s3,-88(fp)
	ld	s11,-96(fp)
	ld	s8,-104(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,128
	addi	a0,zero,0
	ret
orelse_56: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_57
orelse_53: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_54