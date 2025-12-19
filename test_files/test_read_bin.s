.import ../read_bin.s
.import ../utils.s

.data
file_path: .asciiz "./test_files/test_input.bin"

.text
main:
    # Read matrix into memory
    la a0, file_path
    jal read_bin
    #after invoking read_bin 

    mv s0, a0
    mv s1, a1
    mv s2, a2
    
    # Load the actual values from the pointers
    lw t0, 0(s1)  # Load number of rows
    lw t1, 0(s2)  # Load number of columns
    
    mv a0, s0     # pointer to matrix
    mv a1, t0     # number of rows
    mv a2, t1     # number of columns

    jal print_int_array


    # Print out elements of matrix


    # Terminate the program
    addi a0, x0, 10
    ecall