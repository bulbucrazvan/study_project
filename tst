
===== READING SOURCE FILE =====

x = input_int()
print(40 + (x + x))


===== PARSING =====

Program(body=ilist(SAssign(lhs=Id(name='x'), ty=None, rhs=EInput()), SPrint(expr=EOp2(left=EConst(value=40), op='+', right=EOp2(left=EVar(name=Id(name='x')), op='+', right=EVar(name=Id(name='x')))))))

x = input_int()
print((40 + (x + x)))

===== TYPE CHECKING =====

Program is well-typed.

===== SHRINKING =====

def main():
    x = input_int()
    print((40° + (x + x)))

===== UNIQUIFY =====

def main():
    x:0 = input_int()
    print((40° + (x:0 + x:0)))

===== REVEAL FUNCTIONS =====

def main():
    x:0 = input_int()
    print((40° + (x:0 + x:0)))

===== CONVERT ASSIGNMENTS =====

def main():
    x:0 = input_int()
    print((40° + (x:0 + x:0)))

===== CLOSURE CONVERSION =====

def main(closure:1):
    x:0 = input_int()
    print((40° + (x:0 + x:0)))

===== LIMIT FUNCTIONS =====

def main(closure:1):
    x:0 = input_int()
    print((40° + (x:0 + x:0)))

===== HEAP ALLOCATION =====

def main(closure:1):
    x:0 = input_int()
    print((40° + (x:0 + x:0)))

===== MONADIC NORMALFORM =====

def main(closure:1):
    x:0 = input_int()
    x:2 = (x:0 + x:0)
    x:3 = (40° + x:2)
    print(x:3)

===== EXPLICATE CONTROL =====

def main(closure:1):
    START_LABEL: main_start
    END_LABEL: main_conclusion
    main:
    	goto main_start
    main_start:
    	x:0 = input_int()
    	x:2 = (x:0 + x:0)
    	x:3 = (40° + x:2)
    	print(x:3)
    	goto main_conclusion
    main_conclusion:
    	

===== INSTRUCTION SELECTION =====

def main:
    START_LABEL: main_start
    END_LABEL: main_conclusion
    main:
    	j	main_start
    main_start:
    	mv	closure:1,a0
    	call	input_int64
    	mul	a0,a0,2
    	mv	x:0,a0
    	add	x:2,x:0,x:0
    	add	x:3,40°,x:2
    	mv	a0,x:3
    	div	a0,a0,2
    	call	print_int64
    	j	main_conclusion
    main_conclusion:

===== REGISTER ALLOCATION =====

main:
	x:2: a0
	x:3: a0
	x:0: a0
	closure:1: a0

===== ASSIGN HOMES =====

def main:
    START_LABEL: main_start
    END_LABEL: main_conclusion
    main:
    	j	main_start
    main_start:
    	mv	a0, a0
    	call	input_int64
    	mul	a0, a0, 2
    	mv	a0, a0
    	add	a0, a0, a0
    	add	a0, 40°, a0
    	mv	a0, a0
    	div	a0, a0, 2
    	call	print_int64
    	j	main_conclusion
    main_conclusion:

===== OPTIMIZE =====

def main:
    START_LABEL: main_start
    END_LABEL: main_conclusion
    main:
    	j	main_start
    main_start:
    	call	input_int64
    	mul	a0, a0, 2
    	add	a0, a0, a0
    	add	a0, 40°, a0
    	div	a0, a0, 2
    	call	print_int64
    	j	main_conclusion
    main_conclusion:

===== PATCH INSTRUCTIONS =====

def main:
    START_LABEL: main_start
    END_LABEL: main_conclusion
    main:
    	j	main_start
    main_start:
    	call	input_int64
    	li	t1,2
    	mul	a0,a0,t1
    	add	a0,a0,a0
    	li	t0,80
    	add	a0,t0,a0
    	li	t1,2
    	div	a0,a0,t1
    	call	print_int64
    	j	main_conclusion
    main_conclusion:

===== ADD PRELUDE & CONCLUSION =====


	.globl	main
	.align	8
main: 
	addi	sp,sp,-112
	sd	zero,0(sp)
	sd	ra,104(sp)
	sd	fp,96(sp)
	addi	fp,sp,112
	sd	s2,-24(fp)
	sd	s5,-32(fp)
	sd	s6,-40(fp)
	sd	s11,-48(fp)
	sd	s9,-56(fp)
	sd	s7,-64(fp)
	sd	s10,-72(fp)
	sd	s8,-80(fp)
	sd	s4,-88(fp)
	sd	s3,-96(fp)
	sd	s1,-104(fp)
	add	s2,zero,zero
	add	s5,zero,zero
	add	s6,zero,zero
	add	s11,zero,zero
	add	s9,zero,zero
	add	s7,zero,zero
	add	s10,zero,zero
	add	s8,zero,zero
	add	s4,zero,zero
	add	s3,zero,zero
	add	s1,zero,zero
	addi	a0,fp,-104
	li	a1,8
	call	gc_init
	j	main_start
main_start: 
	call	input_int64
	li	t1,2
	mul	a0,a0,t1
	add	a0,a0,a0
	li	t0,80
	add	a0,t0,a0
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	j	main_conclusion
main_conclusion: 
	ld	s2,-24(fp)
	ld	s5,-32(fp)
	ld	s6,-40(fp)
	ld	s11,-48(fp)
	ld	s9,-56(fp)
	ld	s7,-64(fp)
	ld	s10,-72(fp)
	ld	s8,-80(fp)
	ld	s4,-88(fp)
	ld	s3,-96(fp)
	ld	s1,-104(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,112
	addi	a0,zero,0
	ret

===== WRITING OUTPUT ASSEMBLY =====


	.globl	main
	.align	8
main: 
	addi	sp,sp,-112
	sd	zero,0(sp)
	sd	ra,104(sp)
	sd	fp,96(sp)
	addi	fp,sp,112
	sd	s2,-24(fp)
	sd	s5,-32(fp)
	sd	s6,-40(fp)
	sd	s11,-48(fp)
	sd	s9,-56(fp)
	sd	s7,-64(fp)
	sd	s10,-72(fp)
	sd	s8,-80(fp)
	sd	s4,-88(fp)
	sd	s3,-96(fp)
	sd	s1,-104(fp)
	add	s2,zero,zero
	add	s5,zero,zero
	add	s6,zero,zero
	add	s11,zero,zero
	add	s9,zero,zero
	add	s7,zero,zero
	add	s10,zero,zero
	add	s8,zero,zero
	add	s4,zero,zero
	add	s3,zero,zero
	add	s1,zero,zero
	addi	a0,fp,-104
	li	a1,8
	call	gc_init
	j	main_start
main_start: 
	call	input_int64
	li	t1,2
	mul	a0,a0,t1
	add	a0,a0,a0
	li	t0,80
	add	a0,t0,a0
	li	t1,2
	div	a0,a0,t1
	call	print_int64
	j	main_conclusion
main_conclusion: 
	ld	s2,-24(fp)
	ld	s5,-32(fp)
	ld	s6,-40(fp)
	ld	s11,-48(fp)
	ld	s9,-56(fp)
	ld	s7,-64(fp)
	ld	s10,-72(fp)
	ld	s8,-80(fp)
	ld	s4,-88(fp)
	ld	s3,-96(fp)
	ld	s1,-104(fp)
	ld	ra,-8(fp)
	ld	fp,-16(fp)
	addi	sp,sp,112
	addi	a0,zero,0
	ret
