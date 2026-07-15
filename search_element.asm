INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
msg1 byte "Enter elements: ",0
arr dword 5 dup (?)
msg2 byte "Enter value: ",0
msg3 byte "Value found",0
msg4 byte "Value not found",0
.code 
main proc
mov edx, offset msg1
call writestring
mov ecx, lengthof arr
mov esi, offset arr
l1:
    call readint
    mov [esi], eax
    mov al, ' '
    call writechar
    add esi, type arr
loop l1
call crlf
mov ecx, lengthof arr
mov esi, offset arr
l2:
    mov eax, [esi]
    call writedec
    mov al, ' '
    call writechar
    add esi, type arr
loop l2
call crlf
mov edx, offset msg2 
call writestring
call readint
mov ecx, lengthof arr
mov esi, offset arr
comp:
    mov ebx, [esi]
    cmp eax, ebx
    je found
    add esi, type arr
loop comp
mov edx, offset msg4
call writestring
jmp quit
found:
    mov edx, offset msg3
    call writestring
    ; mov al, ' '
    ; call writechar
    ; call writedec

quit:
    call crlf
exit 
main endp
end main