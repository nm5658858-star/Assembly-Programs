INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
arr dword 3 dup (?)
msg1 byte "Enter first number: ",0
msg2 byte "Enter second number: ",0
msg3 byte "Enter third number: ",0
msg4 byte "Largest number is: ",0
var1 sdword ?
var2 sdword ?
var3 sdword ?
.code
main proc
mov edx, offset msg1
call writestring
call readint
mov var1, eax

mov edx, offset msg2
call writestring
call readint
mov var2, eax

mov edx, offset msg3
call writestring
call readint
mov var3, eax

mov eax, var1
cmp eax, var2
js checkagain
mov eax, var2

checkagain:
    cmp eax, var3
    js disp
    mov eax, var3
disp:
    call crlf
    mov edx, offset msg4
    call writestring
    call writedec
exit
main endp
end main