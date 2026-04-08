
	.globl	loop
	.align	8
loop: 
	addi	sp,sp,-48
	sd	zero,24(sp)
	sd	zero,16(sp)
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,40(sp)
	sd	fp,32(sp)
	addi	fp,sp,48
	j	loop_start
loop_start: 
	add	t0,zero,a1
	sd	t0,-40(fp)
	add	t0,zero,a2
	sd	t0,-32(fp)
	ld	a0,-32(fp)
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	ld	t0,-32(fp)
	addi	t0,t0,2
	sd	t0,-32(fp)
	ld	t0,-32(fp)
	li	t1,10
	blt	t0,t1,body_0
	j	orelse_1
body_0: 
	add	a0,zero,sp
	ld	a1,-40(fp)
	ld	a1,0(a1)
	call	rt_create_stack_trampoline
	add	sp,zero,a0
	ld	a0,-40(fp)
	ld	a1,-32(fp)
	call	rt_invoke_cont
	j	___invoke_cont_cleanup___
	ld	a0,-24(fp)
	j	loop_conclusion
	j	cont_2
cont_2: 
	li	a0,20
	j	loop_conclusion
	j	loop_conclusion
loop_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,48
	ret
orelse_1: 
	j	cont_2

	.globl	start
	.align	8
start: 
	addi	sp,sp,-32
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,24(sp)
	sd	fp,16(sp)
	addi	fp,sp,32
	j	start_start
start_start: 
	add	t0,zero,a1
	sd	t0,-32(fp)
	la	t0,loop
	sd	t0,-24(fp)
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
	ld	t0,-24(fp)
	sd	t0,7(a0)
	ld	a3,7(a0)
	ld	a1,-32(fp)
	li	a2,0
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,32
	jr	a3, 0
	j	start_conclusion
start_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,32
	ret
orelse_4: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_5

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
	sd	s2,-24(fp)
	sd	s4,-32(fp)
	sd	s1,-40(fp)
	sd	s5,-48(fp)
	sd	s11,-56(fp)
	sd	s7,-64(fp)
	sd	s6,-72(fp)
	sd	s9,-80(fp)
	sd	s8,-88(fp)
	sd	s3,-96(fp)
	sd	s10,-104(fp)
	add	s2,zero,zero
	add	s4,zero,zero
	add	s1,zero,zero
	add	s5,zero,zero
	add	s11,zero,zero
	add	s7,zero,zero
	add	s6,zero,zero
	add	s9,zero,zero
	add	s8,zero,zero
	add	s3,zero,zero
	add	s10,zero,zero
	addi	a0,fp,-104
	li	a1,512
	call	gc_init
	j	main_start
main_start: 
	la	t0,___callcc___
	sd	t0,-112(fp)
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
	ld	t0,-112(fp)
	sd	t0,7(a0)
	add	t0,zero,a0
	sd	t0,-128(fp)
	ld	t0,-128(fp)
	ld	t0,7(t0)
	sd	t0,-120(fp)
	la	t0,start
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
	add	a1,zero,a0
	ld	t0,-112(fp)
	sd	t0,7(a1)
	ld	a0,-128(fp)
	ld	t0,-120(fp)
	jalr	t0
	j	main_conclusion
main_conclusion: 
	ld	s2,-24(fp)
	ld	s4,-32(fp)
	ld	s1,-40(fp)
	ld	s5,-48(fp)
	ld	s11,-56(fp)
	ld	s7,-64(fp)
	ld	s6,-72(fp)
	ld	s9,-80(fp)
	ld	s8,-88(fp)
	ld	s3,-96(fp)
	ld	s10,-104(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,128
	addi	a0,zero,0
	ret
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

	.globl	___callcc___
	.align	8
___callcc___: 
	addi	sp,sp,-32
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,24(sp)
	sd	fp,16(sp)
	addi	fp,sp,32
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
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,32
	ret
	.align	8
___invoke_cont_cleanup___: 
	ld	sp,0(a0)
	ld	ra,8(a0)
	ld	fp,16(a0)
	ld	a0,24(a0)
	j	___callcc____conclusion