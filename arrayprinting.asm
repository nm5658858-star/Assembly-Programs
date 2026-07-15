INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
msg1 byte "Enter element: ",0
msg2 byte "Your elements are: ",0
arr dword 5 dup (?)
.code
main proc
comment $
mov edx, offset msg1
call WriteString
call readint
mov esi, offset arr
mov [esi], eax
add esi, type arr

; getelement2
call WriteString
call readint
;mov esi, offset arr
mov [esi], eax
add esi, type arr

; getelement3
call WriteString
call readint
;mov esi, offset arr
mov [esi], eax
add esi, type arr

;getelement4
call WriteString
call readint
;mov esi, offset arr
mov [esi], eax
add esi, type arr

; getelement5
call WriteString
call readint
;mov esi, offset arr
mov [esi], eax
add esi, type arr

; displayelement1
mov edx, offset msg2
call WriteString
mov al, '['
call writechar
mov esi, offset arr
mov eax, [esi]
call writedec
mov al,','
call WriteChar
; displayelement2
add esi, type arr
mov eax, [esi]
call writedec
mov al,','
call WriteChar
; displayelement3
add esi, type arr
mov eax, [esi]
call writedec
mov al,','
call WriteChar
; displayelement4
add esi, type arr
mov eax, [esi]
call writedec
mov al,','
call WriteChar
; displayelement5
add esi, type arr
mov eax, [esi]
call writedec
mov al, ']'
call writechar
$
mov esi, offset arr
mov ecx, lengthof arr
l1:
    mov edx, offset msg1
    call writestring
    call readint
    mov [esi], eax
    add esi, type arr
    call crlf
loop l1
mov esi, offset arr
mov ecx, lengthof arr
mov edx, offset msg2
call writestring
l2:
    mov eax, [esi]
    call writedec
    mov al, ' '
    call writechar
    add esi, type arr
loop l2
exit
main ENDP
end main