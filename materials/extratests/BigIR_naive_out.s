.data
main_o: .space 400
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
	addi $sp, $sp, -124
	addi $t8, $zero, 1
	add $t7, $zero, $t8
	sw $t7, 60($sp)
	addi $t8, $zero, 2
	add $t7, $zero, $t8
	sw $t7, 68($sp)
	lw $t8, 60($sp)
	lw $t9, 68($sp)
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
	lw $a0, 112($sp)
	lw $a1, 116($sp)
	jal addReg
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
	sw $t7, 72($sp)
	lw $t8, 72($sp)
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
	lw $a0, 112($sp)
	jal addOne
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
	sw $t7, 80($sp)
	lw $t7, 80($sp)
	addi $t8, $zero, 4
	beq $t7, $t8, main_endbreq
	lw $t8, 80($sp)
	addi $t9, $zero, 100
	add $t7, $t8, $t9
	sw $t7, 80($sp)
	j main_done
	main_endbreq:
	lw $t8, 80($sp)
	lw $t9, 72($sp)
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
	lw $a0, 112($sp)
	lw $a1, 116($sp)
	jal subReg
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
	sw $t7, 88($sp)
	lw $t8, 88($sp)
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
	lw $a0, 112($sp)
	jal subOne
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
	sw $t7, 92($sp)
	lw $t7, 92($sp)
	addi $t8, $zero, 1
	bne $t7, $t8, main_endbrneq
	lw $t8, 92($sp)
	addi $t9, $zero, 100
	add $t7, $t8, $t9
	sw $t7, 92($sp)
	j main_done
	main_endbrneq:
	lw $t8, 92($sp)
	addi $t9, $zero, 2
	add $t7, $t8, $t9
	sw $t7, 92($sp)
	lw $t8, 92($sp)
	lw $t9, 72($sp)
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
	lw $a0, 112($sp)
	lw $a1, 116($sp)
	jal mulReg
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
	sw $t7, 96($sp)
	lw $t8, 96($sp)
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
	lw $a0, 112($sp)
	jal mulTwo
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
	sw $t7, 104($sp)
	lw $t7, 104($sp)
	addi $t8, $zero, 13
	blt $t7, $t8, main_endbrlt
	lw $t8, 104($sp)
	addi $t9, $zero, 100
	add $t7, $t8, $t9
	sw $t7, 104($sp)
	j main_done
	main_endbrlt:
	lw $t8, 104($sp)
	lw $t9, 68($sp)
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
	lw $a0, 112($sp)
	lw $a1, 116($sp)
	jal divReg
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
	sw $t7, 112($sp)
	lw $t8, 112($sp)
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
	lw $a0, 112($sp)
	jal divTwo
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
	sw $t7, 116($sp)
	lw $t7, 116($sp)
	addi $t8, $zero, 1
	bgt $t7, $t8, main_endbrgt
	lw $t8, 116($sp)
	addi $t9, $zero, 100
	add $t7, $t8, $t9
	sw $t7, 116($sp)
	j main_done
	main_endbrgt:
	lw $t8, 116($sp)
	addi $t9, $zero, 1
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
	lw $a0, 112($sp)
	lw $a1, 116($sp)
	jal andReg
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
	sw $t7, 120($sp)
	lw $t8, 120($sp)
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
	lw $a0, 112($sp)
	jal isOdd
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
	sw $t7, 76($sp)
	lw $t7, 76($sp)
	addi $t8, $zero, 1
	bge $t7, $t8, main_endbrgeq
	lw $t8, 76($sp)
	addi $t9, $zero, 100
	add $t7, $t8, $t9
	sw $t7, 76($sp)
	j main_done
	main_endbrgeq:
	lw $t8, 76($sp)
	lw $t9, 68($sp)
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
	lw $a0, 112($sp)
	lw $a1, 116($sp)
	jal orReg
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
	sw $t7, 84($sp)
	lw $t8, 84($sp)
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
	lw $a0, 112($sp)
	jal make15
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
	sw $t7, 64($sp)
	lw $t7, 64($sp)
	addi $t8, $zero, 15
	ble $t7, $t8, main_endbrleq
	lw $t8, 64($sp)
	addi $t9, $zero, 100
	add $t7, $t8, $t9
	sw $t7, 64($sp)
	j main_done
	main_endbrleq:
	addi $t7, $zero, 100
	addi $t8, $zero, 100
	la $t9, main_o
	sw $t8, 0($t9)
	sw $t8, 4($t9)
	sw $t8, 8($t9)
	sw $t8, 12($t9)
	sw $t8, 16($t9)
	sw $t8, 20($t9)
	sw $t8, 24($t9)
	sw $t8, 28($t9)
	sw $t8, 32($t9)
	sw $t8, 36($t9)
	sw $t8, 40($t9)
	sw $t8, 44($t9)
	sw $t8, 48($t9)
	sw $t8, 52($t9)
	sw $t8, 56($t9)
	sw $t8, 60($t9)
	sw $t8, 64($t9)
	sw $t8, 68($t9)
	sw $t8, 72($t9)
	sw $t8, 76($t9)
	sw $t8, 80($t9)
	sw $t8, 84($t9)
	sw $t8, 88($t9)
	sw $t8, 92($t9)
	sw $t8, 96($t9)
	sw $t8, 100($t9)
	sw $t8, 104($t9)
	sw $t8, 108($t9)
	sw $t8, 112($t9)
	sw $t8, 116($t9)
	sw $t8, 120($t9)
	sw $t8, 124($t9)
	sw $t8, 128($t9)
	sw $t8, 132($t9)
	sw $t8, 136($t9)
	sw $t8, 140($t9)
	sw $t8, 144($t9)
	sw $t8, 148($t9)
	sw $t8, 152($t9)
	sw $t8, 156($t9)
	sw $t8, 160($t9)
	sw $t8, 164($t9)
	sw $t8, 168($t9)
	sw $t8, 172($t9)
	sw $t8, 176($t9)
	sw $t8, 180($t9)
	sw $t8, 184($t9)
	sw $t8, 188($t9)
	sw $t8, 192($t9)
	sw $t8, 196($t9)
	sw $t8, 200($t9)
	sw $t8, 204($t9)
	sw $t8, 208($t9)
	sw $t8, 212($t9)
	sw $t8, 216($t9)
	sw $t8, 220($t9)
	sw $t8, 224($t9)
	sw $t8, 228($t9)
	sw $t8, 232($t9)
	sw $t8, 236($t9)
	sw $t8, 240($t9)
	sw $t8, 244($t9)
	sw $t8, 248($t9)
	sw $t8, 252($t9)
	sw $t8, 256($t9)
	sw $t8, 260($t9)
	sw $t8, 264($t9)
	sw $t8, 268($t9)
	sw $t8, 272($t9)
	sw $t8, 276($t9)
	sw $t8, 280($t9)
	sw $t8, 284($t9)
	sw $t8, 288($t9)
	sw $t8, 292($t9)
	sw $t8, 296($t9)
	sw $t8, 300($t9)
	sw $t8, 304($t9)
	sw $t8, 308($t9)
	sw $t8, 312($t9)
	sw $t8, 316($t9)
	sw $t8, 320($t9)
	sw $t8, 324($t9)
	sw $t8, 328($t9)
	sw $t8, 332($t9)
	sw $t8, 336($t9)
	sw $t8, 340($t9)
	sw $t8, 344($t9)
	sw $t8, 348($t9)
	sw $t8, 352($t9)
	sw $t8, 356($t9)
	sw $t8, 360($t9)
	sw $t8, 364($t9)
	sw $t8, 368($t9)
	sw $t8, 372($t9)
	sw $t8, 376($t9)
	sw $t8, 380($t9)
	sw $t8, 384($t9)
	sw $t8, 388($t9)
	sw $t8, 392($t9)
	sw $t8, 396($t9)
	addi $t8, $zero, 50
	add $t7, $zero, $t8
	sw $t7, 100($sp)
	lw $t7, 100($sp)
	addi $t8, $zero, 0
	la $t9, main_o
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	sw $t7, 0($t9)
	addi $t8, $zero, 0
	la $t9, main_o
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	add $t9,$t9, $t8
	lw $t7, 0($t9)
	sw $t7, 108($sp)
	lw $t7, 108($sp)
	addi $t8, $zero, 50
	beq $t7, $t8, main_endbreqtwo
	lw $t8, 108($sp)
	addi $t9, $zero, 100
	add $t7, $t8, $t9
	sw $t7, 108($sp)
	j main_done
	main_endbreqtwo:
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
	jal busyWork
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
	main_done:
	lw $t8, 64($sp)
	addi $t9, $zero, 0
	or $t7, $t8, $t9
	sw $t7, 64($sp)
	li, $v0, 10
	syscall
busyWork:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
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
	lw $t8, 8($sp)
	lw $t9, 0($sp)
	sub $t7, $t8, $t9
	sw $t7, 8($sp)
	lw $t8, 8($sp)
	lw $t9, 4($sp)
	mul $t7, $t8, $t9
	sw $t7, 8($sp)
	addi $sp, $sp, 12
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
addReg:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	add $t7, $a0, $a1
	sw $t7, 12($sp)
	lw $t7, 12($sp)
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
addOne:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	addi $t8, $zero, 1
	add $t7, $a0, $t8
	sw $t7, 16($sp)
	lw $t7, 16($sp)
	add, $v0, $zero, $t7
	addi $sp, $sp, 20
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
	addi $sp, $sp, 20
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
subReg:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	sub $t7, $a0, $a1
	sw $t7, 20($sp)
	lw $t7, 20($sp)
	add, $v0, $zero, $t7
	addi $sp, $sp, 24
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
	addi $sp, $sp, 24
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
subOne:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	addi $t8, $zero, 1
	sub $t7, $a0, $t8
	sw $t7, 24($sp)
	lw $t7, 24($sp)
	add, $v0, $zero, $t7
	addi $sp, $sp, 28
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
	addi $sp, $sp, 28
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
mulReg:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	mul $t7, $a0, $a1
	sw $t7, 28($sp)
	lw $t7, 28($sp)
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
mulTwo:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	addi $t8, $zero, 2
	mul $t7, $a0, $t8
	sw $t7, 32($sp)
	lw $t7, 32($sp)
	add, $v0, $zero, $t7
	addi $sp, $sp, 36
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
	addi $sp, $sp, 36
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
divReg:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	div $a0, $a1
	mflo $t7
	sw $t7, 36($sp)
	lw $t7, 36($sp)
	add, $v0, $zero, $t7
	addi $sp, $sp, 40
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
	addi $sp, $sp, 40
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
divTwo:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	addi $t8, $zero, 2
	div $a0, $t8
	mflo $t7
	sw $t7, 40($sp)
	lw $t7, 40($sp)
	add, $v0, $zero, $t7
	addi $sp, $sp, 44
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
	addi $sp, $sp, 44
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
andReg:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	and $t7, $a0, $a1
	sw $t7, 44($sp)
	lw $t7, 44($sp)
	add, $v0, $zero, $t7
	addi $sp, $sp, 48
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
	addi $sp, $sp, 48
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
isOdd:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	addi $t8, $zero, 1
	and $t7, $a0, $t8
	sw $t7, 48($sp)
	lw $t7, 48($sp)
	add, $v0, $zero, $t7
	addi $sp, $sp, 52
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
	addi $sp, $sp, 52
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
orReg:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	or $t7, $a0, $a1
	sw $t7, 52($sp)
	lw $t7, 52($sp)
	add, $v0, $zero, $t7
	addi $sp, $sp, 56
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
	addi $sp, $sp, 56
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
make15:
	addi $sp, $sp, -28
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	addi $t8, $zero, 15
	or $t7, $a0, $t8
	sw $t7, 56($sp)
	lw $t7, 56($sp)
	add, $v0, $zero, $t7
	addi $sp, $sp, 60
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
	addi $sp, $sp, 60
	lw $s0, -28($fp)
	lw $s1, -24($fp)
	lw $s2, -20($fp)
	lw $s3, -16($fp)
	lw $s4, -12($fp)
	lw $s5, -8($fp)
	lw $s6, -4($fp)
	move $sp, $fp
	jr $ra
