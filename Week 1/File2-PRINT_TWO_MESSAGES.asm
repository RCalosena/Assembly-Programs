TITLE PRINT TWO MESSAGES ; Project title
.MODEL SMALL ; Model of the program
.DATA ; Data to be stored in memory
MSG1 DB 'Message 1.$'
MSG2 DB 10,13,'Message 2.$' ; Obs: Carriage Return & Line Feed can be defined at the start of the message
.CODE ; Logic
MAIN PROC ; Main process
MOV AX,@DATA ; copy values in .DATA to AX
MOV DS,AX ; copy values in AX to DS
MOV AH,9 ; Func 09: read a string until you find "$""
LEA DX,MSG1 ; LEA = MOV OFFSET
INT 21h ; Interrupt process (tells the function to print the message)
; Same for message 2
MOV AH,9
LEA DX,MSG2
INT 21h
; End program
MOV AH,4Ch
INT 21h
MAIN ENDP
END MAIN