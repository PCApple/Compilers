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
	addi $t7, $zero, 0
	add $t0, $zero, $t7
	addi $t7, $zero, 0
	addi $t8, $zero, 2
	add $t1, $t7, $t8
	addi $t7, $zero, 2
	add $t1, $zero, $t7
	add $t1, $t0, $t1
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
	addi $t7, $zero, 0
	add $t0, $zero, $t7
	addi $t7, $zero, 0
	addi $t8, $zero, 2
	add $t1, $t7, $t8
	addi $t7, $zero, 2
	add $t0, $zero, $t7
	addi $t7, $zero, 2
	add $t1, $t7, $t0
	add, $v0, $zero, $t1
	addi $sp, $sp, 0
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
	addi $sp, $sp, 0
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
	addi $t7, $zero, 0
	add $t0, $zero, $t7
	addi $t7, $zero, 0
	addi $t8, $zero, 2
	add $t0, $t7, $t8
	add $t1, $zero, $t0
	addi $t7, $zero, 2
	add $t0, $t0, $t7
	addi $t7, $zero, 0
	add $t0, $t0, $t7
	add, $v0, $zero, $t0
	addi $sp, $sp, 0
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
	addi $sp, $sp, 0
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
