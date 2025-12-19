.globl spmv

# Implementation
# for r = 0 to nrow {
#   int tmp = 0
#   result[r] = 0
# }
# while(i < nnz) {
#   result[coo[i].row] += coo[i].val * x[coo[i].col]
#   i++;
# }


.text
# =======================================================
# FUNCTION: Sparse Matrix Vector Multiplication
# 	result = spmv(m, v). 
#    m is a sparse matrix in COO format.
#    v is a dense vector
#   If the dimensions don't match, exit with exit code 2
# Arguments:
# a0 is the pointer to the start of coo m
# a1 is the # of rows (height) of coo m
# a2 is the # of columns (width) of coo
# a3 is the pointer to the start of v
# a4 is the # of rows (height) of v
# a5 is the # of columns (width) of v
# a6 is the pointer to the the start of result
# a7 is number of non zeros in coo m
# Returns:
#	None, sets d = matmul(m0, m1)
# =======================================================

spmv:

    # Error if mismatched dimensions
    
   bne a2, a4, eof_or_error
    
    # Prologue
    addi sp sp -28
    sw ra, 0(sp)
    sw s0, 4(sp)
    sw s1, 8(sp)
    sw s2, 12(sp)
    sw s3, 16(sp)
    sw s4, 20(sp)
    sw s5, 24(sp)

    #Save Arguments
    
    #start of coo
    mv s0 a0
    
    #start of v
    mv s1 a3
    
    #start of result
    mv s2 a6

    #Set loop index
    li t0, 0

# Initialize result to 0. s5
Implementation:
    beq t0, a1, Reset
    sw x0, 0(s2) #temp int = 0 and result[r] = 0 
    addi s2, s2, 4 #move integer
    addi t0, t0, 1
    j Implementation
    

Reset:
# Calculate end ptr of m

    #Reset s2, to a6
    mv s2, a6

    #Set loop index
    li t0, 0

inner_loop_start_spmv:
    beq t0, a7, outer_loop_end_spmv
    
    # load coo[i].row
    lw s3 , 0(s0)

    # load coo[i].col
    lw s4 , 4(s0)
    
    # load coo[i].val
    lw s5 , 8(s0) #keeps track of the value in the COO
    
    # load v[coo[i].col]
    slli t1, s4, 2
    add t1, s1, t1

    lw s4, 0(t1)
    
    # coo[i].val * v[coo[i].col]
    mul s4, s4, s5

    
    # Calculate result[row] address
    slli t1, s3, 2   # t1 = row * 4
    add t1, s2, t1   # t1 = result + (row * 4)
    
    # Update result[row]
    lw t2, 0(t1)     # Load current value
    add t2, t2, s4   # Add new value
    sw t2, 0(t1)     # Store back

    addi s0, s0, 12
    addi t0, t0, 1
    j inner_loop_start_spmv


outer_loop_end_spmv:

    lw ra, 0(sp)
    lw s0, 4(sp)
    lw s1, 8(sp)
    lw s2, 12(sp)
    lw s3, 16(sp)
    lw s4, 20(sp)
    lw s5, 24(sp)
    addi sp sp 28

    ret


eof_or_error:
    li a1 1
    jal exit2
