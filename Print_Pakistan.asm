TITLE

; Name: 
; Date: 
; ID: 
; Description: 

INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib

.data
msg byte "Pakistan",0
.code
main proc 
mov edx, offset msg
call WriteString
call CRLF
exit
main ENDP
end main