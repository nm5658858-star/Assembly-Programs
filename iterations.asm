INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
msg byte "Saif",0
.code
main proc
mov edx, offset msg
mov ecx, 100
disp:
call WriteString
call CRLF
loop disp
exit
main ENDP
end main