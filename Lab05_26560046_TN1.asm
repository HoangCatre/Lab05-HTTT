# Name:       [Your Full Name]
# Student ID: 26560046 (D = 6, M = 79, K = 24)
# Purpose:    Add a 5-point bonus to element 6 of classA, store it back, and check pass/fail.

        .data
classA: .word 72, 55, 90, 48, 63, 85, 39, 77, 60, 94
mFail:  .asciiz "failed\n"
mPass:  .asciiz "passed\n"
        .text
        .globl main
main:
        la   $s0, classA        # $s0 = base address of classA
        addi $s1, $zero, 5      # $s1 = bonus (5)
        addi $s2, $zero, 79     # $s2 = pass mark M = 55 + 4*6 = 79
        lw   $t1, 24($s0)       # old score: element 6 (offset K = 4*6 = 24)
        add  $t2, $t1, $s1      # new score = old score + bonus
        sw   $t2, 24($s0)       # store updated score back at offset K = 24
        slt  $t3, $t2, $s2      # $t3 = 1 if new score < M
        beq  $t3, $zero, passed
        la   $a0, mFail
        j    print
passed:
        la   $a0, mPass
print:
        li   $v0, 4
        syscall
        li   $v0, 10
        syscall
