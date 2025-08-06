##### PROMPTSANDGRAPHICS.ASM ##### 
.data
greeting: .asciiz "Let's Play the Multiplication Matching Game!\n\n"
rules: .asciiz "The Rules:\n1. Select a card between 1 and 16, counting horizontally from left to right.\n2. Then select another card to find a match to the first card selected.\n3. Cards can either match integer to integer, integer to expression, \n   or expression to expression that result in the same value.\n4. The cards will stay flipped if they are matched.\n5. Once all the cards are matched, you win!\n\n"
prompt_select_card1: .asciiz "Please select a card (1-16): "
prompt_select_card2: .asciiz "Please select another card (1-16): "

top: .asciiz    "( \\ _ / )     /\\___/\\     ( \\ _ / )    /\\___/\\ \n"
middle: .asciiz "( ^ _ ^ )    ( =^.^= )    ( ^ _ ^ )   ( =^.^= )\n"
bottom: .asciiz "c(\")(\")      (\")(\")_/     c(\")(\")     (\")(\")_/ \n\n"

flowers1: .asciiz "\n\n                    _\n                  _(_)_                          wWWWw   _\n      @@@@       (_)@(_)   vVVVv     _     @@@@  (___) _(_)_\n"
flowers2: .asciiz "     @@()@@ wWWWw  (_)\\    (___)   _(_)_  @@()@@   Y  (_)@(_)\n      @@@@  (___)     `|/    Y    (_)@(_)  @@@@   \\|/   (_)\\ \n       /      Y       \\|    \\|/    /(_)    \\|      |/      |\n"
flowers3: .asciiz "    \\ |     \\ |/       | / \\ | /  \\|/       |/    \\|      \\|/\n    \\\\|//   \\\\|///  \\\\\\|//\\\\\\|/// \\|///  \\\\\\|//  \\\\|//  \\\\\\|// \n^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n\n"



newline: .asciiz "\n"          # make jal newline subroutine

.text
.globl print_welcome_rules, print_prompt1, print_prompt2, shift_console, print_flowers

print_welcome_rules:
    la $a0, greeting
    li $v0, 4             
    syscall
    
    j print_animals
    
return_from_animals:
    la $a0, rules
    li $v0, 4             
    syscall
    
    jr $ra
    
print_animals:
    la $a0, top
    li $v0, 4
    syscall
    
    la $a0, middle
    li $v0, 4
    syscall
    
    la $a0, bottom
    li $v0, 4
    syscall
    
    j return_from_animals

print_prompt1:
    la $a0, prompt_select_card1
    li $v0, 4             
    syscall
    
    jr $ra

print_prompt2:
    la $a0, prompt_select_card2
    li $v0, 4            
    syscall
    
    jr $ra
    
shift_console:
    # clear the board so the user doesn't see previous input to make game challenging
    li $t0, 24		# initialize counter

newline_loop:
    beqz $t0, leave_loop
    la $a0, newline
    li $v0, 4		
    syscall
    addiu $t0, $t0, -1   
    j newline_loop

leave_loop:
    jr $ra
    
print_flowers:
    la $a0, flowers1
    li $v0, 4
    syscall
    
    la $a0, flowers2
    li $v0, 4
    syscall
    
    la $a0, flowers3
    li $v0, 4
    syscall
    
    jr $ra

    


