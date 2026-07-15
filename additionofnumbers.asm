INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
msg1 byte "Enter first number: ",0
msg2 byte "Enter second number: ",0
msg3 byte "Sum is: ",0
var dword ?
.code
main proc
mov edx, offset msg1
call WriteString
call readint
call CRLF
mov edx, offset msg2
call WriteString
call readint
add eax, var
mov edx, offset msg3
call WriteString
call writeint
call CRLF
exit
main ENDP
end main