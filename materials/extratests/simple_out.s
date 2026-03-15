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
	addi $sp, $sp, -12
	addi $t8, $zero, 1
	add $t7, $zero, $t8
	sw $t7, 0($sp)
	addi $t8, $zero, 2
	add $t7, $zero, $t8
	sw $t7, 4($sp)
	lw $t8, 0($sp)
	lw $t9, 4($sp)
	add $t7, $t8, $t9
	sw $t7, 8($sp)
	li, $v0, 10
	syscall
