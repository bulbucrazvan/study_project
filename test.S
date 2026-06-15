
	.globl	f
	.align	8
f: 
	addi	sp,sp,-16
	sd	ra,8(sp)
	sd	fp,0(sp)
	addi	fp,sp,16
	j	f_start
f_start: 
	add	a0,zero,a1
	ld	a2,7(a0)
	li	a1,20
	jalr	a2
	li	t0,20
	add	a0,t0,a0
	j	f_conclusion
	j	f_conclusion
f_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,16
	ret

	.globl	fkk
	.align	8
fkk: 
	addi	sp,sp,-32
	sd	ra,24(sp)
	sd	fp,16(sp)
	addi	fp,sp,32
	sd	s2,-24(fp)
	sd	s1,-32(fp)
	j	fkk_start
fkk_start: 
	add	s2,zero,a1
	add	s1,zero,a2
	li	a0,40
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	add	a0,zero,s2
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	li	s2,10
	add	t0,zero,s2
	sd	t0,7(s1)
	li	a0,20
	j	fkk_conclusion
	j	fkk_conclusion
fkk_conclusion: 
	ld	s2,-24(fp)
	ld	s1,-32(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,32
	ret

	.globl	resfn
	.align	8
resfn: 
	addi	sp,sp,-16
	sd	ra,8(sp)
	sd	fp,0(sp)
	addi	fp,sp,16
	j	resfn_start
resfn_start: 
	li	a0,1000
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	li	a0,0
	j	resfn_conclusion
	j	resfn_conclusion
resfn_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,16
	ret

	.globl	shift2
	.align	8
shift2: 
	addi	sp,sp,-16
	sd	ra,8(sp)
	sd	fp,0(sp)
	addi	fp,sp,16
	j	shift2_start
shift2_start: 
	add	a0,zero,a1
	li	a1,0
	ld	a2,7(a0)
	jalr	a2
	j	shift2_conclusion
	j	shift2_conclusion
shift2_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,16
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
	add	a0,zero,sp
	call	rt_print_stack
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
	la	t0,fkk
	sd	t0,-24(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_2
	j	orelse_3
body_2: 
	j	cont_4
cont_4: 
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
	jalr	a3
	li	t0,10
	add	a0,t0,a0
	j	lambda_0_conclusion
	j	lambda_0_conclusion
lambda_0_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	ret
orelse_3: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_4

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
	sd	t0,-32(fp)
	la	t0,resfn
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
	ld	a1,7(a0)
	jalr	a1
	li	t0,20
	add	t0,t0,a0
	sd	t0,-24(fp)
	la	t0,___shift___
	sd	t0,-40(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a0,a0,16
	la	a1,gc_fromspace_end
	ld	a1,0(a1)
	blt	a0,a1,body_8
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
	ld	t0,-40(fp)
	sd	t0,7(a0)
	ld	a2,7(a0)
	ld	a1,-32(fp)
	ld	a1,7(a1)
	jalr	a2
	ld	t0,-24(fp)
	add	a0,t0,a0
	j	lambda_1_conclusion
	j	lambda_1_conclusion
lambda_1_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	ret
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
	sd	s1,-32(fp)
	sd	s6,-40(fp)
	sd	s7,-48(fp)
	sd	s9,-56(fp)
	sd	s4,-64(fp)
	sd	s11,-72(fp)
	sd	s8,-80(fp)
	sd	s2,-88(fp)
	sd	s10,-96(fp)
	sd	s3,-104(fp)
	add	s5,zero,zero
	add	s1,zero,zero
	add	s6,zero,zero
	add	s7,zero,zero
	add	s9,zero,zero
	add	s4,zero,zero
	add	s11,zero,zero
	add	s8,zero,zero
	add	s2,zero,zero
	add	s10,zero,zero
	add	s3,zero,zero
	addi	a0,fp,-104
	li	a1,16
	call	gc_init
	j	main_start
main_start: 
	li	t0,0
	sd	t0,-112(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_11
	j	orelse_12
body_11: 
	j	cont_13
cont_13: 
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
	li	t0,0
	sd	t0,-112(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_14
	j	orelse_15
body_14: 
	j	cont_16
cont_16: 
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
	li	t0,0
	sd	t0,-112(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,16
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_17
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
	ld	t0,-112(fp)
	sd	t0,7(a0)
	add	t0,zero,a0
	ld	t1,-120(fp)
	sd	t0,7(t1)
	la	t0,lambda_0
	sd	t0,-112(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,24
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_20
	j	orelse_21
body_20: 
	j	cont_22
cont_22: 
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
	ld	t0,-120(fp)
	sd	t0,15(a0)
	add	t0,zero,a0
	ld	t1,-128(fp)
	sd	t0,7(t1)
	la	t0,lambda_1
	sd	t0,-112(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,24
	la	a0,gc_fromspace_end
	ld	a0,0(a0)
	blt	a1,a0,body_23
	j	orelse_24
body_23: 
	j	cont_25
cont_25: 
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
	add	t0,zero,a0
	sd	t0,-112(fp)
	la	t0,___reset___
	sd	t0,-128(fp)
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
	ld	t0,-128(fp)
	sd	t0,7(a0)
	ld	a2,7(a0)
	ld	a1,-112(fp)
	jalr	a2
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	ld	a0,-120(fp)
	ld	a0,7(a0)
	ld	a0,7(a0)
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	j	main_conclusion
main_conclusion: 
	ld	s5,-24(fp)
	ld	s1,-32(fp)
	ld	s6,-40(fp)
	ld	s7,-48(fp)
	ld	s9,-56(fp)
	ld	s4,-64(fp)
	ld	s11,-72(fp)
	ld	s8,-80(fp)
	ld	s2,-88(fp)
	ld	s10,-96(fp)
	ld	s3,-104(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,128
	addi	a0,zero,0
	ret
orelse_27: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_28
orelse_24: 
	add	a0,zero,sp
	li	a1,3
	call	gc_collect
	j	cont_25
orelse_21: 
	add	a0,zero,sp
	li	a1,3
	call	gc_collect
	j	cont_22
orelse_18: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_19
orelse_15: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_16
orelse_12: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_13