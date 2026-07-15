INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
    arr dword 5 dup (?)
    msg1 byte "Original array: ",0
    msg2 byte "Reverse array: ",0
.code
main proc 
    mov edx, offset msg1
    call WriteString
    mov esi, offset arr
    mov ecx, lengthof arr
    l1:
        call readint
        mov [esi], eax
        add esi, type arr
    loop l1
    mov ecx, lengthof arr
    mov esi, offset arr
    l2:
        mov eax, [esi]
        push eax
        add esi, type arr
    loop l2
    mov ecx, lengthof arr
    mov edx, offset msg2
    call writestring
    l3:
        pop eax
        call writedec
        mov al, ' '
        call writechar
    loop l3
    exit
    main endp
    end main