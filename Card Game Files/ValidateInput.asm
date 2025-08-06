##### VALIDATEINPUT.ASM ##### 
.data
invalid_input_msg: .asciiz "Invalid input.\nPlease select a valid card (1-16) that has not already been selected or matched: "

.text
.globl check_index

check_index:
    # $a0: user input
validate_input:
    move $v0, $a0 
    # check if the input is in range (0-15)
    li $t0, 0          
    li $t1, 15         
    blt $a0, $t0, invalid_input 	# if $a0 < 0, go to invalid_input
    bgt $a0, $t1, invalid_input 	# if $a0 > 15, go to invalid_input

    # check the corresponding status array element
    sll $t2, $a0, 2    
    la $t3, status    
    add $t3, $t3, $t2  
    lw $t4, 0($t3)     

    li $t5, 1
    li $t6, 2
    beq $t4, $t5, invalid_input 
    beq $t4, $t6, invalid_input

    # valid input
    jr $ra             # game continues

invalid_input:
    la $a0, invalid_input_msg
    li $v0, 4        
    syscall

    # prompt the user for input again
    li $v0, 5          
    syscall
    subu $a0, $v0, 1   # make index 0-based
    j validate_input  
