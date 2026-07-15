INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
msg byte "Saif",0
msg1 byte sizeof msg dup('0')
.code
main proc
mov edx, offset msg
call writestring
call crlf

mov esi, offset msg
add esi,  sizeof msg - 2
mov edi, offset msg1
mov ecx, sizeof msg - 1
l1:
    mov al, [esi]
    mov [edi], al
    
    
    dec esi
    inc edi
loop l1
mov byte ptr [edi], 0
mov edx, offset msg1
call writestring
main endp
end main

