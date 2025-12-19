.globl read_bin


.text
# ==============================================================================
# FUNCTION: Allocates memory and reads in a binary file as a matrix of integers
#   If any file operation fails or doesn't read the proper number of bytes,
#   exit the program with exit code 1.
# FILE FORMAT:
#   The first 8 bytes are two 4 byte ints representing the # of rows and columns
#   in the matrix. Every 4 bytes afterwards is an element of the matrix in
#   row-major order.
# Arguments:
#   a0 is the pointer to string representing the filename
# Returns:
#   a0 is the pointer to the matrix in memory
#   a1 is a pointer to an integer, we will set it to the number of rows
#   a2 is a pointer to an integer, we will set it to the number of columns
# ==============================================================================
read_bin:

    #do we nneed to spefcify file path
    

    #read matrix into memory


    #print out elements of vector






    # prologue
    # check file path
    # malloc row pointer
    # Malloc col pointer
    # Read number of cols
    # Read number of rows
    # Calculate bytes
    # Allocate space for matrix and read it.
    # Return value
    # Epilogue
    addi sp sp -32
    sw ra, 0(sp)
    sw s0, 4(sp)
    sw s1, 8(sp)
    sw s2, 12(sp)
    sw s3, 16(sp)
    sw s4, 20(sp)
    sw s5, 24(sp)
    sw s6, 28(sp)

    mv a1, a0 #bout to use fopen
    li a2, 0 #make a2 0 for read permissns
    jal fopen


    #file desc
    mv s0, a0 
    mv a1,a0 #set a1 to a0 to use ferror
    jal ferror
    bne a0,zero, eof_or_error #error handling if something is broken

    # malloc row pointer
    li a0, 4 #Prepare for malloc to get row pointers 
    jal malloc #a0 returns as the pointer to row
    mv s1, a0 #save pointer to rows

    # Read number of rows
    mv a1, s0 #Prepare to use fread a1 is file description
    mv a2, s1 #s1 is pointer to memory of rows
    li a3, 4 #Number of bytes to read
    jal fread

    lw s3, 0(s1) #Load number of rows
    
    # Malloc col pointer
    li a0, 4 #Prepare for malloc to get col Pointer
    jal malloc #a0 returns as the pointer to col
    mv s2, a0 #save pointer to cols    
    

    # Read number of cols
    mv a1, s0 #Prepare to use fread
    mv a2, s2 #s2 is pointer to memory of rows
    li a3, 4 #Number of bytes to read, after first invocation of fread fp moved 4 bytes, so now we are reading the 4 bytes of cols
    jal fread

    lw s4, 0(s2) #load number of cols

    # Calculate bytes
    
    mul s5, s3, s4 #Multiply the rows x cols to get total numbers in matrix
    slli s5, s5, 2 #Multiply by 4 for each integer to get the total amount of bytes 
    
    # Allocate space for matrix and read it.
    mv a0, s5
    jal malloc
    mv s6, a0 #Pointer to memory of matrix
    
    #Read Matrix to Ensure correct values
    mv a1, s0
    mv a2, s6
    mv a3, s5
    jal fread
    
    # Check if we read the expected number of bytes
    bne a0, s5, eof_or_error

    #Close file
    mv a1, s0
    jal fclose
    
    # Return value - return pointers, not values
    mv a0, s6      # pointer to matrix
    mv a1, s1      # pointer to rows (not the value)
    mv a2, s2      # pointer to cols (not the value)

    # Epilogue
    lw ra, 0(sp)
    lw s0, 4(sp)
    lw s1, 8(sp)
    lw s2, 12(sp)
    lw s3, 16(sp)
    lw s4, 20(sp)
    lw s5, 24(sp)
    lw s6, 28(sp)
    addi sp sp 32
    

    
    ret

eof_or_error:
    li a1 1
    jal exit2
