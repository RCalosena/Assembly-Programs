TITLE INCREASE EXCLAMATIONS ; Project Title
.MODEL SMALL ; CODE MODEL
.STACK 100H ; Create Stack Segment With 256 bytes (100Hex)

.DATA ; Everything in here gets stored in memory
    MSG1 DB 'HELLO WORLD$' ; Store 'HELLO WORLD' message in memory ('$' will be used to indicate where to stop reading the String)
.CODE ; Logic starts
MAIN PROC ; Main process (Main code segment)
    MOV AX,@DATA ; Move Variable in the address (DATA) to AX (CPU Register 16-bit accumulator (Registers: small memory locations in the CPU for variables))
    MOV DS,AX ; Move AX to DS (Data Segment Register (Basically, where in memory you will access variables))

    MOV CX,5 ; Move the value into Count Register (Register the number 5)
    MOV SI,0 ; Source Index Register (Register the number 0)

PRINT_LOOP: ; Where LOOP jumps to when CX = 0 (Basically, this whole rest of the script will loop 5 times bc CX = 5 and LOOP decreases it by 1 and returns to the beginning until CX = 0)
    ; Print HELLO WORLD
    MOV AH,09h ; Run Function 9 (Print String on position, DX, Until it finds '$')
    MOV DX,OFFSET MSG1 ; Start of String
    INT 21h ; Print (Interrupts the previous logic so it can print)

    ; if SI == 0, Skip the addition of exclamation marks
    CMP SI,0 ; Compare SI (Source Index) with 0
    JZ SKIP_EXCLAMATION ; Jump if Zero: Jumps to line: "SKIP_EXCLAMATION" if SI = 0

    ; Loop for the Exclamation marks: I set the value of SI to BX, which will let me have a counter of exclamations
    ; When the loop reaches its end, it can decrease BX by 1 and repeat until BX is equal to 0, but also keep the value of SI, 
    ; so the exclamations can still increase per-line on the terminal. 
    ; In summary, BX defines how many times '!' is printed, and the amount of times is equal to SI which goes up over time
    MOV BX,SI ; Move SI to BX (Base register: I'm using it to have a separate storage for SI)
    PRINT_EXCLAMATIONS: ; Line that will be jumped to when JNZ triggers
        MOV AH,02h ; Run Function 02 (Print Single Character)       
        MOV DX,'!' ; Move String '!' to DX (Data Register)
        INT 21h ; Interrupt so it can print
        DEC BX ; Decrease the value of BX
    JNZ PRINT_EXCLAMATIONS ; Jump if Not Zero (Jump to line PRINT_EXCLAMATIONS if the previous value 'BX' is not zero)

    SKIP_EXCLAMATION: ; Where JZ (Jump if Zero) goes to if SI = 0
    CMP SI,4 ; Compare SI with 4
    JE SKIP_NEW_LINE ; Jump if Equal (If SI = 4, Jump to line 'SKIP_NEW_LINE')
        ; This entire thing basically presses ENTER on the terminal, so all the Strings aren't printed toguether
        mov AH,02h ; Run Function 02 again to make sure it's active, bc JZ skips it
        MOV DL,13 ; Move 13 (id for Carriage Return (move the cursor to the begining of the line)) to DL (4bit Data Register)
        INT 21h ; Interrupt so it can Print
        MOV DL,10 ; Move 10 (id for Line Feed (move cursor down)) to DL
        INT 21h ; Interrupt so it can Print

    ; Basically, when the loop is finished, I don't want the terminal to press ENTER, so there are no spaces and it looks nicerrrr
    SKIP_NEW_LINE: ; Where JE jumps to if SI = 4
    INC SI ; Increment SI (so if SI was 0, it is now 1)  
LOOP PRINT_LOOP ; Jump to line 'PRINT_LOOP' until CX = 0  

    MOV AH,4Ch ; Move 4Ch to AH
    INT 21h ; Final Interrupt
MAIN ENDP ; End Process of the main code
END MAIN ; End Script