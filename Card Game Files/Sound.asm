##### SOUND.ASM ##### 
.data 
pitch: .byte 40 	
duration: .byte 10
instrument: .byte 115
volume: .byte 100

.text
.globl play_intro_sound, play_flip_sound

play_flip_sound:
    # plays when a card is selected
    li $v0, 31 
    li $t0, 100
    li $t1, 200 
    li $t2, 58
    li $t3, 400 
    move $a0, $t0 
    move $a1, $t1 
    move $a2, $t2
    move $a3, $t3 
    syscall
    jr $ra

play_intro_sound:  
    # plays the sound at the beginning of the game   
    li $v0, 31 
    la $t0, pitch
    la $t1, duration 
    la $t2, instrument
    la $t3, volume 
    move $a0, $t0 
    move $a1, $t1 
    move $a2, $t2
    move $a3, $t3 
    syscall
    
    jr $ra 
