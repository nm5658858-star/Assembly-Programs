INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data 
    arr dword 1,2,7,9,13,15
    ;arrsize = LENGTHOF arr
    msg1 byte "Elements are: ",0

    sum dword ?
    msg2 byte "Sum of gaps is: ",0
.code
main proc
    mov edx, offset msg1 
    call writestring 
    mov esi, offset arr
    mov ecx, lengthof arr
    l1: 
        mov eax, [esi] 
        add esi, type arr                                  
        call writedec
        mov al, ' '
        call writechar
    loop l1
    call crlf
    mov eax, 0
    mov esi, offset arr 
    mov ecx, lengthof arr - 1
    l2: 
        mov ebx, [esi]
        mov edx, [esi + 4]
        sub edx, ebx
        add eax, edx                               
        add esi, type arr
    loop l2
    mov sum, eax                                   
    mov edx, offset msg2
    call writestring 
    mov eax, sum 
    call writedec 
    call crlf 

exit
main endp
end main