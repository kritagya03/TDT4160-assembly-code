add t0, x0, a0

loop:
    addi t0, t0, -1
    rem t1, a0, t0
    beq t1, x0, found
    jal x0, loop

found:
    add t1, a0, x0
    add a0, t0, x0
    

add t0, t1, x0

square:
    addi t0, t0, -1
    mul t2, t0, t0
    beq t2, t1, found_2
    beq t0, x0, not_found
    jal x0, square
    
found_2:
    addi a1, x0, 1 
    jal x0, exit
    
not_found:
    add a1, x0, x0
    
exit:
    nop