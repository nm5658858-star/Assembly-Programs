INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
arr dword 5 dup (?)
sum dword ?
myarr dword 4 dup(?)

.code
main proc
comment @
mov esi, offset arr
mov ecx, lengthof arr
l2:
    call readint
    mov [esi], eax
    add esi, type arr

loop l2
mov esi, offset arr
mov ecx, lengthof arr
l1:
    mov eax, [esi]
    add sum, eax
    call writedec
    mov al, ' '
    call writechar
    add esi, type arr
loop l1
call crlf
mov eax, sum
call writedec
@
; mov esi, offset myarr
; mov ecx, lengthof myarr
; l1:
;     call readint
;     mov [esi], eax
;     add esi, type myarr
; loop l1
mov esi, offset myarr
mov ecx, lengthof myarr
l2:
    call readint
    push eax
    add esi, type arr
loop l2
mov esi, offset arr
mov ecx, lengthof arr
l3:
    pop eax
    call writedec
loop l3
main endp
end main