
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
	sd	t0,-24(fp)
	la	t0,___invoke_delimited_cont___
	sd	t0,-32(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_1
	j	orelse_2
body_1: 
	j	cont_3
cont_3: 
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
	li	a2,2
	jalr	a3
	add	t0,zero,a0
	sd	t0,-32(fp)
	la	t0,___invoke_delimited_cont___
	sd	t0,-40(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_4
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
	ld	t0,-40(fp)
	sd	t0,7(a0)
	ld	a3,7(a0)
	ld	a1,-24(fp)
	li	a2,10
	jalr	a3
	ld	t0,-32(fp)
	add	a0,t0,a0
	addi	a0,a0,20
	j	lambda_0_conclusion
	j	lambda_0_conclusion
lambda_0_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	ret
orelse_5: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_6
orelse_2: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_3

	.globl	tst
	.align	8
tst: 
	addi	sp,sp,-48
	sd	zero,24(sp)
	sd	zero,16(sp)
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,40(sp)
	sd	fp,32(sp)
	addi	fp,sp,48
	j	tst_start
tst_start: 
	li	t0,20
	sd	t0,-32(fp)
	la	t0,lambda_0
	sd	t0,-24(fp)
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
	ld	t0,-24(fp)
	sd	t0,7(a0)
	add	t0,zero,a0
	sd	t0,-40(fp)
	la	t0,___shift___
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
	ld	a3,7(a0)
	sub	a2,fp,sp
	ld	a1,-40(fp)
	jalr	a3
	ld	t0,-32(fp)
	add	t0,t0,a0
	sd	t0,-32(fp)
	li	a0,200
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	ld	a0,-32(fp)
	j	tst_conclusion
	j	tst_conclusion
tst_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	ret
orelse_11: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_12
orelse_8: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_9

	.globl	___callcc___
	.align	8
___callcc___: 
	addi	sp,sp,-112
	sd	zero,0(sp)
	sd	ra,104(sp)
	sd	fp,96(sp)
	addi	fp,sp,112
	sd	s11,-32(fp)
	sd	s1,-40(fp)
	sd	s4,-48(fp)
	sd	s6,-56(fp)
	sd	s3,-64(fp)
	sd	s5,-72(fp)
	sd	s7,-80(fp)
	sd	s9,-88(fp)
	sd	s2,-96(fp)
	sd	s8,-104(fp)
	sd	s10,-112(fp)
	j	___callcc____start
___callcc____start: 
	add	t0,zero,a1
	sd	t0,-24(fp)
	add	a0,zero,sp
	add	a1,zero,fp
	call	rt_capture_cont
	add	a1,zero,a0
	ld	a0,-24(fp)
	ld	a2,7(a0)
	jalr	a2
	j	___callcc____conclusion
	j	___callcc____conclusion
___callcc____conclusion: 
	ld	s11,-32(fp)
	ld	s1,-40(fp)
	ld	s4,-48(fp)
	ld	s6,-56(fp)
	ld	s3,-64(fp)
	ld	s5,-72(fp)
	ld	s7,-80(fp)
	ld	s9,-88(fp)
	ld	s2,-96(fp)
	ld	s8,-104(fp)
	ld	s10,-112(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,112
	ret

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
	add	t0,zero,a1
	sd	t0,-24(fp)
	add	a0,zero,a2
	add	a0,zero,fp
	add	a1,zero,sp
	call	rt_push_reset_delimiter
	ld	a0,-24(fp)
	ld	a1,7(a0)
	jalr	a1
	add	t0,zero,a0
	sd	t0,-24(fp)
	call	rt_pop_reset_delimiter
	ld	a0,-24(fp)
	j	___reset____conclusion
	j	___reset____conclusion
___reset____conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,32
	ret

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
	add	a0,zero,a1
	add	a1,zero,a2
	ld	a2,7(a0)
	jalr	a2
	add	t0,zero,a0
	sd	t0,-24(fp)
	call	rt_pop_reset_delimiter
	ld	a0,-24(fp)
	j	___shift_handler_trampoline____conclusion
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
	call	rt_push_reset_delimiter
	ld	a0,-32(fp)
	addi	a0,a0,24
	ld	a1,0(a0)
	slli	a1,a1,2
	addi	a2,a0,8
	sub	a3,sp,a1
	li	a4,0
	j	___invoke_delimited_cont___loop
___invoke_delimited_cont____conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,32
	ret
___invoke_delimited_cont___loop: 
	beq	a4,a1,___invoke_delimited_cont___cont
	ld	a5,0(a2)
	sd	a5,0(a3)
	addi	a2,a2,8
	addi	a3,a3,8
	addi	a4,a4,8
	j	___invoke_delimited_cont___loop
___invoke_delimited_cont___cont: 
	la	a0,___invoke_delimited_cont____conclusion
	sd	a0,-8(sp)
	sd	fp,-16(sp)
	ld	t0,-32(fp)
	addi	t0,t0,8
	ld	t1,0(t0)
	addi	t0,t0,8
	ld	a1,0(t0)
	ld	a0,-24(fp)
	addi	t0,t0,8
	ld	t0,0(t0)
	slli	t0,t0,2
	srli	t1,t1,1
	sub	sp,sp,t0
	add	fp,sp,t1
	jr	a1, 0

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
	sd	s4,-40(fp)
	sd	s6,-48(fp)
	sd	s3,-56(fp)
	sd	s5,-64(fp)
	sd	s7,-72(fp)
	sd	s9,-80(fp)
	sd	s2,-88(fp)
	sd	s8,-96(fp)
	sd	s10,-104(fp)
	add	s11,zero,zero
	add	s1,zero,zero
	add	s4,zero,zero
	add	s6,zero,zero
	add	s3,zero,zero
	add	s5,zero,zero
	add	s7,zero,zero
	add	s9,zero,zero
	add	s2,zero,zero
	add	s8,zero,zero
	add	s10,zero,zero
	addi	a0,fp,-104
	li	a1,8096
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
	ld	t0,-112(fp)
	sd	t0,7(a0)
	add	t0,zero,a0
	sd	t0,-112(fp)
	ld	t0,-112(fp)
	ld	t0,7(t0)
	sd	t0,-120(fp)
	la	t0,tst
	sd	t0,-128(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_16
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
	add	a1,zero,a0
	ld	t0,-128(fp)
	sd	t0,7(a1)
	ld	a0,-112(fp)
	ld	t0,-120(fp)
	jalr	t0
	addi	a0,a0,20
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	j	main_conclusion
main_conclusion: 
	ld	s11,-24(fp)
	ld	s1,-32(fp)
	ld	s4,-40(fp)
	ld	s6,-48(fp)
	ld	s3,-56(fp)
	ld	s5,-64(fp)
	ld	s7,-72(fp)
	ld	s9,-80(fp)
	ld	s2,-88(fp)
	ld	s8,-96(fp)
	ld	s10,-104(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,128
	addi	a0,zero,0
	ret
orelse_17: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_18
orelse_14: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_15
	.align	8
___invoke_cont_cleanup___: 
	ld	sp,8(a0)
	ld	fp,16(a0)
	ld	a0,24(a0)
	j	___callcc____conclusion