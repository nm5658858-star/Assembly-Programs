INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
msg1 byte "Enter obtained marks: ",0
msg2 byte "Your grdade is: ",0
msg3 byte "Invalid attempt",0
.code
main proc
start:
mov edx, offset msg1
call writestring
call readint
cmp eax, 60
jg invalid
cmp eax, 48
jge full
cmp eax, 39
jge mid
cmp eax, 30
jge avg
cmp eax, 24
jge bavg
cmp eax, 23
jle fail
full:
    mov edx, offset msg2
    call writestring
    call crlf
    mov al, 'A'
    call writechar
    jmp quit
mid: 
    mov edx, offset msg2
    call writestring
    call crlf
    mov al, 'B'
    call writechar
    jmp quit
avg:
    mov edx, offset msg2
    call writestring
    call crlf
    mov al, 'C'
    call writechar
    jmp quit
bavg:
    mov edx, offset msg2
    call writestring
    call crlf
    mov al, 'F'
    call writechar
    jmp quit
fail:
    mov edx, offset msg2
    call writestring
    call crlf
    mov al, 'F'
    call writechar

jmp quit

invalid:
    mov edx, offset msg3
    call writestring
    call crlf
    jmp start
    call crlf
quit:
    call crlf
exit
main endp
end main