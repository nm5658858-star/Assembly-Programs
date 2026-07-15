INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
source WORD 1000, 2000, 3000, 4000
dest DWORD 4 DUP(?)

count = LENGTHOF source
msg1 byte "Word Array: ",0
msg2 BYTE "DWORD Copied Array: ",0

.code
main PROC
    mov edx, offset msg1 
    call writestring 
    mov esi, offset source
    mov ecx, count 
    l1:
        movzx eax, WORD PTR [esi]
        call writedec 
        mov al, ' '
        call writechar

        add esi, type source
    loop l1
    call crlf
    mov esi, OFFSET source     ; source pointer
    mov edi, OFFSET dest       ; destination pointer
    mov ecx, count             ; loop counter

    L2:
        movzx eax, WORD PTR [esi]  ; load WORD and extend to DWORD
        mov [edi], eax             ; store into DWORD array

        add esi, TYPE source       ; move to next WORD (2 bytes)
        add edi, TYPE dest         ; move to next DWORD (4 bytes)

    loop L2

    ; -------------------------
    ; Print result
    ; -------------------------

    mov edx, OFFSET msg2
    call WriteString

    mov ecx, count
    mov esi, OFFSET dest

    L3:
        mov eax, [esi]
        call WriteDec

        mov al, ' '
        call WriteChar

        add esi, TYPE dest
    loop L3
    call Crlf
    exit
main ENDP
END main