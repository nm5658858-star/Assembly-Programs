INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
    msg1 byte "Enter first value: ",0
    msg2 byte "Enter second value: ",0
    msg3 byte "Sum is: ",0
    var1 dword ?
.code
main proc 
    mov edx, offset msg1
    call WriteString
    call readint
    mov var1, eax
    mov edx, offset msg2
    call WriteString
    call readint
    mov edx, offset msg3
    call WriteString
    
    call addition
    call writedec
    exit
    main endp
addition proc 
add eax, var1
;mov edx, offset msg3
;call writestring
ret
addition endp
end main
     