li t0,5

inner_loop:
    call swap1
    call swap2
    call swap3
    call swap4
    call swap5
    
    addi t0, t0, -1
    beq t0, x0, exit
    j inner_loop
        
swap1:
    blt a0, a1, jump_back
    add t2, a0, x0
    mv a0,a1
    mv,a1,t2 
    j jump_back
    
swap2:
    blt a1, a2, jump_back
    add t2, a1, x0
    mv a1,a2
    mv,a2,t2 
    j jump_back

swap3:
    blt a2, a3, jump_back
    add t2, a2, x0
    mv a2,a3
    mv,a3,t2
    j jump_back

swap4:
    blt a3, a4, jump_back
    add t2, a3, x0
    mv a3,a4
    mv,a4,t2
    j jump_back

swap5:
    blt a4, a5, jump_back
    add t2, a4, x0
    mv a4,a5
    mv,a5,t2
    j jump_back

jump_back:
    ret
    
exit:
    nop