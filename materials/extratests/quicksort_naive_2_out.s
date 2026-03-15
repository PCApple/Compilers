.data
quicksort_A: .space 400
main_A: .space 400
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
	addi $t8, $zero, 0
	add $t7, $zero, $t8
	sw $t7, 0($sp)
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
	addi $sp, $sp, 24
	addi $sp, $sp, -24
	addi $v0, $zero, 5
	syscall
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
	move $t7, $v0
	sw $t7, 8($sp)
	lw $t7, 8($sp)
	addi $t8, $zero, 100
	bgt $t7, $t8, main_return
	lw $t8, 8($sp)
	addi $t9, $zero, 1
	sub $t7, $t8, $t9
	sw $t7, 8($sp)
	addi $t8, $zero, 0
	add $t7, $zero, $t8
	sw $t7, 4($sp)
	main_loop0:
	lw $t7, 4($sp)
	lw $t8, 8($sp)
	bgt $t7, $t8, main_exit0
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
	addi $sp, $sp, 24
	addi $sp, $sp, -24
	addi $v0, $zero, 5
	syscall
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
	move $t7, $v0
	sw $t7, 0($sp)
	lw $t7, 0($sp)
	lw $t8, 4($sp)
	la $t9, main_A
	add $t9,$t9, $t8
	add $t9, $t9, $t8
	add $t9, $t9, $t8
	add $t9, $t9, $t8
	sw $t7, 0($t9)
	lw $t8, 4($sp)
	addi $t9, $zero, 1
	add $t7, $t8, $t9
	sw $t7, 4($sp)
	j main_loop0
	main_exit0:
	addi $t7, $zero, 0
	lw $t8, 8($sp)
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
	addi $sp, $sp, 24
	la $a0, main_A
	move $a1, $t7
	move $a2, $t8
	addi $sp, $sp, -24
	jal quicksort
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
	addi $t8, $zero, 0
	add $t7, $zero, $t8
	sw $t7, 4($sp)
	main_loop1:
	lw $t7, 4($sp)
	lw $t8, 8($sp)
	bgt $t7, $t8, main_exit1
	lw $t8, 4($sp)
	la $t9, main_A
	add $t9,$t9, $t8
	add $t9, $t9, $t8
	add $t9, $t9, $t8
	add $t9, $t9, $t8
	lw $t7, 0($t9)
	sw $t7, 0($sp)
	lw $t7, 0($sp)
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
	addi $sp, $sp, 24
	move $a0, $t7
	addi $sp, $sp, -24
	addi $sp, $sp, -4
	sw $a0, 0($sp)
	move $a0, $t7
	addi $v0, $zero, 1
	syscall
	lw $a0, 0($sp)
	addi $sp, $sp, 4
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
	addi $t7, $zero, 10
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
	addi $sp, $sp, 24
	move $a0, $t7
	addi $sp, $sp, -24
	addi $sp, $sp, -4
	sw $a0, 0($sp)
	move $a0, $t7
	addi $v0, $zero, 11
	syscall
	lw $a0, 0($sp)
	addi $sp, $sp, 4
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
	lw $t8, 4($sp)
	addi $t9, $zero, 1
	add $t7, $t8, $t9
	sw $t7, 4($sp)
	j main_loop1
	main_exit1:
	main_return:
	li, $v0, 10
	syscall
quicksort:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	addi $sp, $sp, -32
	addi $t8, $zero, 0
	add $t7, $zero, $t8
	sw $t7, 24($sp)
	addi $t8, $zero, 0
	add $t7, $zero, $t8
	sw $t7, 28($sp)
	bge $a1, $a2, quicksort_end
	add $t7, $a1, $a2
	sw $t7, 16($sp)
	lw $t8, 16($sp)
	addi $t9, $zero, 2
	div $t8, $t9
	mflo $t7
	sw $t7, 16($sp)
	lw $t8, 16($sp)
	add $t9,$a0, $t8
	add $t9, $t9, $t8
	add $t9, $t9, $t8
	add $t9, $t9, $t8
	lw $t7, 0($t9)
	sw $t7, 20($sp)
	addi $t8, $zero, 1
	sub $t7, $a1, $t8
	sw $t7, 24($sp)
	addi $t8, $zero, 1
	add $t7, $a2, $t8
	sw $t7, 28($sp)
	quicksort_loop0:
	quicksort_loop1:
	lw $t8, 24($sp)
	addi $t9, $zero, 1
	add $t7, $t8, $t9
	sw $t7, 24($sp)
	lw $t8, 24($sp)
	add $t9,$a0, $t8
	add $t9, $t9, $t8
	add $t9, $t9, $t8
	add $t9, $t9, $t8
	lw $t7, 0($t9)
	sw $t7, 12($sp)
	lw $t8, 12($sp)
	add $t7, $zero, $t8
	sw $t7, 0($sp)
	lw $t7, 0($sp)
	lw $t8, 20($sp)
	blt $t7, $t8, quicksort_loop1
	quicksort_loop2:
	lw $t8, 28($sp)
	addi $t9, $zero, 1
	sub $t7, $t8, $t9
	sw $t7, 28($sp)
	lw $t8, 28($sp)
	add $t9,$a0, $t8
	add $t9, $t9, $t8
	add $t9, $t9, $t8
	add $t9, $t9, $t8
	lw $t7, 0($t9)
	sw $t7, 12($sp)
	lw $t8, 12($sp)
	add $t7, $zero, $t8
	sw $t7, 4($sp)
	lw $t7, 4($sp)
	lw $t8, 20($sp)
	bgt $t7, $t8, quicksort_loop2
	lw $t7, 24($sp)
	lw $t8, 28($sp)
	bge $t7, $t8, quicksort_exit0
	lw $t7, 0($sp)
	lw $t8, 28($sp)
	add $t9,$a0, $t8
	add $t9, $t9, $t8
	add $t9, $t9, $t8
	add $t9, $t9, $t8
	sw $t7, 0($t9)
	lw $t7, 4($sp)
	lw $t8, 24($sp)
	add $t9,$a0, $t8
	add $t9, $t9, $t8
	add $t9, $t9, $t8
	add $t9, $t9, $t8
	sw $t7, 0($t9)
	j quicksort_loop0
	quicksort_exit0:
	lw $t8, 28($sp)
	addi $t9, $zero, 1
	add $t7, $t8, $t9
	sw $t7, 8($sp)
	lw $t7, 28($sp)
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
	addi $sp, $sp, 24
	move $a0, $a0
	move $a1, $a1
	lw $a2, 28($sp)
	addi $sp, $sp, -24
	jal quicksort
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
	lw $t8, 28($sp)
	addi $t9, $zero, 1
	add $t7, $t8, $t9
	sw $t7, 28($sp)
	lw $t7, 28($sp)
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
	addi $sp, $sp, 24
	move $a0, $a0
	lw $a1, 28($sp)
	move $a2, $a2
	addi $sp, $sp, -24
	jal quicksort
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
	quicksort_end:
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
