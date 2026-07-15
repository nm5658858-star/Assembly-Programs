; print a-z not in order and in random locations on screen and of different colors
include Irvine32.inc
INCLUDELIB Irvine32.lib
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib


.data
    letters BYTE 26 DUP(?)
    msg BYTE "Press any key to exit...",0

.code
main PROC
    mov ecx, 26
    mov esi, OFFSET letters
    mov al, 'a'
fill_letters:
    mov [esi], al
    inc al
    inc esi
    loop fill_letters

    ; Shuffle letters 
    call Randomize
    mov ecx, 25             
shuffle_loop:
    ; j = RandomRange(i+1) -> 0..i
    mov eax, ecx
    inc eax                 ; max = i+1
    call RandomRange
    mov ebx, eax            ; j

    ; Swap letters[i] and letters[j]
    mov esi, OFFSET letters
    mov al, [esi+ecx]
    mov dl, [esi+ebx]
    mov [esi+ebx], al
    mov [esi+ecx], dl

    dec ecx
    jns shuffle_loop


    ; Print each letter at a random position with a random color
    mov ecx, 26
    mov esi, OFFSET letters
print_loop:
    lodsb                   ; AL = current letter

    ; Random X (0..79) and Y (0..24) - typical console size in Irvine32
    call Randomize          ; safe to call repeatedly, but not required

    ; X
    mov eax, 80
    call RandomRange       ; 0..79
    mov ebx, eax            ; x

    ; Y
    mov eax, 25
    call RandomRange       ; 0..24
    mov edx, eax            ; y

    ; Random color: 0..15
    mov eax, 16
    call RandomRange
    mov ecx, eax            ; color in ecx

    ; Set cursor and color, then write char
    mov eax, ebx
    mov ebx, edx            ; ebx = y
    ; Irvine32 Gotoxy expects (x, y) via registers:
    ;   eax = x
    ;   ebx = y
    call Gotoxy

    mov eax, ecx            ; eax = color
    call SetTextColor

    ; Write character in AL
    call WriteChar

    loop print_loop

    ; Wait and exit
    call Crlf
    mov edx, OFFSET msg
    call WriteString
    call ReadChar
    exit
main ENDP
END main