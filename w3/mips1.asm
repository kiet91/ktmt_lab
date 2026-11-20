.data
	ia: .asciiz "a = "
	ib: .asciiz "b = "
	ic: .asciiz "c = "
	none: .asciiz "There is no real solution"
	one: .asciiz "There is one solution, x = "
	x1: .asciiz "x1 = "
	x2: .asciiz "x2 = "
	space: .asciiz " "
	two: .float 2.0
	four: .float 4.0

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

	mul.s $f4, $f21, $f21
	l.s $f5, four
	mul.s $f6, $f5, $f20
	mul.s $f6, $f6, $f22
	sub.s $f23, $f4, $f6

	l.s $f5, two
	mul.s $f24, $f5, $f20
	neg.s $f25, $f21

	mtc1 $zero, $f7
	c.lt.s $f23, $f7
	bc1t no_solution
	c.eq.s $f23, $f7
	bc1t one_solution

	sqrt.s $f26, $f23

	la $a0, x1
	li $v0, 4
	syscall

	sub.s $f12, $f25, $f26
	div.s $f12, $f12, $f24
	li $v0, 2
	syscall

	la $a0, space
	li $v0, 4
	syscall

	la $a0, x2
	li $v0, 4
	syscall

	add.s $f12, $f25, $f26
	div.s $f12, $f12, $f24
	li $v0, 2
	syscall

	la $a0, space
	li $v0, 4
	syscall
	j exit

no_solution:
	la $a0, none
	li $v0, 4
	syscall
	j exit

one_solution:
	la $a0, one
	li $v0, 4
	syscall

	div.s $f12, $f25, $f24
	li $v0, 2
	syscall

exit:
	li $v0, 10
	syscall
