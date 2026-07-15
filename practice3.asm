INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
    msg1 byte "Array is: ",0
    arr dword 11,22,33,44,55,66
    msg2 byte "Exchanged array: ",0
    arrsize = lengthof arr
.code
main PROC
    mov edx, offset msg1 
    call writestring
    mov esi, offset arr
    mov ecx, arrsize
    l1:
        mov eax, [esi]
        call writedec
        mov al, ' '
        call writechar
        add esi, type arr
    loop l1
    mov esi, offset arr                      
    mov ecx, arrsize / 2
    l2: 
        mov eax, [esi] 
        mov ebx, [esi + 4]
        mov [esi], ebx
        mov [esi+4], eax
        add esi, 8
    loop l2
    call crlf
    mov edx, offset msg2
    call writestring
    mov esi, offset arr
    mov ecx, arrsize

    l3:
        mov eax, [esi]
        call writedec
        mov al, ' '
        call writechar
        add esi, type arr
    loop l3
    exit
main ENDP
END main