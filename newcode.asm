INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
msg1 byte "Array is: ",0
msg2 byte "Exchanged array is: ",0
arr sdword 1,-2,3,-4,5,-6,7,-8
.code
main proc 
mov edx, offset msg1 
call writestring
mov ecx, LENGTHOF arr                         
mov esi, offset arr                        
l1:
    mov eax, [esi]
    call Writeint
    mov al, ' '
    call WriteChar
    add esi, type arr                     
loop l1

mov ecx, LENGTHOF arr/2
mov esi, offset arr                     
l2:
    mov eax, [esi]
    mov ebx, [esi + 4]
    mov [esi], ebx 
    mov [esi + 4], eax                                  
    add esi, 8  
loop l2
call crlf
mov edx, offset msg2 
call WriteString
mov ecx, LENGTHOF arr
mov esi, offset arr                     
l3: 
    mov eax, [esi] 
    call writeint
    mov al, ' '
    call WriteChar
    add esi, type arr                     
loop L3

exit
main endp 
end main