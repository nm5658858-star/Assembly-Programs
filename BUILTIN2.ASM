INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
    msg byte 80 DUP (0)
.code
main proc
mov esi, offset msg
mov ecx, sizeof msg - 1
call readstring
mov edx, offset msg
call writestring
call crlf
mov eax, 0
disp:
    mov eax, 3000
    call delay
    mov al, [esi]
    call writechar
    add esi, type msg
loop disp
; call clrscr
comment $
mov eax, 500
call delay
mov al, 'S'
call writechar
mov eax, 500
call delay
mov al, 'A'
call writechar
mov eax, 500
call delay
mov al, 'B'
call writechar
mov eax, 500
call delay
mov al, 'A'
call writechar
call delay
mov eax, 500
call delay
mov al, ' '
call writechar 
mov eax, 500
call delay
mov al, 'B'
call writechar
mov eax, 500
call delay
mov al, 'U'
call writechar
mov eax, 500
call delay
mov al, 'B'
call writechar
mov eax, 500
call delay
mov al, 'U'
call writechar
call delay

mov eax, 500
call delay
mov al, ' '
call writechar 
mov eax, 500
call delay
mov al, 'R'
call writechar
mov eax, 500
call delay
mov al, 'A'
call writechar
mov eax, 500
call delay
mov al, 'A'
call writechar
mov eax, 500
call delay
mov al, 'N'
call writechar
call delay
mov eax, 500
call delay
mov al, 'I'
call writechar
call delay
; mov edx, offset msg
; call writestring
$
exit
main endp
end main 
