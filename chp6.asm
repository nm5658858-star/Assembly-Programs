INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
msg1 byte "In small letter: ",0
msg2 byte "In capital letter: ",0
msg3 byte "Number is even",0
msg4 byte "Number is not zero",0
msg5 byte "Enter a number: ",0
var dword ?
negnum byte "Number is negative",0
.code
main proc
mov edx, offset msg1
call writestring
mov al, 'a'
call writechar
call crlf
mov edx, offset msg2
call writestring
and al, 11011111b
call writechar
call crlf
;-------------------------------------
mov al, 6
or al, 00110000b
call writebin
call crlf
;--------------------------------------
mov ax, 1000
and ax, 1
je evenval
evenval:
    mov edx, offset msg3
    call writestring
    call crlf
;-------------------------------------
mov al, 4
or al, al
jnz notzero

notzero:
    mov edx, offset msg4
    call writestring
    call crlf
;-------------------------------------------
mov edx, offset msg5
call writestring
call readint
mov var, eax
and eax, 1
je numisneg


numisneg:
    mov edx, offset negnum
    call writestring

exit
main endp
end main
