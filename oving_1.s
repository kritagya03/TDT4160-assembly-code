add t0, a0, a1
add t1, a2, a3
add t2, a4, a5

ble t0, t1, branch_1
ble t0, t2, branch_2
mv a0,t0
jal x0, exit

branch_1:
    ble t1, t2, branch_2
    mv a0,t1
    jal x0, exit
branch_2:
    mv a0,t2
    jal x0, exit

exit:
    nop