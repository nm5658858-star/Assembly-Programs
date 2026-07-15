INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
arr DWORD 89,12,33,41,75

msg1 BYTE "Original Array: ",0
msg2 BYTE "Reversed Array: ",0

.code
main PROC

    ; -------------------------
    ; Print original array
    ; -------------------------

    mov edx, OFFSET msg1
    call WriteString

    mov esi, OFFSET arr
    mov ecx, LENGTHOF arr

L1:
    mov eax, [esi]
    call WriteDec

    ; push eax
     mov al, ' '
     call WriteChar
    ; pop eax
    ;call crlf
    add esi, TYPE arr
    loop L1

    call Crlf

    ; -------------------------
    ; Reverse array in place
    ; -------------------------

    mov esi, OFFSET arr

    ; point to last element
    mov edi, OFFSET arr
    add edi, SIZEOF arr - TYPE arr

    ; only half iterations needed
    mov ecx, LENGTHOF arr / 2

L2:

    ; swap first and last

    mov eax, [esi]
    mov ebx, [edi]

    mov [esi], ebx
    mov [edi], eax

    ; move forward
    add esi, TYPE arr

    ; move backward
    sub edi, TYPE arr

    loop L2

    ; -------------------------
    ; Print reversed array
    ; -------------------------

    mov edx, OFFSET msg2
    call WriteString

    mov esi, OFFSET arr
    mov ecx, LENGTHOF arr

L3:
    mov eax, [esi]
    call WriteDec

    ;push eax
    mov al, ' '
    call WriteChar
    ;pop eax

    add esi, TYPE arr
    loop L3

    call Crlf

    exit
main ENDP
END main