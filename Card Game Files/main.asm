#########################################################################################################
# Program: Card Game Files
# Written by: Reem Husein and Alishba Jafri
# NetID: RXH220041	ARJ220005
# Class Section: CS 2340.004 - Dr. Nhut Nguyen
# Date: 11/19/2024
# Description: This program replicates the multiply easy card matching game, called concentration.
#              ( Here is the link to the game: https://www.mathsisfun.com/games/math-match-game.html )
#              The user is prompted to select a card that has either an integer or an expression hidden 
#		under the card. After the card is revealed, the user is prompted to select a matchign card
#		from their memory that contains the same result as their precious selection. Once all the 
#		cards have been matched, the user wins the game.   
#########################################################################################################
##### MAIN.ASM ##### 
.data
newline: .asciiz "\n"          # make jal newline subroutine

.text
.globl main, game_end

main:
    jal print_welcome_rules
    
    jal play_intro_sound

game_loop:
    jal display_board
    
    jal print_prompt1
    
    #get input 1
    li $v0, 5
    syscall
    subu $a0, $v0, 1		# subtract 1 from input and save to $a0 (to use for change status)
    
    jal check_index
    
    move $s0, $v0       	# save the input-1 in $s0 to be used for check_match     
    
    move $a0, $s0		# put into argument register to pass to change_status
    
    jal change_status
    
    jal print_newline
    
    jal play_flip_sound
    
    jal display_board
    
    jal print_prompt2
    
    # get input 2
    li $v0, 5
    syscall
    subu $a0, $v0, 1 		# subtract 1 from input and save to $a0 to use for change status 
    
    jal check_index
    
    move $s1, $v0       	# save the input-1 in $s1 to be used for check_match     
    
    move $a0, $s1		# put into argument register to pass to change_status
    
    jal change_status
    
    jal print_newline
    
    jal play_flip_sound
    
    jal display_board
    
    jal print_newline
    
    move $a0, $s0       # load the 1st input - 1 ($s0) into $a0
    move $a1, $s1       # load the 2nd input - 1 ($s1) into $a1
    jal check_match
   
    jal check_win
   
    li $v0, 32		# pause for 1.5 seconds
    li $a0, 1500
    syscall
   
    jal shift_console
   
    j game_loop
  
print_newline:
    la $a0, newline
    li $v0, 4
    syscall
    jr $ra
    
game_end:
    jal display_board
    jal print_flowers
    li $v0, 10
    syscall
    
    
    
    
    
    
    
