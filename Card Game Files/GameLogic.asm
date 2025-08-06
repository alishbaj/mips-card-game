##### GAMELOGIC.ASM ##### 
.data
answerkey: .word 12, 10, 8, 15, 8, 25, 8, 16, 10, 4, 12, 8, 15, 16, 25, 4
win_msg: .asciiz "CONGRATS!! YOU WON!!\n"
match_msg: .asciiz "You got a match ;)\n"
not_match_msg: .asciiz "Not a match :(\n"

.text
.globl change_status, check_match, check_win

change_status:
    # $a0: the array index passed
    # status array key: 1 - selected     2 - already matched
    sll $t0, $a0, 2		# multiply index by 4 (word size)
    la $t1, status	   
    add $t1, $t1, $t0		# calculate address of status[index]
    li $t2, 1		   
    sw $t2, 0($t1)        

    jr $ra

check_match:
    # $a0: First card index (0-based)
    # $a1: Second card index (0-based)

    # load the first value from answerkey
    sll $t0, $a0, 2        
    la $t1, answerkey      
    add $t1, $t1, $t0      
    lw $t2, 0($t1)         

    # load the second value from answerkey
    sll $t0, $a1, 2        
    la $t1, answerkey      
    add $t1, $t1, $t0      
    lw $t3, 0($t1)         

    # compare the two values
    bne $t2, $t3, not_matched 

    # if matched, update status array to 2 for both indices
    sll $t0, $a0, 2     
    la $t1, status     
    add $t1, $t1, $t0      
    li $t2, 2              
    sw $t2, 0($t1)         

    sll $t0, $a1, 2     
    la $t1, status     
    add $t1, $t1, $t0    
    sw $t2, 0($t1)      

    jr $ra              

not_matched:
    # if not matched, update status array to 0 for both indices
    sll $t0, $a0, 2      
    la $t1, status       
    add $t1, $t1, $t0     
    li $t2, 0              
    sw $t2, 0($t1)         

    sll $t0, $a1, 2   
    la $t1, status        
    add $t1, $t1, $t0     
    sw $t2, 0($t1)      

    jr $ra              
    
check_win:
    # initialize the base address and array size
    la $t0, status      
    li $t1, 16         
    li $t2, 2           

check_loop:
    beqz $t1, win		# if all elements are checked, branch to win
    lw $t3, 0($t0)       
    bne $t3, $t2, not_win 	# if element is not 2, branch to not_win
    addiu $t0, $t0, 4    
    addiu $t1, $t1, -1   
    j check_loop         

win:
    la $a0, win_msg
    li $v0, 4			
    syscall
    jal game_end		
    jr $ra               	

not_win:
    jr $ra               	# game continues
   
