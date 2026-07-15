INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
    msg1 byte "Nested loop: ",0
.code
main proc 
mov edx, offset msg1 
call writestring
call crlf 
mov ecx, 5 ; for rows
outer: 
    mov ebx, ecx
    mov ecx, 5
    inner: 
        mov al, '$'
        call WriteChar
        mov al, ' '
        call writechar 
    loop inner 
    call crlf
    mov ecx, ebx
loop outer
exit
main endp
end main 
