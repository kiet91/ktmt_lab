.data
	fin: .asciiz "raw_input.txt"
	fout: .asciiz "formatted_result.txt"
	tmp: .space 1
	nl: .asciiz "\n"
	ha: .ascii "(a) "
	hf: .byte -30, -128, -108, -30, -128, -109
	.ascii "Student personal information"
	.byte -30, -128, -108, -30, -128, -109
	.asciiz "\n"
	pb: .asciiz "(b) Name: "
	fb: .asciiz "Name: "
	pc: .asciiz "(c) ID: "
	fc: .asciiz "ID: "
	pd: .asciiz "(d) Address: "
	fd: .asciiz "Address: "
	pe: .asciiz "(e) Age: "
	fe: .asciiz "Age: "
	pf: .asciiz "(f) Religion: "
	ff: .asciiz "Religion: "

.text
.globl main
main:
	li $v0, 13
	la $a0, fin
	li $a1, 0
	li $a2, 0
	syscall
	move $s6, $v0

	li $s3, 0

size_loop:
	li $v0, 14
	move $a0, $s6
	la $a1, tmp
	li $a2, 1
	syscall
	blez $v0, exit_size_loop

	addi $s3, $s3, 1
	j size_loop

exit_size_loop:
	li $v0, 16
	move $a0, $s6
	syscall

	li $v0, 9
	addi $a0, $s3, 1
	syscall
	move $s0, $v0

	li $v0, 13
	la $a0, fin
	li $a1, 0
	li $a2, 0
	syscall
	move $s6, $v0

	li $v0, 14
	move $a0, $s6
	move $a1, $s0
	move $a2, $s3
	syscall

	add $t0, $s0, $v0
	sb $zero, 0($t0)

	li $v0, 16
	move $a0, $s6
	syscall

	move $s1, $s0
	move $s2, $s1

	li $v0, 13
	la $a0, fout
	li $a1, 1
	li $a2, 0
	syscall
	move $s6, $v0

	la $a0, ha
	li $v0, 4
	syscall

	li $v0, 15
	move $a0, $s6
	la $a1, hf
	li $a2, 41
	syscall

name_loop:
	lb $t0, 0($s2)
	beq $t0, $zero, exit_name_loop
	bne $t0, 44, next_name

	la $a0, pb
	li $v0, 4
	syscall

	li $v0, 15
	move $a0, $s6
	la $a1, fb
	li $a2, 6
	syscall

name_print_loop:
	bge $s1, $s2, exit_name_print_loop

	lb $a0, 0($s1)
	li $v0, 11
	syscall

	li $v0, 15
	move $a0, $s6
	move $a1, $s1
	li $a2, 1
	syscall

	addi $s1, $s1, 1
	j name_print_loop

exit_name_print_loop:
	li $a0, 10
	li $v0, 11
	syscall

	li $v0, 15
	move $a0, $s6
	la $a1, nl
	li $a2, 1
	syscall

	addi $s2, $s2, 1
	move $s1, $s2
	j exit_name_loop

next_name:
	addi $s2, $s2, 1
	j name_loop

exit_name_loop:

id_loop:
	lb $t0, 0($s2)
	beq $t0, $zero, exit_id_loop
	bne $t0, 44, next_id

	la $a0, pc
	li $v0, 4
	syscall

	li $v0, 15
	move $a0, $s6
	la $a1, fc
	li $a2, 4
	syscall

id_print_loop:
	bge $s1, $s2, exit_id_print_loop

	lb $a0, 0($s1)
	li $v0, 11
	syscall

	li $v0, 15
	move $a0, $s6
	move $a1, $s1
	li $a2, 1
	syscall

	addi $s1, $s1, 1
	j id_print_loop

exit_id_print_loop:
	li $a0, 10
	li $v0, 11
	syscall

	li $v0, 15
	move $a0, $s6
	la $a1, nl
	li $a2, 1
	syscall

	addi $s2, $s2, 1
	move $s1, $s2
	j exit_id_loop

next_id:
	addi $s2, $s2, 1
	j id_loop

exit_id_loop:

address_loop:
	lb $t0, 0($s2)
	beq $t0, $zero, exit_address_loop
	bne $t0, 44, next_address

	la $a0, pd
	li $v0, 4
	syscall

	li $v0, 15
	move $a0, $s6
	la $a1, fd
	li $a2, 9
	syscall

address_print_loop:
	bge $s1, $s2, exit_address_print_loop

	lb $a0, 0($s1)
	li $v0, 11
	syscall

	li $v0, 15
	move $a0, $s6
	move $a1, $s1
	li $a2, 1
	syscall

	addi $s1, $s1, 1
	j address_print_loop

exit_address_print_loop:
	li $a0, 10
	li $v0, 11
	syscall

	li $v0, 15
	move $a0, $s6
	la $a1, nl
	li $a2, 1
	syscall

	addi $s2, $s2, 1
	move $s1, $s2
	j exit_address_loop

next_address:
	addi $s2, $s2, 1
	j address_loop

exit_address_loop:

age_loop:
	lb $t0, 0($s2)
	beq $t0, $zero, exit_age_loop
	bne $t0, 44, next_age

	la $a0, pe
	li $v0, 4
	syscall

	li $v0, 15
	move $a0, $s6
	la $a1, fe
	li $a2, 5
	syscall

age_print_loop:
	bge $s1, $s2, exit_age_print_loop

	lb $a0, 0($s1)
	li $v0, 11
	syscall

	li $v0, 15
	move $a0, $s6
	move $a1, $s1
	li $a2, 1
	syscall

	addi $s1, $s1, 1
	j age_print_loop

exit_age_print_loop:
	li $a0, 10
	li $v0, 11
	syscall

	li $v0, 15
	move $a0, $s6
	la $a1, nl
	li $a2, 1
	syscall

	addi $s2, $s2, 1
	move $s1, $s2
	j exit_age_loop

next_age:
	addi $s2, $s2, 1
	j age_loop

exit_age_loop:
	la $a0, pf
	li $v0, 4
	syscall

	li $v0, 15
	move $a0, $s6
	la $a1, ff
	li $a2, 10
	syscall

religion_loop:
	lb $t0, 0($s1)
	beq $t0, $zero, exit_religion_loop

	move $a0, $t0
	li $v0, 11
	syscall

	li $v0, 15
	move $a0, $s6
	move $a1, $s1
	li $a2, 1
	syscall

	addi $s1, $s1, 1
	j religion_loop

exit_religion_loop:
	li $a0, 10
	li $v0, 11
	syscall

	li $v0, 15
	move $a0, $s6
	la $a1, nl
	li $a2, 1
	syscall

	li $v0, 16
	move $a0, $s6
	syscall

exit:
	li $v0, 10
	syscall
