TITLE READ KEYBOARD
.MODEL SMALL
.CODE
MAIN PROC
MOV AH,2 ; Function 2, writes a character
MOV DL,'?' ; Move the character ("?") to DL
INT 21h ; Interrupt Function to print the character
MOV AH,1 ; Function 1: Get keyboard input and save it in AL
INT 21h ; Save
MOV BL,AL ; copy the character read to BL
; Print the character: Line Feed (move cursor to next line)
MOV AH,2 ; print character
MOV DL,10 ; id for the character Line Feed is 10
INT 21h ; print
; Print character: Carriage Return (move cursor to the left edge)
MOV AH,2
MOV DL,13 ; id for the character Carriage Return is 13
INT 21h

; Print the character in BL ('?')
MOV AH,2
MOV DL,BL
INT 21h

; END PROGRAM
MOV AH,4Ch
INT 21h
MAIN ENDP
END MAIN