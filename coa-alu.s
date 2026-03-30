# Project: Analysis of ALU Operations in RISC-V
# Goal: Demonstrate Arithmetic, Logical, and Memory-Address ALU functions
# Target: Ripes Simulator (RV32I)


.data
    val1: .word 0x12       # 18 in decimal
    val2: .word 0x05       # 5 in decimal
    msg:  .string "\nALU Operation Complete. Check Registers."


.text
.globl main


main:
    # --- 1. ARITHMETIC OPERATIONS ---
    li t0, 10              # t0 = 10
    li t1, 20              # t1 = 20


    add t2, t0, t1         # ALU performs: 10 + 20 = 30 (0x1E)
    sub t3, t1, t0         # ALU performs: 20 - 10 = 10 (0x0A)


    # --- 2. LOGICAL OPERATIONS ---
    li t4, 0xF0F0          # Binary: 1111 0000 1111 0000
    li t5, 0x0F0F          # Binary: 0000 1111 0000 1111


    and t6, t4, t5         # ALU performs BITWISE AND (Result = 0)
    or  s0, t4, t5         # ALU performs BITWISE OR  (Result = 0xFFFF)
    xor s1, t0, t0         # ALU performs XOR (Self XOR = 0, clears register)


    # --- 3. ADDRESS CALCULATION (ALU in Memory Stage) ---
    la  s2, val1           # Load address of val1 into s2
    lw  s3, 0(s2)          # ALU calculates (s2 + 0) to fetch 0x12 from memory
    lw  s4, 4(s2)          # ALU calculates (s2 + 4) to fetch val2 (0x05)


    add s5, s3, s4         # Final ALU addition: 18 + 5 = 23 (0x17)


    # --- 4. CONSOLE OUTPUT (System Calls) ---
    la a0, msg             # Load address of the string
    li a7, 4               # Environment call for print_string
    ecall


    # Exit Program
    li a7, 10              # Environment call for exit
    ecall


