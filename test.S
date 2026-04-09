
	.globl	g
	.align	8
g: 
	addi	sp,sp,-32
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,24(sp)
	sd	fp,16(sp)
	addi	fp,sp,32
	j	g_start
g_start: 
	add	t0,zero,a1
	sd	t0,-24(fp)
	add	a0,zero,sp
	ld	a1,-24(fp)
	ld	a1,0(a1)
	call	rt_create_stack_trampoline
	add	sp,zero,a0
	ld	a0,-24(fp)
	li	a1,10
	call	rt_invoke_cont
	j	___invoke_cont_cleanup___
	li	t0,14
	ld	t1,-32(fp)
	add	a0,t0,t1
	j	g_conclusion
	j	g_conclusion
g_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,32
	ret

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
	j	f_conclusion
	j	f_conclusion
f_conclusion: 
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
	sd	s2,-24(fp)
	sd	s4,-32(fp)
	sd	s7,-40(fp)
	sd	s9,-48(fp)
	sd	s6,-56(fp)
	sd	s11,-64(fp)
	sd	s5,-72(fp)
	sd	s10,-80(fp)
	sd	s1,-88(fp)
	sd	s8,-96(fp)
	sd	s3,-104(fp)
	add	s2,zero,zero
	add	s4,zero,zero
	add	s7,zero,zero
	add	s9,zero,zero
	add	s6,zero,zero
	add	s11,zero,zero
	add	s5,zero,zero
	add	s10,zero,zero
	add	s1,zero,zero
	add	s8,zero,zero
	add	s3,zero,zero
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
	blt	a1,a0,body_0
	j	orelse_1
body_0: 
	j	cont_2
cont_2: 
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
	sd	t0,-112(fp)
	la	t0,f
	sd	t0,-128(fp)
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
	add	a1,zero,a0
	ld	t0,-128(fp)
	sd	t0,7(a1)
	ld	a0,-120(fp)
	ld	t0,-112(fp)
	jalr	t0
	add	t0,zero,a0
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
	sd	t0,-120(fp)
	la	t0,g
	sd	t0,-112(fp)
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
	ld	t0,-112(fp)
	sd	t0,7(a0)
	ld	a2,7(a0)
	ld	a1,-120(fp)
	ld	a1,7(a1)
	jalr	a2
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	j	main_conclusion
main_conclusion: 
	ld	s2,-24(fp)
	ld	s4,-32(fp)
	ld	s7,-40(fp)
	ld	s9,-48(fp)
	ld	s6,-56(fp)
	ld	s11,-64(fp)
	ld	s5,-72(fp)
	ld	s10,-80(fp)
	ld	s1,-88(fp)
	ld	s8,-96(fp)
	ld	s3,-104(fp)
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
orelse_4: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_5
orelse_1: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_2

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