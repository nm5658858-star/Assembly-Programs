INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
    msg byte "Fibonacci Series is: ",0
.code
main proc

    mov edx, offset msg
    call WriteString
    call CRLF

    mov ecx, 8
    mov eax, 0
    mov ebx, 1

    fibb:
        call writedec 
        call CRLF
        
        mov edx, eax ; edx = 
        add eax, ebx ; eax = 
        mov ebx, edx ; ebx = 
    loop fibb   
    
exit
main ENDP
end main


