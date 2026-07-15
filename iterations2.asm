INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
;var dword 1
msg byte "One to ten: ",0

.code
main proc
mov edx, offset msg
call WriteString
mov ecx, 10
mov eax, 1
disp:
call writedec
call CRLF
add eax, 1
loop disp
exit
main ENDP
end main








;main proc
;mov ecx, 10
;disp:
;mov eax, var
;call writedec
;call CRLF
;inc var
;loop disp
;exit
;main ENDP
;end main