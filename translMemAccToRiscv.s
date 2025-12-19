# so basically, we want to 
#translate *(i + i*size) into riscv but how? 

We have the vector int *a with 3 elements.

If the stride is 1, then our vector elements are *(a), *(a + 1), and *(a + 2),
 in other words a[0], a[1], and a[2].
However, if our stride is 4, then our elements are at 
*(a), *(a + 4), and *(a + 8) or in other words a[0], a[4], and a[8].
To summarize in C code, to access the ith element
 of a vector int *a with stride s, we use *(a + i * s), or a[i * s].
 We leave it up to you to translate this memory access into RISC-V.




#say we want to loop through and take out the first element out of every subarray
#ie access the first element of every row
# to do this access element then iterate index by a stride eequal to row size

# Initialize loop counter i = 0
addi t0, x0, 0        # t0 = 0 (using x0 as source, 0 as immediate)
# Alternative: addi t0, zero, 0  # same thing, 'zero' is alias for x0

# Assume we have:
# - a0 = base address of array
# - a1 = stride (row size) 
# - a2 = number of rows to process

loop:
    # Calculate address: a0 + t0 * a1
    mul t1, t0, a1     # t1 = i * stride
    add t2, a0, t1     # t2 = base + (i * stride)
    
    # Load the element at this address
    lw t3, 0(t2)       # t3 = *(a0 + i * stride)
    
    # Do something with t3 (the loaded element)
    # ... your processing here ...
    
    # Increment loop counter
    addi t0, t0, 1     # i = i + 1
    
    # Check if we should continue looping
    blt t0, a2, loop   # if i < num_rows, go back to loop
    
# Loop end - execution continues here
    
