.globl sdot

.text
# =======================================================
# FUNCTION: Dot product of 1 sparse vectors and 1 dense vector
# Arguments:
#   a0 is the pointer to the start of v0 (sparse, coo format)
#   a1 is the pointer to the start of v1 (dense)
#   a2 is the number of non-zeros in vector v0
# Returns:
#   a0 is the sparse dot product of v0 and v1
# =======================================================
#
# struct coo {
#   int row;
#   int index;
#   int val;
# };   
# Since these are vectors row = 0 always for v0.
#for (int i = 0 i < nnz; i++) {
#    sum = sum + v0[i].value * v1[coo[i].index];
# }
sdot:
    # Prologue
    addi sp sp -32
    sw ra, 0 (sp)    
    sw s0, 4 (sp)    
    sw s1, 8 (sp)    
    sw s2, 12 (sp)    
    sw s3, 16 (sp)    
    sw s4, 20 (sp)    
    sw s5, 24 (sp)    
    sw s6, 28 (sp)    
    
    # Save arguments
    mv s0 a0 #pointer to the start of v0 (sparse, coo format)
    mv s1 a1 #the pointer to the start of v1 (dense)
    mv s2 a2 #the number of non-zeros in vector v0
    
    
    # Set loop index
    li s3, 0
    
    # Set accumulation to 0
    li a0, 0


loop_start:
    # Check outer loop condition
    beq s3, s2, loop_end

loop_body:
    # load v0[i].value. The actual value is located at offset  from start of coo entry
    
    lw s4 , 8(s0) #keeps track of the value in the COO
    
    # What is the index of the coo element?
    
    lw s5, 4(s0) #keep track of the column 
    slli s5, s5, 2    #multiply value in s5 by 4 to get the offset for value for s1
    
    # Lookup corresponding index in dense vector
    # Load v1[coo[i].index]
    

    add s5, s5, s1
    lw s6, 0(s5) #value in v1
    
    
    # Multiply and accumulate
    mul s4, s4, s6    #multiply
    
    # Bump ptr to coo entry
    addi s0, s0, 12     #increment s0 by stride

    add a0, a0, s4    #accumalate
    
    # Increment loop index
    addi s3, s3, 1
    j loop_start

loop_end:

    # Epilogue
    lw ra, 0 (sp)    
    lw s0, 4 (sp)    
    lw s1, 8 (sp)    
    lw s2, 12 (sp)    
    lw s3, 16 (sp)    
    lw s4, 20 (sp)    
    lw s5, 24 (sp)    
    lw s6, 28 (sp)    
    addi sp sp 32


    ret
