
	.globl	lambda_0
	.align	8
lambda_0: 
	addi	sp,sp,-48
	sd	zero,0(sp)
	sd	ra,40(sp)
	sd	fp,32(sp)
	addi	fp,sp,48
	sd	s3,-24(fp)
	sd	s2,-32(fp)
	sd	s1,-40(fp)
	j	lambda_0_start
lambda_0_start: 
	add	s3,zero,a1
	ld	a0,15(a0)
	ld	s2,7(a0)
	add	a0,zero,sp
	add	a1,zero,s2
	call	rt_create_stack_trampoline
	add	sp,zero,a0
	add	a0,zero,s2
	add	a1,zero,s3
	call	rt_invoke_cont
	j	___callcc___invoke_cont_cleanup___
	add	a0,zero,s1
	j	lambda_0_conclusion
	j	lambda_0_conclusion
lambda_0_conclusion: 
	ld	s3,-24(fp)
	ld	s2,-32(fp)
	ld	s1,-40(fp)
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
	sd	s6,-24(fp)
	sd	s2,-32(fp)
	sd	s4,-40(fp)
	sd	s5,-48(fp)
	sd	s7,-56(fp)
	sd	s1,-64(fp)
	sd	s8,-72(fp)
	sd	s10,-80(fp)
	sd	s3,-88(fp)
	sd	s11,-96(fp)
	sd	s9,-104(fp)
	j	___callcc____start
___callcc____start: 
	add	t0,zero,a1
	sd	t0,-112(fp)
	li	t0,0
	sd	t0,-120(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_3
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
	ld	t0,-120(fp)
	sd	t0,7(a0)
	add	t0,zero,a0
	sd	t0,-120(fp)
	add	a0,zero,sp
	add	a1,zero,fp
	call	rt_capture_cont
	add	t0,zero,a0
	ld	t1,-120(fp)
	sd	t0,7(t1)
	la	t0,lambda_0
	sd	t0,-128(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,24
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
	addi	t0,t0,24
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,4
	sd	t0,-1(a0)
	ld	t0,-128(fp)
	sd	t0,7(a0)
	ld	t0,-120(fp)
	sd	t0,15(a0)
	add	a1,zero,a0
	ld	a0,-112(fp)
	ld	a2,7(a0)
	jalr	a2
	j	___callcc____conclusion
	j	___callcc____conclusion
___callcc____conclusion: 
	ld	s6,-24(fp)
	ld	s2,-32(fp)
	ld	s4,-40(fp)
	ld	s5,-48(fp)
	ld	s7,-56(fp)
	ld	s1,-64(fp)
	ld	s8,-72(fp)
	ld	s10,-80(fp)
	ld	s3,-88(fp)
	ld	s11,-96(fp)
	ld	s9,-104(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,128
	ret
orelse_7: 
	add	a0,zero,sp
	li	a1,3
	call	gc_collect
	j	cont_8
orelse_4: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_5
___callcc___invoke_cont_cleanup___: 
	ld	sp,8(a0)
	ld	fp,16(a0)
	ld	a0,24(a0)
	j	___callcc____conclusion

	.globl	lambda_1
	.align	8
lambda_1: 
	addi	sp,sp,-16
	sd	ra,8(sp)
	sd	fp,0(sp)
	addi	fp,sp,16
	j	lambda_1_start
lambda_1_start: 
	add	a0,zero,a1
	ld	a2,7(a0)
	li	a1,10
	jalr	a2
	li	t0,10
	add	a0,t0,a0
	j	lambda_1_conclusion
	j	lambda_1_conclusion
lambda_1_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,16
	ret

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
	addi	a0,a0,10
	j	lambda_2_conclusion
	j	lambda_2_conclusion
lambda_2_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,16
	ret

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
	sd	s6,-24(fp)
	sd	s2,-32(fp)
	sd	s4,-40(fp)
	sd	s5,-48(fp)
	sd	s7,-56(fp)
	sd	s1,-64(fp)
	sd	s8,-72(fp)
	sd	s10,-80(fp)
	sd	s3,-88(fp)
	sd	s11,-96(fp)
	sd	s9,-104(fp)
	add	s6,zero,zero
	add	s2,zero,zero
	add	s4,zero,zero
	add	s5,zero,zero
	add	s7,zero,zero
	add	s1,zero,zero
	add	s8,zero,zero
	add	s10,zero,zero
	add	s3,zero,zero
	add	s11,zero,zero
	add	s9,zero,zero
	addi	a0,fp,-104
	li	a1,16
	call	gc_init
	j	main_start
main_start: 
	la	t0,lambda_1
	sd	t0,-112(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_9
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
	ld	t0,-112(fp)
	sd	t0,7(a0)
	add	t0,zero,a0
	sd	t0,-112(fp)
	la	t0,lambda_2
	sd	t0,-120(fp)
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
	ld	t0,-120(fp)
	sd	t0,7(a0)
	add	a1,zero,a0
	ld	a0,-112(fp)
	ld	a2,7(a0)
	jalr	a2
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	la	t0,___callcc___
	sd	t0,-120(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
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
	addi	t0,t0,16
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,2
	sd	t0,-1(a0)
	ld	t0,-120(fp)
	sd	t0,7(a0)
	ld	a2,7(a0)
	ld	a1,-112(fp)
	jalr	a2
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	j	main_conclusion
main_conclusion: 
	ld	s6,-24(fp)
	ld	s2,-32(fp)
	ld	s4,-40(fp)
	ld	s5,-48(fp)
	ld	s7,-56(fp)
	ld	s1,-64(fp)
	ld	s8,-72(fp)
	ld	s10,-80(fp)
	ld	s3,-88(fp)
	ld	s11,-96(fp)
	ld	s9,-104(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,128
	addi	a0,zero,0
	ret
orelse_16: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_17
orelse_13: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_14
orelse_10: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_11