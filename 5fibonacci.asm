INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

INCLUDELIB kernel32.lib
INCLUDELIB user32.lib

.data
msg BYTE "First 7 Fibonacci Numbers: ",0

.code
main PROC

    mov edx, OFFSET msg
    call WriteString
    call Crlf

    ; First two Fibonacci numbers
    mov eax, 1
    mov ebx, 1

    ; Print first number
    call WriteDec

    
    call crlf
    ; Print second number
    mov eax, ebx
    call WriteDec

    call crlf
    ; Need 5 more numbers
    mov ecx, 5

L1:
    mov edx, eax
    add eax, ebx

    call WriteDec
    call crlf

    mov ebx, edx

    loop L1

    call Crlf

    exit
main ENDP
END main