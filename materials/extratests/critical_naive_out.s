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
	addi $sp, $sp, -44
	addi $t8, $zero, 0
	add $t7, $zero, $t8
	sw $t7, 32($sp)
	addi $t8, $zero, 0
	addi $t9, $zero, 2
	add $t7, $t8, $t9
	sw $t7, 40($sp)
	addi $t8, $zero, 2
	add $t7, $zero, $t8
	sw $t7, 36($sp)
	lw $t8, 32($sp)
	lw $t9, 36($sp)
	add $t7, $t8, $t9
	sw $t7, 40($sp)
	li, $v0, 10
	syscall
critical_second:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	addi $t8, $zero, 0
	add $t7, $zero, $t8
	sw $t7, 0($sp)
	addi $t8, $zero, 0
	addi $t9, $zero, 2
	add $t7, $t8, $t9
	sw $t7, 8($sp)
	addi $t8, $zero, 2
	add $t7, $zero, $t8
	sw $t7, 4($sp)
	addi $t8, $zero, 2
	lw $t9, 4($sp)
	add $t7, $t8, $t9
	sw $t7, 8($sp)
	lw $t7, 8($sp)
	add, $v0, $zero, $t7
	addi $sp, $sp, 16
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
	addi $sp, $sp, 16
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
critical_first:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	addi $t8, $zero, 0
	add $t7, $zero, $t8
	sw $t7, 16($sp)
	addi $t8, $zero, 0
	addi $t9, $zero, 2
	add $t7, $t8, $t9
	sw $t7, 16($sp)
	lw $t8, 16($sp)
	add $t7, $zero, $t8
	sw $t7, 20($sp)
	lw $t8, 16($sp)
	addi $t9, $zero, 2
	add $t7, $t8, $t9
	sw $t7, 16($sp)
	lw $t8, 16($sp)
	addi $t9, $zero, 0
	add $t7, $t8, $t9
	sw $t7, 24($sp)
	lw $t7, 24($sp)
	add, $v0, $zero, $t7
	addi $sp, $sp, 32
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
	addi $sp, $sp, 32
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
