INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
.code
main proc
; mov ecx, 10
; l1:
    mov eax, 26
    call randomrange
    mov eax, 65
    call writechar
; loop l1
exit
main endp
end main