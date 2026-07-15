INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
arr dword 10,20,30,40
msg1 byte "Array is: ",0
msg2 byte "Reverse array is: ",0
.code
main proc
mov edx, offset msg1 
call WriteString
mov ecx, LENGTHOF arr  
mov esi, offset arr   

l1:
    mov eax, [esi]              
    call writedec
    mov al, ' '
    call WriteChar
    add esi, type arr  
loop l1
call crlf  
mov edx, offset msg2 
call WriteString
mov ecx, LENGTHOF arr     

;mov esi, offset arr+12
; mov esi, offset arr[]
; mov esi, offset arr[3 * type arr ]\
mov esi, offset arr[sizeof arr - type arr]
l2: 
mov eax, [esi]
call writedec
mov al, ' '
call WriteChar
sub esi, type arr              


loop l2


main endp 
end main      