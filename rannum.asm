INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib

.data
msg BYTE "gen random numbers",0
msg1 byte "some numbers: ",0

.code
main PROC
mov edx, offset msg
call writestring
call crlf
mov ecx, 10
l1:
    mov eax, 100
    call randomrange
    call writedec
    call crlf
loop l1

mov edx, offset msg1
call writestring
call randomize
call writedec
call crlf
call random32
call writedec
exit
main ENDP
END main