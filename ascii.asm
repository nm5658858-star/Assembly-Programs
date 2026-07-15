INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib

.data
space BYTE "   ",0

.code
main PROC

mov ecx, 128
mov ebx, 0

disp:
mov eax, ebx
call WriteDec
mov edx, OFFSET space
call WriteString
call WriteChar
call Crlf
inc ebx
mov eax, 500
call delay
loop disp

exit
main ENDP
END main