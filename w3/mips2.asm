.data
	ia: .asciiz "Please insert a: "
	ib: .asciiz "Please insert b: "
	ic: .asciiz "Please insert c: "
	id: .asciiz "Please insert d: "
	ie: .asciiz "Please insert e: "
	iu: .asciiz "Please insert u: "
	iv: .asciiz "Please insert v: "
	two: .float 2.0
	six: .float 6.0
	seven: .float 7.0
	one: .double 1.0
	scale: .double 10000.0
	minus: .asciiz "-"
	dot: .asciiz "."
	pad: .asciiz "0"

.text
.globl main
main:
	la $a0, ia
	li $v0, 4
	syscall

	li $v0, 6
	syscall
	mov.s $f20, $f0

	la $a0, ib
	li $v0, 4
	syscall

	li $v0, 6
	syscall
	mov.s $f21, $f0

	la $a0, ic
	li $v0, 4
	syscall

	li $v0, 6
	syscall
	mov.s $f22, $f0

	la $a0, id
	li $v0, 4
	syscall

	li $v0, 6
	syscall
	mov.s $f23, $f0

	la $a0, ie
	li $v0, 4
	syscall

	li $v0, 6
	syscall
	mov.s $f24, $f0

	la $a0, iu
	li $v0, 4
	syscall

	li $v0, 6
	syscall
	mov.s $f25, $f0

	la $a0, iv
	li $v0, 4
	syscall

	li $v0, 6
	syscall
	mov.s $f26, $f0

	mov.s $f12, $f25
	jal ifunc
	mov.s $f27, $f0

	mov.s $f12, $f26
	jal ifunc
	sub.s $f27, $f27, $f0

	mov.s $f12, $f23
	li $a0, 4
	jal pow
	mov.d $f28, $f0

	mov.s $f12, $f24
	li $a0, 3
	jal pow
	add.d $f28, $f28, $f0

	cvt.d.s $f2, $f27
	div.d $f2, $f2, $f28

	mtc1 $zero, $f4
	mtc1 $zero, $f5
	c.lt.d $f2, $f4
	bc1f positive

	la $a0, minus
	li $v0, 4
	syscall
	neg.d $f2, $f2

positive:
	l.d $f4, scale
	mul.d $f2, $f2, $f4
	round.w.d $f2, $f2
	mfc1 $t1, $f2

	li $t2, 10000
	div $t1, $t2
	mflo $a0
	mfhi $t3
	li $v0, 1
	syscall

	la $a0, dot
	li $v0, 4
	syscall

	li $t4, 1000
	li $t5, 10

pad_loop:
	bge $t3, $t4, print_frac
	beq $t4, 1, print_frac

	la $a0, pad
	li $v0, 4
	syscall

	div $t4, $t5
	mflo $t4
	j pad_loop

print_frac:
	move $a0, $t3
	li $v0, 1
	syscall

exit:
	li $v0, 10
	syscall

ifunc:
	addi $sp, $sp, -4
	sw $ra, 0($sp)

	li $a0, 7
	jal pow
	l.s $f6, seven
	div.s $f6, $f20, $f6
	cvt.d.s $f6, $f6
	mul.d $f8, $f6, $f0

	li $a0, 6
	jal pow
	l.s $f6, six
	div.s $f6, $f21, $f6
	cvt.d.s $f6, $f6
	mul.d $f6, $f6, $f0
	add.d $f8, $f8, $f6

	l.s $f6, two
	div.s $f6, $f22, $f6
	mul.s $f6, $f6, $f12
	mul.s $f6, $f6, $f12
	cvt.d.s $f6, $f6
	add.d $f8, $f8, $f6
	cvt.s.d $f0, $f8

	lw $ra, 0($sp)
	addi $sp, $sp, 4
	jr $ra

pow:
	cvt.d.s $f16, $f12
	l.d $f0, one
	li $t0, 0

pow_loop:
	beq $t0, $a0, exit_pow_loop

	mul.d $f0, $f0, $f16

	addi $t0, $t0, 1
	j pow_loop

exit_pow_loop:
	jr $ra
