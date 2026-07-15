INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
    nm byte "Saif",0
.code
main proc
; mov esi, offset nm
; mov ecx, lengthof nm - 1
; lable1:
;     mov [esi], al
;     add esi, type nm
; loop lable1
mov esi, offset nm
mov ecx, lengthof nm - 1
l1:
    mov al, [esi]
    push eax
    add esi, type nm ; inc esi
    loop l1
    call crlf
mov esi, offset nm
mov ecx, lengthof nm - 1
l2:
    pop eax 
    call writechar                    
    ; mov [esi], al
    ; add esi, type nm
    loop l2
    
exit
main endp  
end main