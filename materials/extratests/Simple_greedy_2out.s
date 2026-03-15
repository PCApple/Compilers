.data
.text
.globl main
main:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	addi $sp, $sp, 0
	addi $t7, $zero, 1
	add $t0, $zero, $t7
	addi $t7, $zero, 2
	add $t1, $zero, $t7
	add $t0, $t0, $t1
	li, $v0, 10
	syscall
