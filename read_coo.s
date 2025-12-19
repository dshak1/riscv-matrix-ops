.globl read_coo_matrix


.text
# ==============================================================================
# FUNCTION: Allocates memory and reads in a binary file as a matrix of integers
#   If any file operation fails or doesn't read the proper number of bytes,
#   exit the program with exit code 1.
# FILE FORMAT: COO
#   The first 12 bytes are three 4 byte ints representing the # of rows and columns and # of nnzs
#   in the matrix. Every 4 bytes afterwards is an element of the matrix in
#   row-major order.
# Arguments:
#   a0 is the pointer to string representing the filename
# Returns:
#   a0 is the pointer to the matrix in memory
#   a1 is a pointer to an integer, we will set it to the number of rows
#   a2 is a pointer to an integer, we will set it to the number of columns
#   a3 is a pointer to an integer, we will set it to number of nnzs.
# ==============================================================================
read_coo_matrix:
    # prologue
  addi sp sp -36
    sw ra, 0(sp)
    sw s0, 4(sp)
    sw s1, 8(sp)
    sw s2, 12(sp)
    sw s3, 16(sp)
    sw s4, 20(sp)
    sw s5, 24(sp)
    sw s6, 28(sp)
    sw s7, 32(sp)
    
    # Open file
    mv a1, a0          # Prepare filename for fopen
    li a2, 0           # Read mode
    jal fopen
    mv s0, a0          # Save file descriptor

    # Check for file error
    mv a1, a0
    jal ferror
    bne a0, zero, eof_or_error

    # Allocate space for dimensions (3 integers: rows, cols, nnzs)
    li a0, 12
    jal malloc
    mv s1, a0          # Save pointer to dimensions buffer

    # Read all dimensions at once (12 bytes)
    mv a1, s0          # File descriptor
    mv a2, s1          # Buffer for dimensions
    li a3, 12          # Read 12 bytes (3 integers)
    jal fread
    li t0, 12
    bne a0, t0, eof_or_error

    # Save dimensions
    lw s3, 0(s1)       # s3 = rows
    lw s4, 4(s1)       # s4 = cols
    lw s5, 8(s1)       # s5 = nnzs

    # Free dimensions buffer
    mv a0, s1
    jal free

    # Calculate matrix size (nnz * 12 bytes per entry)
    li t0, 12
    mul a0, s5, t0     # Size = nnz * 12
    
    # Allocate matrix memory
    jal malloc
    mv s7, a0          # Save matrix pointer

    # Read matrix data
    mv a1, s0          # File descriptor
    mv a2, s7          # Matrix buffer
    li t0, 12
    mul a3, s5, t0     # Bytes to read = nnz * 12
    jal fread
    
    # Check read size
    li t0, 12
    mul t1, s5, t0     # Expected bytes = nnz * 12
    bne a0, t1, eof_or_error

    # Close file
    mv a1, s0
    jal fclose

    # Allocate space for return values (pointers to integers)
    li a0, 4
    jal malloc
    mv s6, a0          # s6 = pointer to rows
    
    li a0, 4
    jal malloc
    mv s2, a0          # s2 = pointer to cols
    
    li a0, 4
    jal malloc
    mv s1, a0          # s1 = pointer to nnzs
    
    # Store values in allocated memory
    sw s3, 0(s6)       # Store rows
    sw s4, 0(s2)       # Store cols
    sw s5, 0(s1)       # Store nnzs
    
    # Set return values
    mv a0, s7          # Return matrix pointer
    mv a1, s6          # Return pointer to rows
    mv a2, s2          # Return pointer to columns
    mv a3, s1          # Return pointer to nnzs

    # Epilogue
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

    ret

eof_or_error:
    li a1, 1
    jal exit2
