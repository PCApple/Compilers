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
	addi $sp, $sp, 0
	addi $t7, $zero, 0
	add $t0, $zero, $t7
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
	move $t2, $v0
	addi $t7, $zero, 100
	bgt $t2, $t7, main_return
	addi $t7, $zero, 1
	sub $t2, $t2, $t7
	addi $t7, $zero, 0
	add $t1, $zero, $t7
	main_loop0:
	bgt $t1, $t2, main_exit0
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
	move $t0, $v0
	la $t9, main_A
	add $t9,$t9, $t1
	add $t9, $t9, $t1
	add $t9, $t9, $t1
	add $t9, $t9, $t1
	sw $t0, 0($t9)
	addi $t7, $zero, 1
	add $t1, $t1, $t7
	j main_loop0
	main_exit0:
	addi $t7, $zero, 0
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
	move $a2, $t2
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
	addi $t7, $zero, 0
	add $t1, $zero, $t7
	main_loop1:
	bgt $t1, $t2, main_exit1
	la $t9, main_A
	add $t9,$t9, $t1
	add $t9, $t9, $t1
	add $t9, $t9, $t1
	add $t9, $t9, $t1
	lw $t0, 0($t9)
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
	move $a0, $t0
	addi $sp, $sp, -24
	addi $sp, $sp, -4
	sw $a0, 0($sp)
	move $a0, $t0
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
	addi $t7, $zero, 1
	add $t1, $t1, $t7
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
	addi $sp, $sp, 0
	addi $t7, $zero, 0
	add $t3, $zero, $t7
	addi $t7, $zero, 0
	add $t4, $zero, $t7
	bge $a1, $a2, quicksort_end
	add $t0, $a1, $a2
	addi $t7, $zero, 2
	div $t0, $t7
	mflo $t0
	add $t9,$a0, $t0
	add $t9, $t9, $t0
	add $t9, $t9, $t0
	add $t9, $t9, $t0
	lw $t2, 0($t9)
	addi $t7, $zero, 1
	sub $t3, $a1, $t7
	addi $t7, $zero, 1
	add $t4, $a2, $t7
	quicksort_loop0:
	quicksort_loop1:
	addi $t7, $zero, 1
	add $t3, $t3, $t7
	add $t9,$a0, $t3
	add $t9, $t9, $t3
	add $t9, $t9, $t3
	add $t9, $t9, $t3
	lw $t1, 0($t9)
	add $t0, $zero, $t1
	blt $t0, $t2, quicksort_loop1
	quicksort_loop2:
	addi $t7, $zero, 1
	sub $t4, $t4, $t7
	add $t9,$a0, $t4
	add $t9, $t9, $t4
	add $t9, $t9, $t4
	add $t9, $t9, $t4
	lw $t1, 0($t9)
	add $t1, $zero, $t1
	bgt $t1, $t2, quicksort_loop2
	bge $t3, $t4, quicksort_exit0
	add $t9,$a0, $t4
	add $t9, $t9, $t4
	add $t9, $t9, $t4
	add $t9, $t9, $t4
	sw $t0, 0($t9)
	add $t9,$a0, $t3
	add $t9, $t9, $t3
	add $t9, $t9, $t3
	add $t9, $t9, $t3
	sw $t1, 0($t9)
	j quicksort_loop0
	quicksort_exit0:
	addi $t7, $zero, 1
	add $t0, $t4, $t7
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
	move $a2, $t4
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
	addi $t7, $zero, 1
	add $t4, $t4, $t7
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
	move $a1, $t4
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
