INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
    msg1 byte "Enter a number: ",0
    msg2 byte "You entered: ",0
    msg3 byte "Number is prime: ",0
    msg4 byte "Number is not prime: ",0
    msg5 byte "Can't find less than 2!",0
    var dword ?
.code 
main proc 
    mov edx, offset msg1 
    call WriteString
    call readint
    mov var, eax
    call crlf 
    mov edx, offset msg2 
    call WriteString
    call writedec
    call crlf
    ;mov eax, 2
    cmp eax, 2
    je isprime
    jl isinvalid
    mov ecx, 2
    Loopstart:
        cmp ecx, var
        je isprime
        mov eax, var 
        cdq
        idiv ecx      
        cmp edx, 0
        je isnotprime
        inc ecx
    jmp Loopstart

isprime:
    mov edx, offset msg3 
    call WriteString
    call crlf
    jmp pend
isnotprime:
    mov edx, offset msg4 
    call WriteString
    call crlf
    jmp pend
isinvalid:
    mov edx, offset msg5 
    call WriteString
    call crlf
    jmp pend
pend:

exit
main endp
end main