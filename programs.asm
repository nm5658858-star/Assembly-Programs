INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
    msg byte "Enter a number: ",0

.code
main PROC
    mov edx, offset msg 
    call WriteString
    call readint 
    mov ecx, 10
    mov ebx, eax ; ebx = 3
    mov esi, 1
    table: 
        mov eax, ebx
        call writedec
        mov al, '*'
        call writechar
        mov eax, esi
        call writedec
        mov al, '='
        call writechar
        mov eax, ebx   ; eax = 3
        mul esi
        call writedec
        call CRLF
        inc esi
    loop table
    

    exit
main ENDP
end main
