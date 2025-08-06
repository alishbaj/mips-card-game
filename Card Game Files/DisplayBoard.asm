##### DISPLAYBOARD.ASM ##### 
.data

# status array key:     0 - card hidden     1 - card chosen/not matched     2 - card chosen/matched
.extern status 64

# array of displayed values
cards: .word c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11, c12, c13, c14, c15, c16
c1: .asciiz " 3x4"
c2: .asciiz " 5x2"
c3: .asciiz " 4x2"
c4: .asciiz " 15 "
c5: .asciiz "  8 "
c6: .asciiz " 25 "
c7: .asciiz " 2x4"
c8: .asciiz " 4x4"
c9: .asciiz " 10 "
c10: .asciiz "  4 "
c11: .asciiz " 12 "
c12: .asciiz "  8 "
c13: .asciiz " 5x3"
c14: .asciiz " 16 "
c15: .asciiz " 5x5"
c16: .asciiz " 2x2"

.align 4

# all arrays in this program will be of size 16
array_size: .word 16

boarder: .asciiz "o----o----o----o----o\n" # row separator
column_space: .asciiz "|" # vertical bar with space for columns
end_row: .asciiz "|\n" # end of a row
hidden: .asciiz "  ? " # hidden card character
newline: .asciiz "\n" # make jal newline subroutine

.text
.globl display_board

# display is called from main
display_board:
    # load the array size
    la $t2, status       
    la $t3, cards        
    lw $t4, array_size   

    li $t0, 0        
    
    la $a0, newline
    li $v0, 4
    syscall
    # print top of the board
    la $a0, boarder
    li $v0, 4            
    syscall

display_loop:
    beq $t0, $t4, display_end 	# if index == size, exit loop

    # print column separator
    la $a0, column_space
    li $v0, 4
    syscall

    # get status value
    lw $t5, 0($t2)       
    beqz $t5, display_hidden 

    # display corresponding card
    lw $t6, 0($t3)        
    move $a0, $t6
    li $v0, 4            
    syscall
    j display_continue

display_hidden:
    # print hidden character
    la $a0, hidden
    li $v0, 4             
    syscall

display_continue:
    # go to the next element
    addiu $t2, $t2, 4     
    addiu $t3, $t3, 4     
    addiu $t0, $t0, 1    

    # check if end of row
    rem $t7, $t0, 4       	# t7 = index % 4
    bnez $t7, display_loop 	# if not end of row, continue loop

    # print end of row and border
    la $a0, end_row
    li $v0, 4
    syscall

    la $a0, boarder
    li $v0, 4
    syscall

    j display_loop

display_end:
    # finish the display
    la $a0, newline
    li $v0, 4
    syscall

    jr $ra               	# return to main
