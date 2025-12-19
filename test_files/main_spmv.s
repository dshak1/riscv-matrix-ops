.import ../read_bin.s
.import ../read_coo.s
.import ../spmv.s
.import ../utils.s

.data
msg: .asciiz "\n**Step result = spmv(matrix, input)**\n"  # Added leading \n
output: .word 0 0 0 0

.globl main

.text
main:
    # =====================================
    # COMMAND LINE ARGUMENTS
    # =====================================
    # Args:
    #   a0: int argc
    #   a1: char** argv
    #   
    # Usage:
    #   main.s <VECTOR_PATH> <MATRIX_COO_PATH>
    
    # Exit if incorrect number of command line args
    li t0, 3
    bne t0, a0, eof_or_error

    # Prologue - add this
    addi sp, sp, -36
    sw ra, 0(sp)
    sw s0, 4(sp)
    sw s1, 8(sp)
    sw s2, 12(sp)
    sw s3, 16(sp)
    sw s4, 20(sp)
    sw s5, 24(sp)
    sw s6, 28(sp)
    sw s7, 32(sp)

    # Save argv
    mv s0, a1

    # =====================================
    # LOAD Vector
    # =====================================
    # Read vector file
    lw a0, 4(s0)       # argv[1] = vector path
    jal read_bin
    # Save vector data and dimensions
    mv s1, a0          # vector data pointer
    mv s2, a1          # pointer to vector rows
    mv s3, a2          # pointer to vector cols
    
    # Load actual values from pointers
    lw t0, 0(s2)       # Load vector rows
    lw t1, 0(s3)       # Load vector cols
    
    # Store in s registers for later use
    mv s2, t0          # s2 = vector rows
    mv s3, t1          # s3 = vector cols

    # =====================================
    # LOAD COO Matrix
    # =====================================
    # Read matrix file
    lw a0, 8(s0)       # argv[2] = matrix path
    jal read_coo_matrix
    # Save matrix data and dimensions
    mv s4, a0          # matrix pointer
    mv s5, a1          # pointer to matrix rows
    mv s6, a2          # pointer to matrix cols
    mv s7, a3          # pointer to nnz
    
    # Load actual values from pointers
    lw t0, 0(s5)       # Load matrix rows
    lw t1, 0(s6)       # Load matrix cols
    lw t2, 0(s7)       # Load nnz
    
    # Store in s registers for later use
    mv s5, t0          # s5 = matrix rows
    mv s6, t1          # s6 = matrix cols
    mv s7, t2          # s7 = nnz

    # =====================================
    # RUN SPMV
    # =====================================
    mv a0, s4          # matrix pointer
    mv a1, s5          # matrix rows
    mv a2, s6          # matrix cols
    mv a3, s1          # vector pointer  # Fixed: changed from a1 to a3
    mv a4, s2          # vector rows
    li a5, 1           # vector cols (hardcoded to 1)
    la a6, output      # result pointer
    mv a7, s7          # nnz
    

    jal spmv

    la a1, msg
    jal print_str

    # Print result matrix
    la a0, output      # Load output array pointer
    mv a1, s5          # Load number of rows
    li a2, 1           # Number of columns is 1
    jal print_int_array

    # Print newline
    li	a1, '\n' 
    jal print_char

    # Epilogue - add this before exit
    lw ra, 0(sp)
    lw s0, 4(sp)
    lw s1, 8(sp)
    lw s2, 12(sp)
    lw s3, 16(sp)
    lw s4, 20(sp)
    lw s5, 24(sp)
    lw s6, 28(sp)
    lw s7, 32(sp)
    addi sp, sp, 36

    # Exit program
    li a0, 10
    ecall

eof_or_error:
    li a1, 1
    jal exit2