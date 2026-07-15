INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

INCLUDELIB kernel32.lib
INCLUDELIB user32.lib

.data
arr DWORD 67,21,52,72

msg1 BYTE "Original Array: ",0
msg2 BYTE "Rotated Array: ",0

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

    push eax
    mov al, ' '
    call WriteChar
    pop eax

    add esi, TYPE arr
    loop L1

    call Crlf

    ; -------------------------
    ; Rotate array right by 1
    ; -------------------------

    ; save last element
    mov esi, OFFSET arr
    add esi, SIZEOF arr - TYPE arr

    mov eax, [esi]

    ; start from last element
    mov ecx, LENGTHOF arr - 1

L2:

    mov ebx, [esi - TYPE arr]
    mov [esi], ebx

    sub esi, TYPE arr

    loop L2

    ; place saved last element at first position
    mov arr, eax

    ; -------------------------
    ; Print rotated array
    ; -------------------------

    mov edx, OFFSET msg2
    call WriteString

    mov esi, OFFSET arr
    mov ecx, LENGTHOF arr

L3:

    mov eax, [esi]
    call WriteDec

    push eax
    mov al, ' '
    call WriteChar
    pop eax

    add esi, TYPE arr

    loop L3

    call Crlf

    exit
main ENDP
END main