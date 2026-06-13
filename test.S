
	.globl	tst
	.align	8
tst: 
	addi	sp,sp,-48
	sd	zero,16(sp)
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,40(sp)
	sd	fp,32(sp)
	addi	fp,sp,48
	sd	s1,-24(fp)
	j	tst_start
tst_start: 
	li	a0,200
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	la	t0,___shift___
	sd	t0,-32(fp)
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
	ld	t0,-32(fp)
	sd	t0,7(a0)
	add	t0,zero,a0
	sd	t0,-40(fp)
	ld	t0,-40(fp)
	ld	t0,7(t0)
	sd	t0,-48(fp)
	la	t0,tst3
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_6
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
	add	a1,zero,a0
	ld	t0,-32(fp)
	sd	t0,7(a1)
	ld	a0,-40(fp)
	ld	t0,-48(fp)
	jalr	t0
	add	s1,zero,a0
	li	a0,400
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	add	a0,zero,s1
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	addi	a0,s1,20
	j	tst_conclusion
	j	tst_conclusion
tst_conclusion: 
	ld	s1,-24(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	ret
orelse_7: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_8
orelse_4: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_5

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
	sd	t0,-24(fp)
	la	t0,tst4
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
	ld	a3,7(a0)
	ld	a1,-24(fp)
	ld	a1,7(a1)
	ld	a2,-32(fp)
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
orelse_10: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_11

	.globl	tst2
	.align	8
tst2: 
	addi	sp,sp,-48
	sd	zero,16(sp)
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,40(sp)
	sd	fp,32(sp)
	addi	fp,sp,48
	sd	s1,-24(fp)
	j	tst2_start
tst2_start: 
	add	s1,zero,a1
	add	t0,zero,s1
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_12
	j	orelse_13
body_12: 
	j	cont_14
cont_14: 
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
	add	s1,zero,a0
	li	t0,40
	sd	t0,-40(fp)
	li	a0,600
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	ld	a0,-40(fp)
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	la	t0,lambda_0
	sd	t0,-48(fp)
	add	t0,zero,s1
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,24
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_15
	j	orelse_16
body_15: 
	j	cont_17
cont_17: 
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
	ld	t0,-48(fp)
	sd	t0,7(a0)
	ld	t0,-32(fp)
	sd	t0,15(a0)
	add	t0,zero,a0
	sd	t0,-48(fp)
	la	t0,___shift___
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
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
	addi	t0,t0,16
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,2
	sd	t0,-1(a0)
	ld	t0,-32(fp)
	sd	t0,7(a0)
	ld	a2,7(a0)
	ld	a1,-48(fp)
	jalr	a2
	ld	t0,-40(fp)
	add	t0,t0,a0
	sd	t0,-40(fp)
	li	a0,800
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	ld	a0,-40(fp)
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	ld	t0,-40(fp)
	addi	a0,t0,2
	j	tst2_conclusion
	j	tst2_conclusion
tst2_conclusion: 
	ld	s1,-24(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	ret
orelse_19: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_20
orelse_16: 
	add	a0,zero,sp
	li	a1,3
	call	gc_collect
	j	cont_17
orelse_13: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_14

	.globl	tst3
	.align	8
tst3: 
	addi	sp,sp,-48
	sd	zero,16(sp)
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,40(sp)
	sd	fp,32(sp)
	addi	fp,sp,48
	sd	s1,-24(fp)
	j	tst3_start
tst3_start: 
	add	t0,zero,a1
	sd	t0,-48(fp)
	la	t0,tst2
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_21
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
	ld	t0,-32(fp)
	sd	t0,7(a0)
	ld	a2,7(a0)
	ld	a1,-48(fp)
	jalr	a2
	add	t0,zero,a0
	sd	t0,-40(fp)
	li	a0,1000
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	ld	a0,-40(fp)
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	la	t0,___invoke_delimited_cont___
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_24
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
	ld	t0,-32(fp)
	sd	t0,7(a0)
	ld	a3,7(a0)
	ld	a1,-48(fp)
	li	a2,10
	jalr	a3
	add	s1,zero,a0
	li	a0,1200
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	add	a0,zero,s1
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	ld	t0,-40(fp)
	add	a0,t0,s1
	addi	a0,a0,20
	j	tst3_conclusion
	j	tst3_conclusion
tst3_conclusion: 
	ld	s1,-24(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	ret
orelse_25: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_26
orelse_22: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_23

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
	la	t0,tst5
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
	j	lambda_1_conclusion
lambda_1_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,32
	ret
orelse_28: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_29

	.globl	tst4
	.align	8
tst4: 
	addi	sp,sp,-64
	sd	zero,32(sp)
	sd	zero,24(sp)
	sd	zero,16(sp)
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,56(sp)
	sd	fp,48(sp)
	addi	fp,sp,64
	sd	s1,-24(fp)
	j	tst4_start
tst4_start: 
	add	t0,zero,a1
	sd	t0,-40(fp)
	add	t0,zero,a2
	sd	t0,-48(fp)
	ld	t0,-48(fp)
	sd	t0,-32(fp)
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
	ld	t0,-32(fp)
	sd	t0,7(a0)
	add	t0,zero,a0
	sd	t0,-48(fp)
	la	t0,___invoke_delimited_cont___
	sd	t0,-32(fp)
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
	ld	t0,-32(fp)
	sd	t0,7(a0)
	ld	a3,7(a0)
	ld	a1,-40(fp)
	li	a2,10
	jalr	a3
	add	t0,zero,a0
	sd	t0,-40(fp)
	li	a0,1400
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	ld	a0,-40(fp)
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	la	t0,___invoke_delimited_cont___
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_36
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
	ld	t0,-32(fp)
	sd	t0,7(a0)
	ld	a3,7(a0)
	ld	a1,-48(fp)
	ld	a1,7(a1)
	li	a2,20
	jalr	a3
	add	t0,zero,a0
	sd	t0,-56(fp)
	la	t0,lambda_1
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,24
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_39
	j	orelse_40
body_39: 
	j	cont_41
cont_41: 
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
	ld	t0,-48(fp)
	sd	t0,15(a0)
	add	t0,zero,a0
	sd	t0,-48(fp)
	la	t0,___reset___
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_42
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
	ld	t0,-32(fp)
	sd	t0,7(a0)
	ld	a2,7(a0)
	ld	a1,-48(fp)
	jalr	a2
	add	s1,zero,a0
	li	a0,1600
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	ld	a0,-56(fp)
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	add	a0,zero,s1
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	ld	t0,-40(fp)
	ld	t1,-56(fp)
	add	a0,t0,t1
	add	a0,a0,s1
	j	tst4_conclusion
	j	tst4_conclusion
tst4_conclusion: 
	ld	s1,-24(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,64
	ret
orelse_43: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_44
orelse_40: 
	add	a0,zero,sp
	li	a1,3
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
	add	t0,zero,a1
	sd	t0,-24(fp)
	la	t0,___invoke_delimited_cont___
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_45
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
	ld	t0,-32(fp)
	sd	t0,7(a0)
	ld	a3,7(a0)
	ld	a1,-24(fp)
	li	a2,20
	jalr	a3
	li	t0,10
	add	a0,t0,a0
	j	lambda_2_conclusion
	j	lambda_2_conclusion
lambda_2_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,32
	ret
orelse_46: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_47

	.globl	tst5
	.align	8
tst5: 
	addi	sp,sp,-48
	sd	zero,24(sp)
	sd	zero,16(sp)
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,40(sp)
	sd	fp,32(sp)
	addi	fp,sp,48
	j	tst5_start
tst5_start: 
	add	t0,zero,a1
	sd	t0,-32(fp)
	la	t0,lambda_2
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_48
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
	add	t0,zero,a0
	sd	t0,-48(fp)
	li	t0,10
	sd	t0,-40(fp)
	li	a0,2000
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	la	t0,___shift___
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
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
	ld	t1,-40(fp)
	add	t0,a0,t1
	sd	t0,-40(fp)
	li	a0,2002
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	la	t0,___invoke_delimited_cont___
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_54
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
	ld	t0,-24(fp)
	sd	t0,7(a0)
	ld	a3,7(a0)
	ld	a1,-32(fp)
	li	a2,20
	jalr	a3
	ld	t0,-40(fp)
	add	t0,t0,a0
	sd	t0,-40(fp)
	ld	t0,-40(fp)
	addi	a0,t0,20
	j	tst5_conclusion
	j	tst5_conclusion
tst5_conclusion: 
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
orelse_49: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_50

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
	add	a1,zero,ra
	call	rt_capture_delimited_cont
	addi	t0,a0,32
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

	.globl	___shift_handler_trampoline___
	.align	8
___shift_handler_trampoline___: 
	addi	sp,sp,-32
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,24(sp)
	sd	fp,16(sp)
	addi	fp,sp,32
	j	___shift_handler_trampoline____start
___shift_handler_trampoline____start: 
	la	t0,rt_reset_context
	ld	t0,0(t0)
	ld	t0,16(t0)
	sd	t0,-8(fp)
	add	a0,zero,a1
	add	a1,zero,a2
	ld	a2,7(a0)
	jalr	a2
	j	___shift_handler_trampoline____conclusion
___shift_handler_trampoline____conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,32
	ret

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
	sd	s11,-24(fp)
	sd	s1,-32(fp)
	sd	s6,-40(fp)
	sd	s9,-48(fp)
	sd	s4,-56(fp)
	sd	s8,-64(fp)
	sd	s3,-72(fp)
	sd	s7,-80(fp)
	sd	s5,-88(fp)
	sd	s2,-96(fp)
	sd	s10,-104(fp)
	add	s11,zero,zero
	add	s1,zero,zero
	add	s6,zero,zero
	add	s9,zero,zero
	add	s4,zero,zero
	add	s8,zero,zero
	add	s3,zero,zero
	add	s7,zero,zero
	add	s5,zero,zero
	add	s2,zero,zero
	add	s10,zero,zero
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
	ld	t0,-112(fp)
	sd	t0,7(a0)
	add	t0,zero,a0
	sd	t0,-128(fp)
	ld	t0,-128(fp)
	ld	t0,7(t0)
	sd	t0,-112(fp)
	la	t0,tst
	sd	t0,-120(fp)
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
	add	a1,zero,a0
	ld	t0,-120(fp)
	sd	t0,7(a1)
	ld	a0,-128(fp)
	ld	t0,-112(fp)
	jalr	t0
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	j	main_conclusion
main_conclusion: 
	ld	s11,-24(fp)
	ld	s1,-32(fp)
	ld	s6,-40(fp)
	ld	s9,-48(fp)
	ld	s4,-56(fp)
	ld	s8,-64(fp)
	ld	s3,-72(fp)
	ld	s7,-80(fp)
	ld	s5,-88(fp)
	ld	s2,-96(fp)
	ld	s10,-104(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,128
	addi	a0,zero,0
	ret
orelse_61: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_62
orelse_58: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_59
	.align	8
___invoke_cont_cleanup___: 
	ld	sp,8(a0)
	ld	fp,16(a0)
	ld	a0,24(a0)
	j	___callcc____conclusion