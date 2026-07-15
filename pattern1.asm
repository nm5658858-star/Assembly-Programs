INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
    msg1 byte "Patter1: ",0
    col dword 5
.code
main proc 
mov edx, offset msg1 
call writestring
call crlf 
mov ecx, 5 ; for rows

outer: 
    mov ebx, ecx
    mov ecx, col  ; for column   
    inner: 
        mov al, '1'
        call WriteChar
        mov al, ' '
        call writechar 
    loop inner 
    call crlf
    dec col    
    mov ecx, ebx
    ;dec col
loop outer
exit
main endp
end main 
