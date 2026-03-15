.data
func_array_store_and_load_arr: .space 16
func_assign_array_arr: .space 8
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
	main_test_assign:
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
	jal func_assign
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
	main_test_add:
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
	jal func_add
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
	main_test_sub:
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
	jal func_sub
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
	main_test_mult:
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
	jal func_mult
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
	main_test_div:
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
	jal func_div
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
	main_test_and:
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
	jal func_and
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
	main_test_or:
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
	jal func_or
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
	main_test_goto:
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
	jal func_goto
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
	main_test_breq:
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
	jal func_breq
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
	main_test_brneq:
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
	jal func_brneq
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
	main_test_brlt:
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
	jal func_brlt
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
	main_test_brgt:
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
	jal func_brgt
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
	main_test_brgeq:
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
	jal func_brgeq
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
	main_test_brleq:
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
	jal func_brleq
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
	main_test_call:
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
	jal func_call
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
	main_test_return_const:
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
	jal func_return_const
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
	sw $t7, -172($sp)
	lw $t7, -172($sp)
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
	main_test_func_return_var:
	addi $t8, $zero, 4
	add $t7, $zero, $t8
	sw $t7, -172($sp)
	lw $t8, -172($sp)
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
	jal func_return_var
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
	sw $t7, -172($sp)
	lw $t7, -172($sp)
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
	main_test_array_store_and_load:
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
	jal func_array_store_and_load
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
	main_test_assign_array:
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
	jal func_assign_array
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
	main_test_geti:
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
	jal func_geti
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
	main_test_getc:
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
	jal func_getc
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
	main_return:
	li, $v0, 10
	syscall
func_assign:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	addi $sp, $sp, -8
	addi $t8, $zero, 1
	add $t7, $zero, $t8
	sw $t7, 0($sp)
	addi $t8, $zero, -1
	add $t7, $zero, $t8
	sw $t7, 4($sp)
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
	lw $t8, -8($sp)
	add $t7, $zero, $t8
	sw $t7, -4($sp)
	lw $t7, -4($sp)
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
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
func_add:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	addi $t8, $zero, -4
	addi $t9, $zero, 2
	add $t7, $t8, $t9
	sw $t7, -20($sp)
	lw $t7, -20($sp)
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
	addi $t8, $zero, 1
	add $t7, $zero, $t8
	sw $t7, -12($sp)
	addi $t8, $zero, 1
	lw $t9, -12($sp)
	add $t7, $t8, $t9
	sw $t7, -20($sp)
	lw $t7, -20($sp)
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
	lw $t8, -12($sp)
	addi $t9, $zero, 2
	add $t7, $t8, $t9
	sw $t7, -20($sp)
	lw $t7, -20($sp)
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
	addi $t8, $zero, -3
	add $t7, $zero, $t8
	sw $t7, -16($sp)
	lw $t8, -12($sp)
	lw $t9, -16($sp)
	add $t7, $t8, $t9
	sw $t7, -20($sp)
	lw $t7, -20($sp)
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
	func_add_end:
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
func_sub:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	addi $t8, $zero, 4
	addi $t9, $zero, 2
	sub $t7, $t8, $t9
	sw $t7, -32($sp)
	lw $t7, -32($sp)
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
	addi $t8, $zero, 1
	add $t7, $zero, $t8
	sw $t7, -24($sp)
	addi $t8, $zero, 1
	lw $t9, -24($sp)
	sub $t7, $t8, $t9
	sw $t7, -32($sp)
	lw $t7, -32($sp)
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
	lw $t8, -24($sp)
	addi $t9, $zero, 2
	sub $t7, $t8, $t9
	sw $t7, -32($sp)
	lw $t7, -32($sp)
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
	addi $t8, $zero, 3
	add $t7, $zero, $t8
	sw $t7, -28($sp)
	lw $t8, -24($sp)
	lw $t9, -28($sp)
	sub $t7, $t8, $t9
	sw $t7, -32($sp)
	lw $t7, -32($sp)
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
	func_sub_end:
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
func_mult:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	addi $t8, $zero, 4
	addi $t9, $zero, 2
	mul $t7, $t8, $t9
	sw $t7, -44($sp)
	lw $t7, -44($sp)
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
	addi $t8, $zero, 1
	add $t7, $zero, $t8
	sw $t7, -36($sp)
	addi $t8, $zero, 1
	lw $t9, -36($sp)
	mul $t7, $t8, $t9
	sw $t7, -44($sp)
	lw $t7, -44($sp)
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
	lw $t8, -36($sp)
	addi $t9, $zero, -2
	mul $t7, $t8, $t9
	sw $t7, -44($sp)
	lw $t7, -44($sp)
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
	addi $t8, $zero, 3
	add $t7, $zero, $t8
	sw $t7, -40($sp)
	lw $t8, -36($sp)
	lw $t9, -40($sp)
	mul $t7, $t8, $t9
	sw $t7, -44($sp)
	lw $t7, -44($sp)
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
	func_mult_end:
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
func_div:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	addi $t8, $zero, 4
	addi $t9, $zero, 2
	div $t8, $t9
	mflo $t7
	sw $t7, -56($sp)
	lw $t7, -56($sp)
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
	addi $t8, $zero, 10
	add $t7, $zero, $t8
	sw $t7, -48($sp)
	addi $t8, $zero, 1
	lw $t9, -48($sp)
	div $t8, $t9
	mflo $t7
	sw $t7, -56($sp)
	lw $t7, -56($sp)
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
	lw $t8, -48($sp)
	addi $t9, $zero, -2
	div $t8, $t9
	mflo $t7
	sw $t7, -56($sp)
	lw $t7, -56($sp)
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
	addi $t8, $zero, 3
	add $t7, $zero, $t8
	sw $t7, -52($sp)
	lw $t8, -48($sp)
	lw $t9, -52($sp)
	div $t8, $t9
	mflo $t7
	sw $t7, -56($sp)
	lw $t7, -56($sp)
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
	func_div_end:
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
func_and:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	addi $t8, $zero, 0
	addi $t9, $zero, 0
	and $t7, $t8, $t9
	sw $t7, -68($sp)
	lw $t7, -68($sp)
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
	addi $t8, $zero, 1
	add $t7, $zero, $t8
	sw $t7, -60($sp)
	addi $t8, $zero, 0
	lw $t9, -60($sp)
	and $t7, $t8, $t9
	sw $t7, -68($sp)
	lw $t7, -68($sp)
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
	lw $t8, -60($sp)
	addi $t9, $zero, 0
	and $t7, $t8, $t9
	sw $t7, -68($sp)
	lw $t7, -68($sp)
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
	addi $t8, $zero, 1
	add $t7, $zero, $t8
	sw $t7, -64($sp)
	lw $t8, -60($sp)
	lw $t9, -64($sp)
	and $t7, $t8, $t9
	sw $t7, -68($sp)
	lw $t7, -68($sp)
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
	func_and_end:
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
func_or:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	addi $t8, $zero, 0
	addi $t9, $zero, 0
	or $t7, $t8, $t9
	sw $t7, -80($sp)
	lw $t7, -80($sp)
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
	addi $t8, $zero, 1
	add $t7, $zero, $t8
	sw $t7, -72($sp)
	addi $t8, $zero, 0
	lw $t9, -72($sp)
	or $t7, $t8, $t9
	sw $t7, -80($sp)
	lw $t7, -80($sp)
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
	lw $t8, -72($sp)
	addi $t9, $zero, 0
	or $t7, $t8, $t9
	sw $t7, -80($sp)
	lw $t7, -80($sp)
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
	addi $t8, $zero, 1
	add $t7, $zero, $t8
	sw $t7, -76($sp)
	lw $t8, -72($sp)
	lw $t9, -76($sp)
	or $t7, $t8, $t9
	sw $t7, -80($sp)
	lw $t7, -80($sp)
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
	func_or_end:
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
func_goto:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	j func_goto_branched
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
	func_goto_branched:
	addi $t7, $zero, 1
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
	func_goto_end:
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
func_breq:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	addi $t7, $zero, 0
	addi $t8, $zero, 0
	beq $t7, $t8, func_breq_one_imm
	j func_breq_fail
	func_breq_one_imm:
	addi $t8, $zero, 2
	add $t7, $zero, $t8
	sw $t7, -84($sp)
	lw $t7, -84($sp)
	addi $t8, $zero, 1
	beq $t7, $t8, func_breq_fail
	addi $t7, $zero, 2
	lw $t8, -84($sp)
	beq $t7, $t8, func_breq_two_reg
	j func_breq_fail
	func_breq_two_reg:
	addi $t8, $zero, 2
	add $t7, $zero, $t8
	sw $t7, -88($sp)
	lw $t7, -84($sp)
	lw $t8, -88($sp)
	beq $t7, $t8, func_breq_pass
	func_breq_fail:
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
	j func_breq_end
	func_breq_pass:
	addi $t7, $zero, 1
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
	func_breq_end:
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
func_brneq:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	addi $t7, $zero, 1
	addi $t8, $zero, 0
	bne $t7, $t8, func_brneq_one_imm
	j func_brneq_fail
	func_brneq_one_imm:
	addi $t8, $zero, 2
	add $t7, $zero, $t8
	sw $t7, -92($sp)
	lw $t7, -92($sp)
	addi $t8, $zero, 2
	bne $t7, $t8, func_brneq_fail
	addi $t7, $zero, 1
	lw $t8, -92($sp)
	bne $t7, $t8, func_brneq_two_reg
	j func_brneq_fail
	func_brneq_two_reg:
	addi $t8, $zero, 1
	add $t7, $zero, $t8
	sw $t7, -96($sp)
	lw $t7, -92($sp)
	lw $t8, -96($sp)
	bne $t7, $t8, func_brneq_pass
	func_brneq_fail:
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
	j func_brneq_end
	func_brneq_pass:
	addi $t7, $zero, 1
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
	func_brneq_end:
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
func_brlt:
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
	blt $t7, $t8, func_brlt_one_imm
	j func_brlt_fail
	func_brlt_one_imm:
	addi $t8, $zero, 2
	add $t7, $zero, $t8
	sw $t7, -100($sp)
	lw $t7, -100($sp)
	addi $t8, $zero, 2
	blt $t7, $t8, func_brlt_fail
	addi $t7, $zero, 1
	lw $t8, -100($sp)
	blt $t7, $t8, func_brlt_two_reg
	j func_brlt_fail
	func_brlt_two_reg:
	addi $t8, $zero, 3
	add $t7, $zero, $t8
	sw $t7, -104($sp)
	lw $t7, -100($sp)
	lw $t8, -104($sp)
	blt $t7, $t8, func_brlt_pass
	func_brlt_fail:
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
	j func_brlt_end
	func_brlt_pass:
	addi $t7, $zero, 1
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
	func_brlt_end:
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
func_brgt:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	addi $t7, $zero, 2
	addi $t8, $zero, 1
	bgt $t7, $t8, func_brgt_one_imm
	j func_brgt_fail
	func_brgt_one_imm:
	addi $t8, $zero, 2
	add $t7, $zero, $t8
	sw $t7, -112($sp)
	lw $t7, -112($sp)
	addi $t8, $zero, 3
	bgt $t7, $t8, func_brgt_fail
	addi $t7, $zero, 3
	lw $t8, -112($sp)
	bgt $t7, $t8, func_brgt_two_reg
	j func_brgt_fail
	func_brgt_two_reg:
	addi $t8, $zero, 1
	add $t7, $zero, $t8
	sw $t7, -116($sp)
	lw $t7, -112($sp)
	lw $t8, -116($sp)
	bgt $t7, $t8, func_brgt_pass
	func_brgt_fail:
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
	j func_brgt_end
	func_brgt_pass:
	addi $t7, $zero, 1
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
	func_brgt_end:
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
func_brgeq:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	addi $t7, $zero, 2
	addi $t8, $zero, 1
	bge $t7, $t8, func_brgeq_one_imm
	j func_brgeq_fail
	func_brgeq_one_imm:
	addi $t8, $zero, 2
	add $t7, $zero, $t8
	sw $t7, -124($sp)
	lw $t7, -124($sp)
	addi $t8, $zero, 3
	bge $t7, $t8, func_brgeq_fail
	addi $t7, $zero, 2
	lw $t8, -124($sp)
	bge $t7, $t8, func_brgeq_two_reg
	j func_brgeq_fail
	func_brgeq_two_reg:
	addi $t8, $zero, 2
	add $t7, $zero, $t8
	sw $t7, -128($sp)
	lw $t7, -124($sp)
	lw $t8, -128($sp)
	bge $t7, $t8, func_brgeq_pass
	func_brgeq_fail:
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
	j func_brgeq_end
	func_brgeq_pass:
	addi $t7, $zero, 1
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
	func_brgeq_end:
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
func_brleq:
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
	ble $t7, $t8, func_brleq_one_imm
	j func_brleq_fail
	func_brleq_one_imm:
	addi $t8, $zero, 2
	add $t7, $zero, $t8
	sw $t7, -132($sp)
	lw $t7, -132($sp)
	addi $t8, $zero, 1
	ble $t7, $t8, func_brleq_fail
	addi $t7, $zero, 2
	lw $t8, -132($sp)
	ble $t7, $t8, func_brleq_two_reg
	j func_brleq_fail
	func_brleq_two_reg:
	addi $t8, $zero, 2
	add $t7, $zero, $t8
	sw $t7, -136($sp)
	lw $t7, -132($sp)
	lw $t8, -136($sp)
	ble $t7, $t8, func_brleq_pass
	func_brleq_fail:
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
	j func_brleq_end
	func_brleq_pass:
	addi $t7, $zero, 1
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
	func_brleq_end:
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
func_call:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	addi $t7, $zero, 1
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
	addi $t8, $zero, 2
	add $t7, $zero, $t8
	sw $t7, -140($sp)
	lw $t7, -140($sp)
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
	func_call_end:
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
func_array_store_and_load:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	addi $t8, $zero, 2
	add $t7, $zero, $t8
	sw $t7, -144($sp)
	addi $t8, $zero, 3
	add $t7, $zero, $t8
	sw $t7, -148($sp)
	addi $t7, $zero, 1
	addi $t8, $zero, 0
	la $t9, func_array_store_and_load_arr
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	sw $t7, 0($t9)
	lw $t7, -148($sp)
	addi $t8, $zero, 1
	la $t9, func_array_store_and_load_arr
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	sw $t7, 0($t9)
	addi $t7, $zero, 2
	lw $t8, -144($sp)
	la $t9, func_array_store_and_load_arr
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	sw $t7, 0($t9)
	lw $t7, -144($sp)
	lw $t8, -148($sp)
	la $t9, func_array_store_and_load_arr
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	sw $t7, 0($t9)
	addi $t8, $zero, 0
	la $t9, func_array_store_and_load_arr
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	lw $t7, 0($t9)
	sw $t7, -152($sp)
	lw $t7, -152($sp)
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
	addi $t8, $zero, 1
	la $t9, func_array_store_and_load_arr
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	lw $t7, 0($t9)
	sw $t7, -152($sp)
	lw $t7, -152($sp)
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
	lw $t8, -144($sp)
	la $t9, func_array_store_and_load_arr
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	lw $t7, 0($t9)
	sw $t7, -152($sp)
	lw $t7, -152($sp)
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
	lw $t8, -148($sp)
	la $t9, func_array_store_and_load_arr
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	lw $t7, 0($t9)
	sw $t7, -152($sp)
	lw $t7, -152($sp)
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
	func_array_store_and_load_end:
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
func_assign_array:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	addi $t8, $zero, 3
	add $t7, $zero, $t8
	sw $t7, -156($sp)
	addi $t7, $zero, 2
	lw $t8, -156($sp)
	la $t9, func_assign_array_arr
	sw $t8, 0($t9)
	sw $t8, 4($t9)
	addi $t8, $zero, 0
	la $t9, func_assign_array_arr
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	lw $t7, 0($t9)
	sw $t7, -160($sp)
	lw $t7, -160($sp)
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
	addi $t8, $zero, 1
	la $t9, func_assign_array_arr
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	lw $t7, 0($t9)
	sw $t7, -160($sp)
	lw $t7, -160($sp)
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
	func_assign_array_end:
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
func_return_const:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	addi $t7, $zero, 5
	add, $v0, $zero, $t7
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
	func_return_const_end:
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
func_return_var:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	add, $v0, $zero, $a0
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
	func_return_var_end:
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
func_geti:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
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
	sw $t7, -164($sp)
	lw $t7, -164($sp)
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
	func_geti_end:
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
func_getc:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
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
	addi $v0, $zero, 12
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
	sw $t7, -168($sp)
	lw $t7, -168($sp)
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
	func_getc_end:
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
