TITLE PRINT HELLO ; Project Title

; PRINTS "HELLO WORLD" AND "THANKS" ON SEPARATE LINES

.MODEL SMALL ; Model of the program
.DATA ; Data to store in memory
 ; 13 = Carriage Return (move cursor to the left side)
 ; 10 = Line Feed (move cursor down)
 ; 13,10 = Press Enter
 MSG1 DB 'HELLO WORLD',13,10,'$' ; MSG1 is an id for the message
 MSG2 DB 'THANKS',13,10,'$' ; MSG2 = id for the second message
.CODE ; Logic starts here
 MAIN PROC ; Main Process
    MOV AX,@DATA ; Move(copy) the data in the address @DATA(.DATA) to the AX Register
    MOV DS,AX ; Initialize DS with ".DATA" as the main address

    MOV AH,09h ; FUNC 09: PRINT STRING ON POSITION: "DX" UNTIL IT FINDS THE SYMBOL "$"
    MOV DX, OFFSET MSG1 ; START OF STRING
    INT 21h ; PRINT THE STRING

    ; DO THE SAME FOR MSG2
    MOV AH,09h
    MOV DX, OFFSET MSG2
    INT 21h

    ; END PROCESS
    MOV AH,4Ch
    INT 21h
 MAIN ENDP
END MAIN

