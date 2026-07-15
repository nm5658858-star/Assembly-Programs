INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
;1---------------------------------
; bigEndian BYTE 12h,34h,56h,78h
; littleEndian DWORD ?
; msg1 byte "BE is: ", 0
; msg2 byte "LE is: ", 0

;2,3--------------------------------------
; arr dword 1,2,5,8,44
; msg1 byte "Original arr: ",0
; msg2 byte "Sum is: ",0
; sum dword ?

;4-----------------------------------
; source word 1000,2000,3000,4000
; dest dword lengthof source dup (?)
; msg1 byte "Word Array: ",0
; msg2 byte "DWord Array: ",0
;5--------------------------------------

; msg1 byte "Fibonacci is: ",0
; fact dword ?
;6----------------------------------
; arr dword 1,2,3,4,5
; msg1 byte "Original array is: ",0
; msg2 byte "Reversed array is: ",0
;7----------------------------------
; source byte "Assembly is easy!",0
; dest byte sizeof source dup (0)
;8----------------------------------
; arr dword 1,2,3,4,5
; msg1 byte "REversed: ",0
;-----------------------------
msg byte "Table: ",0
var dword ?

.code
main proc
comment $
mov edx, offset msg1
call writestring
mov eax, dword ptr bigEndian
call writehex
call crlf

mov al, bigEndian + 3
mov byte ptr littleEndian, al

mov al, bigEndian + 2
mov byte ptr littleEndian+1, al
mov al, bigEndian + 1
mov byte ptr littleEndian+2, al
mov al, bigEndian + 0
mov byte ptr littleEndian + 3, al 

mov edx, offset msg2
call writestring
mov eax, littleEndian
call writehex
;--------------------------------------------------

mov edx, offset msg1
call writestring
mov ecx, lengthof arr
mov esi, offset arr
l1:
    mov eax, [esi]
    call writedec
    mov al, ' '
    call writechar
    add esi, type arr
loop l1
call crlf
mov edx, offset msg2
call writestring
mov ecx, lengthof arr / 2
mov esi, offset arr
l2:
    mov eax, [esi]
    mov ebx, [esi+4]
    mov [esi], ebx
    mov [esi+4], eax
    add esi, 8
loop l2
mov ecx, lengthof arr
mov esi, offset arr
l3:
    mov eax, [esi]
    call writedec
    mov al, ' '
    call writechar
    add esi, type arr
loop l3
;------------------------------------------------------
mov edx, offset msg1
call writestring
mov ecx, lengthof arr
mov esi, offset arr
l1:
    mov eax, [esi]
    call writedec
    mov al, ' '
    call writechar
    add esi, type arr
loop l1
call crlf
mov eax, 0
mov ecx, lengthof arr - 1
mov esi, offset arr
l2:
    mov ebx, [esi]
    mov edx, [esi+4]
    
    sub edx, ebx
    add eax, edx
    add esi, type arr
loop l2
mov sum, eax
mov edx, offset msg2
call writestring
mov eax, sum
call writedec

;----------------------------------------------------------
mov edx, offset msg1
call writestring
mov ecx, lengthof source
mov esi, offset source
l1:
    movzx eax, word ptr [esi]
    call writedec
    mov al, ' '
    call writechar
    add esi, type source
loop l1
call crlf
mov esi, offset source
mov edi, offset dest
mov ecx, lengthof source
l2:
    movzx eax, word ptr [esi]
    mov [edi], eax
    add esi, type source
    add edi, type dest
loop l2
mov ecx, lengthof source
mov esi, offset dest
mov edx, offset msg2
call writestring
l3:
    mov eax, [esi]
    call writedec
    mov al, ' '
    call writechar
    add esi, type dest
loop l3

;--------------------------------------------
mov edx, offset msg1
call writestring
call crlf
mov ebx, 1
mov eax, 1
call writedec
call crlf
; mov eax, 0
mov eax, ebx
call writedec
call crlf
; mov eax, 0
mov ecx, 5
l1:
    mov edx, eax
    add eax, ebx
    call writedec
    call crlf
    mov ebx, edx
    
loop l1
;------------------------------------------------------
mov edx, offset msg1
call writestring
mov esi, offset arr
mov ecx, lengthof arr
l1:
    mov eax, [esi]
    call writedec
    mov al, ' '
    call writechar
    add esi, type arr
loop l1
mov ecx, lengthof arr
mov esi, offset arr[sizeof arr - type arr]
call crlf
mov edx, offset msg2
call writestring
l2:
    mov eax, [esi]
    call writedec
    mov al, ' '
    call writechar
    sub esi, type arr
loop l2

;-----------------------------------------------
mov edx, offset source
call writestring
call crlf
mov esi, offset source
add esi, sizeof source - 2
mov edi, offset dest
mov ecx, lengthof source
l1:
    mov al, [esi]
    mov [edi], al
    sub esi, type source
    add edi, type dest
loop l1 
; mov byte ptr [edi], 0
mov edx, offset dest
call writestring

;8---------------------------------------
mov ecx, lengthof arr
mov esi, offset arr
l1:
    mov eax, [esi]
    call writedec
    mov al, ' '
    call writechar
    add esi, type arr
loop l1
call crlf
mov esi, offset arr
add esi, sizeof arr - type arr
mov eax, [esi]
mov ecx, lengthof arr
l2:
    mov ebx, [esi-type arr]
    mov [esi], ebx
    sub esi, type arr
loop l2
mov arr, eax
mov edx, offset msg1
call writestring
mov ecx, lengthof arr
mov esi, offset arr
l3:
    mov eax, [esi]
    call writedec
    mov al, ' '
    call writechar
    add esi, type arr
loop l3

;-----------------------------------------------
mov edx, offset msg
call writestring
call crlf

call readint
mov var, eax
mov ecx, 10
mov esi, 1
l1:
    mov eax, var
    call writedec
    mov al, '*'
    call writechar
    mov eax, esi
    call writedec
    mov al, '='
    call writechar
    mov eax, var
    mul esi
    call writedec
    inc esi
    
    call crlf
loop l1

;----------------------------------------
mov eax, 1
mov ebx, 1
call writedec
call crlf
mov eax, ebx
call writedec
call crlf
mov ecx, 8
l1:
    mov edx, eax
    add eax, ebx
    call writedec
    call crlf
    mov ebx, edx
loop l1
$
mov eax, 4
mov ebx, eax
mov ecx, 5
mov eax, 1
l1:
    mul ecx
loop l1
call writedec
call crlf
    exit
main endp
end main