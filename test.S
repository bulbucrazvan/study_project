
	.globl	print_list
	.align	8
print_list: 
	addi	sp,sp,-32
	sd	zero,8(sp)
	sd	zero,0(sp)
	sd	ra,24(sp)
	sd	fp,16(sp)
	addi	fp,sp,32
	j	print_list_start
print_list_start: 
	add	t0,zero,a1
	sd	t0,-24(fp)
	li	t0,0
	sd	t0,-32(fp)
	j	test_0
test_0: 
	ld	a0,-24(fp)
	ld	a0,-1(a0)
	ld	t0,-32(fp)
	blt	t0,a0,body_1
	j	cont_2
body_1: 
	ld	a0,-24(fp)
	ld	a0,-1(a0)
	ld	t0,-32(fp)
	blt	t0,a0,body_3
	j	orelse_4
body_3: 
	ld	t0,-32(fp)
	li	t1,0
	bge	t0,t1,body_6
	j	orelse_7
body_6: 
	j	cont_8
cont_8: 
	j	cont_5
cont_5: 
	ld	t0,-32(fp)
	addi	a0,t0,2
	slli	a0,a0,2
	ld	t1,-24(fp)
	add	a0,a0,t1
	ld	a0,-1(a0)
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	ld	t0,-32(fp)
	addi	t0,t0,2
	sd	t0,-32(fp)
	j	test_0
orelse_7: 
	call	rt_sys_exit
	j	cont_8
orelse_4: 
	call	rt_sys_exit
	j	cont_5
cont_2: 
	li	a0,0
	j	print_list_conclusion
	j	print_list_conclusion
print_list_conclusion: 
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,32
	ret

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
	sd	s8,-32(fp)
	sd	s3,-40(fp)
	sd	s4,-48(fp)
	sd	s6,-56(fp)
	sd	s9,-64(fp)
	sd	s7,-72(fp)
	sd	s1,-80(fp)
	sd	s10,-88(fp)
	sd	s5,-96(fp)
	sd	s2,-104(fp)
	add	s11,zero,zero
	add	s8,zero,zero
	add	s3,zero,zero
	add	s4,zero,zero
	add	s6,zero,zero
	add	s9,zero,zero
	add	s7,zero,zero
	add	s1,zero,zero
	add	s10,zero,zero
	add	s5,zero,zero
	add	s2,zero,zero
	addi	a0,fp,-104
	li	a1,16
	call	gc_init
	j	main_start
main_start: 
	li	t0,2
	sd	t0,-112(fp)
	li	t0,4
	sd	t0,-128(fp)
	li	t0,6
	sd	t0,-120(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,32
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
	addi	t0,t0,32
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,6
	sd	t0,-1(a0)
	ld	t0,-112(fp)
	sd	t0,7(a0)
	ld	t0,-128(fp)
	sd	t0,15(a0)
	ld	t0,-120(fp)
	sd	t0,23(a0)
	add	t0,zero,a0
	sd	t0,-128(fp)
	li	t0,8
	sd	t0,-120(fp)
	li	t0,10
	sd	t0,-112(fp)
	la	a0,gc_free_ptr
	ld	a0,0(a0)
	addi	a1,a0,24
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
	addi	t0,t0,24
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	li	t0,4
	sd	t0,-1(a0)
	ld	t0,-120(fp)
	sd	t0,7(a0)
	ld	t0,-112(fp)
	sd	t0,15(a0)
	ld	t0,-128(fp)
	ld	t0,-1(t0)
	sd	t0,-136(fp)
	ld	t0,-1(a0)
	sd	t0,-120(fp)
	ld	t0,-136(fp)
	ld	t1,-120(fp)
	add	t0,t0,t1
	sd	t0,-112(fp)
	ld	t0,-112(fp)
	addi	a1,t0,2
	srli	a1,a1,1
	slli	a0,a1,3
	la	a2,gc_free_ptr
	ld	a2,0(a2)
	add	a0,a2,a0
	la	a2,gc_fromspace_end
	ld	a2,0(a2)
	blt	a0,a2,body_15
	j	orelse_16
body_15: 
	j	cont_17
cont_17: 
	ld	t0,-112(fp)
	srli	a1,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	addi	a0,t0,1
	la	t0,gc_free_ptr
	ld	t0,0(t0)
	add	t0,t0,a1
	la	t1,gc_free_ptr
	sd	t0,0(t1)
	add	t0,zero,a1
	sd	t0,-1(a0)
	li	a2,0
	li	a1,0
	j	test_18
test_18: 
	ld	t1,-136(fp)
	blt	a2,t1,body_19
	j	cont_20
body_19: 
	addi	a4,a1,2
	slli	a4,a4,2
	add	a4,a4,a0
	addi	a3,a2,2
	slli	a3,a3,2
	ld	t1,-128(fp)
	add	a3,a3,t1
	ld	t0,-1(a3)
	sd	t0,-1(a4)
	addi	a2,a2,1
	addi	a1,a1,1
	j	test_18
cont_20: 
	li	a2,0
	j	test_21
test_21: 
	ld	t1,-120(fp)
	blt	a2,t1,body_22
	j	cont_23
body_22: 
	addi	a4,a1,2
	slli	a4,a4,2
	add	a4,a4,a0
	addi	a3,a2,2
	slli	a3,a3,2
	ld	t1,-128(fp)
	add	a3,a3,t1
	ld	t0,-1(a3)
	sd	t0,-1(a4)
	addi	a2,a2,1
	addi	a1,a1,1
	j	test_21
cont_23: 
	add	t0,zero,a0
	sd	t0,-112(fp)
	la	t0,print_list
	sd	t0,-120(fp)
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
	ld	t0,-120(fp)
	sd	t0,7(a0)
	ld	a2,7(a0)
	ld	a1,-112(fp)
	jalr	a2
	j	main_conclusion
main_conclusion: 
	ld	s11,-24(fp)
	ld	s8,-32(fp)
	ld	s3,-40(fp)
	ld	s4,-48(fp)
	ld	s6,-56(fp)
	ld	s9,-64(fp)
	ld	s7,-72(fp)
	ld	s1,-80(fp)
	ld	s10,-88(fp)
	ld	s5,-96(fp)
	ld	s2,-104(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,144
	addi	a0,zero,0
	ret
orelse_25: 
	add	a0,zero,sp
	li	a1,2
	call	gc_collect
	j	cont_26
orelse_16: 
	add	a0,zero,sp
	call	gc_collect
	j	cont_17
orelse_13: 
	add	a0,zero,sp
	li	a1,3
	call	gc_collect
	j	cont_14
orelse_10: 
	add	a0,zero,sp
	li	a1,4
	call	gc_collect
	j	cont_11