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
	addi $t7, $zero, 1
	addi $t8, $zero, 2
	addi $t9, $zero, 3
	addi $t10, $zero, 4
	addi $sp, $sp, -8
	sw $fp, 0($sp)
	sw $ra, 4($sp)
	addi $sp, $sp, -16
	sw $a0, 0($sp)
	sw $a1, 4($sp)
	sw $a2, 8($sp)
	sw $a3, 12($sp)
	move $fp, $sp
	move $s0, $t0
	move $s1, $t1
	move $s2, $t2
	move $s3, $t3
	move $s4, $t4
	move $s5, $t5
	move $s6, $t6
	move $a0, $t8
	move $a1, $t9
	move $a2, $t10
	jal foo
	lw $a0, 0($sp)
	lw $a1, 4($sp)
	lw $a2, 8($sp)
	lw $a3, 12($sp)
	addi $sp, $sp, 16
	move $t0, $s0
	move $t1, $s1
	move $t2, $s2
	move $t3, $s3
	move $t4, $s4
	move $t5, $s5
	move $t6, $s6
	lw $fp, 0($sp)
	lw $ra, 4($sp)
	addi $sp, $sp, 8
	li, $v0, 10
	syscall
bar:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
foo:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	addi $t7, $zero, 5
	addi $t8, $zero, 6
	addi $t9, $zero, 7
	addi $t10, $zero, 8
	addi $sp, $sp, -8
	sw $fp, 0($sp)
	sw $ra, 4($sp)
	addi $sp, $sp, -16
	sw $a0, 0($sp)
	sw $a1, 4($sp)
	sw $a2, 8($sp)
	sw $a3, 12($sp)
	move $fp, $sp
	move $s0, $t0
	move $s1, $t1
	move $s2, $t2
	move $s3, $t3
	move $s4, $t4
	move $s5, $t5
	move $s6, $t6
	move $a0, $t8
	move $a1, $t9
	move $a2, $t10
	jal bar
	lw $a0, 0($sp)
	lw $a1, 4($sp)
	lw $a2, 8($sp)
	lw $a3, 12($sp)
	addi $sp, $sp, 16
	move $t0, $s0
	move $t1, $s1
	move $t2, $s2
	move $t3, $s3
	move $t4, $s4
	move $t5, $s5
	move $t6, $s6
	lw $fp, 0($sp)
	lw $ra, 4($sp)
	addi $sp, $sp, 8
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
