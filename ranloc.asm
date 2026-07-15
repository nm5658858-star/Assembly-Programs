INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
.code
main proc
    mov ecx, 100
    disp:
    mov eax, 25
    mov dh,al
    mov eax,80
    mov dl,al
    call gotoxy
    mov al,'x'
    call writechar
    mov eax, 100
    call delay
    loop disp

main endp
end main