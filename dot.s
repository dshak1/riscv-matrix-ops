.globl dot

.text
# =======================================================
# FUNCTION: Dot product of 2 int vectors
# Arguments:
#   a0 is the pointer to the start of v0
#   a1 is the pointer to the start of v1
#   a2 is the length of the vectors
#   a3 is the stride for v0
#   a4 is the stride for v1
# Returns:
#   a0 is the dot product of v0 and v1
# =======================================================
dot:
    # Prologue
    addi sp, sp, -36
    sw ra, 0(sp)
    sw s0, 4(sp)
    sw s1, 8(sp)
    sw s2, 12(sp)
    sw s3, 16(sp)
    sw s4, 20(sp)
    sw s5, 24(sp)
    sw s6, 28(sp)

    #save incoming args into s regs so they don't get clobbered
    mv s0, a0
    mv s1, a1
    mv s2, a2
    li a0, 0 #set accumulation to 0

    #define strides
    mv s3, a3
    slli s3, s3, 2
    mv s4, a4
    slli s4, s4, 2
    li s5, 0 #def loop idx





loop_start:
    beq s5, s2, loop_end

loop_body:
    lw s6, 0(s0)
    add s0, s0, s3
    lw s7, 0(s1)
    add s1, s1, s4
    mul s6,s6,s7
    add a0, a0, s6
    addi s5, s5, 1
    j loop_start

loop_end:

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
