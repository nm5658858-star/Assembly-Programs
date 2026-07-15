INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib

.data
msg1 BYTE "Result is: ",0
msg byte "Enter a number: ",0
msg2 byte "Power: ",0
var dword ?
.code
main PROC

mov edx, offset msg
call writestring
call readint 
;mov var, eax
mov edx, OFFSET msg1
call WriteString

mov ebx, eax        ; base
mov ecx, 3        ; power
mov eax, 1        ; result = 1

powerLoop:
    mul ebx           ; EAX = EAX * EBX
loop powerLoop

call WriteDec
call Crlf

exit
main ENDP
END main