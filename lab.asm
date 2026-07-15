INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
    msg1 byte "Patter2: ",0
    col dword 1
.code
main proc 
mov edx, offset msg1 
call writestring
call crlf 
mov ecx, 5
outer:
    mov ebx, ecx
    mov ecx, col
    inner:
        mov al, '*'
        call writechar
    loop inner
    call crlf
    mov ecx, ebx
    inc col
loop outer
exit
main endp
end main

