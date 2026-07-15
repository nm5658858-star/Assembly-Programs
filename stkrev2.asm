INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
    arr dword 5 dup(?)
    msg byte "Enter value: ",0
.code
main proc 
    mov ecx, lengthof arr
    mov esi, offset arr
    scan: 
        mov edx, offset msg
        call WriteString
        call readint 
       ; call crlf
        push eax        ; in stack
       ;mov [esi], eax  ; in array
       ;add esi, type arr
    loop scan
    mov ecx, lengthof arr
    disp: 
        pop eax
        call WriteDec
        mov al, ' '
        call WriteChar
    loop disp

exit
main endp
end main
;8,13,20,2