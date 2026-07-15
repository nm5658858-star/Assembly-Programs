INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
    msg byte "SABA",0
    msg1 byte "BUBU",0
.code
main proc
mov eax, yellow + (black * 16)
call settextcolor
mov edx, offset msg
call writestring
; call crlf
; mov eax, white + (black * 16)
; call settextcolor
; mov edx, offset msg
; call writestring
call crlf
mov eax, green + (black * 16)
call settextcolor
mov edx, offset msg1
call writestring
call crlf
mov eax, white + (black * 16)
call settextcolor

exit
main endp
end main 
