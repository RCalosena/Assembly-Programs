TITLE DEBUG STUDY

; This file was used to learn how to debug
; right-clicking the program and choosing 'debug ASM code' brings up the menu
; pressing F7 shows what changes on the table on every line of code
; values were saved in the spreadsheet: "File2-TABLE"

.MODEL SMALL
.DATA
    MSG DB 'HEY',13,10,'$'
.CODE
MAIN PROC
    MOV AX,@DATA
    MOV DS,AX

    MOV AH,09
    MOV DX, OFFSET MSG
    INT 21h

    MOV AH,4Ch
    INT 21h
MAIN ENDP
END MAIN

