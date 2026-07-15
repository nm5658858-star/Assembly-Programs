TAKE A CHARACTER & SHOW ITS CHARACTER, Decimal, Binary, HexaDecimal

; Name: 
; Date: 
; ID: 
; Description

INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib

.data
msg1 byte "Enter character: ",0
msg2 byte "Character is: ",0
msg3 byte "Binary is: ",0
msg4 byte "Decimal is: ",0
msg5 byte "HexaDecimal is: ",0
.code
main proc
mov edx, offset msg1
call WriteString
mov eax, 0
call readchar           ; cin >> character
mov edx, offset msg2
call WriteString
call writechar
call CRLF
mov edx, offset msg3
call WriteString
call writebin
call CRLF
mov edx, offset msg4
call WriteString
call writedec
call CRLF
mov edx, offset msg5
call WriteString
call writehex
call CRLF
exit
main ENDP
end main