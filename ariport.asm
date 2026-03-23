.data
flights: .word 45, 60, 38, 72, 55, 68, 50
n: .word 7

.text
.globl main
main:
    la t0, flights
    lw t1, n
    li t2, 0        # sum
    li t3, 0        # i

# ---- SUM ----
sum_loop:
    beq t3, t1, sum_done
    lw t4, 0(t0)
    add t2, t2, t4
    addi t0, t0, 4
    addi t3, t3, 1
    j sum_loop

sum_done:
    div t5, t2, t1      # avg

# ---- RESET ----
    la t0, flights
    li t3, 0
    li t6, 0            # count below avg
    lw a1, 0(t0)        # min

loop2:
    beq t3, t1, print_results
    lw t4, 0(t0)

    blt t4, t5, inc_count
skip1:

    blt t4, a1, update_min
skip2:

    addi t0, t0, 4
    addi t3, t3, 1
    j loop2

inc_count:
    addi t6, t6, 1
    j skip1

update_min:
    mv a1, t4
    j skip2

# ---- PRINT OUTPUT ----
print_results:

    # total
    mv a0, t2
    li a7, 1
    ecall

    li a0, 10
    li a7, 11
    ecall

    # average
    mv a0, t5
    li a7, 1
    ecall

    li a0, 10
    li a7, 11
    ecall

    # count
    mv a0, t6
    li a7, 1
    ecall

    li a0, 10
    li a7, 11
    ecall

    # minimum
    mv a0, a1
    li a7, 1
    ecall

# exit
    li a7, 10
    ecall