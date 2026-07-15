INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
    msg1 byte "Patter5: ",0
    dollar dword 1
    spaces dword 3
.code
main proc 
mov edx, offset msg1 
call writestring
call crlf 
mov ecx, 4 ; for rows
outer: 
    mov ebx, ecx
    mov ecx, spaces  ; for column   
    jecxz skip_spaces
    inner1: 
        mov al, ' ' 
        call WriteChar
    loop inner1
    skip_spaces:
        mov ecx, dollar
        jecxz skip_dollars
    inner2:
        mov al, '$'
        call writechar
    loop inner2
    skip_dollars:
    call crlf
    dec spaces
    inc dollar
    mov ecx, ebx    
loop outer
call crlf
exit
main endp
end main 
