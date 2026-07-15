INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
msg1 byte "Enter your age in years: ",0
msg2 byte "Your age is: ",0
msg3 byte "Your age in days is: ",0
year dword 365
.code
main proc
mov edx, offset msg1
call WriteString
call readint
mov edx, offset msg2
call WriteString
call writeint
call CRLF
mov edx, offset msg3
call WriteString
;mul year, eax
mul year
call writeint
call CRLF
main ENDP
end main