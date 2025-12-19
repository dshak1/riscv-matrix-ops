.import ../read_coo.s
.import ../utils.s

.data
file_path: .asciiz "./test_files/test_input.coo"
# file_path0: .asciiz "../simple1_m0.bin"

# Registers used, Registers written.
.text
main:
    # Read matrix into memory
    la a0, file_path
    jal read_coo_matrix

    # Save return values
    mv s0, a0      # matrix pointer
    mv s1, a1      # pointer to number of rows
    mv s2, a2      # pointer to number of columns
    mv s3, a3      # pointer to number of nnzs
    
    # Load actual values from pointers
    lw t0, 0(s1)   # Load number of rows
    lw t1, 0(s2)   # Load number of columns
    lw t2, 0(s3)   # Load number of nnzs
    
    # Store actual values for later use
    mv s1, t0      # s1 = number of rows
    mv s2, t1      # s2 = number of columns
    mv s3, t2      # s3 = number of nnzs
    
    # Print COO matrix
    mv a0, s0      # matrix pointer
    mv a1, s3      # nnz count
    jal print_coo_array

    # Terminate the program
    addi a0, x0, 10
    ecall



#Finally, note that RISC-V only allows for a0 and a1 to be return registers, and our function needs to return four values: The pointer to the matrix in memory, the number of rows, and the number of columns, number of non-zeros.

