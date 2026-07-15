INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
msg1 byte "Enter a number: ",0
msg2 byte "Number is negative",0
msg3 byte "Number is positive",0
.code
main proc
mov edx, offset msg1
call writestring
call readint
cmp eax, 0
js negnum
mov edx, offset msg3
call writestring
jmp quit


negnum:
    mov edx, offset msg2
    call writestring
quit:
    call crlf
exit
main endp
end main