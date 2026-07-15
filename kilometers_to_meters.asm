INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
msg1 byte "Enter distance in kms: ",0
msg2 byte "Distance in meters is: ",0
var dword 1000
.code
main proc
mov edx, offset msg1
call WriteString
call readint
call CRLF
mul var
mov edx, offset msg2
call WriteString
call writeint
call CRLF
exit
main ENDP
end main