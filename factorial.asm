INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
    msg byte "Factorial of 5 is: ",0
.code
main proc
    mov edx, offset msg
    call WriteString

    mov ecx, 5 ; jo ecx mai daal dena hai, uska Factorial calculate ho jana hai
    mov eax, 1

    disp:
        mul ecx
        loop disp
    call writedec
    call CRLF
    
exit
main ENDP
end main