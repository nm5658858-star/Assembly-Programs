INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
bigEndian BYTE 12h,34h,56h,78h
littleEndian DWORD ?

msg1 byte "Big Endian Value = ",0
msg2 byte "Little Endian Value = ",0


.code
main PROC

    mov edx, offset msg1
    call writestring

    mov eax, dword ptr bigEndian
    call WriteHex
    call crlf

    mov al, bigEndian+3      ; 78h
    mov BYTE PTR littleEndian, al

    mov al, bigEndian+2      ; 56h
    mov BYTE PTR littleEndian+1, al

    mov al, bigEndian+1      ; 34h
    mov BYTE PTR littleEndian+2, al

    mov al, bigEndian        ; 12h
    mov BYTE PTR littleEndian+3, al

    mov edx, offset msg2
    call writestring
    mov eax, littleEndian
    call WriteHex

    

    exit
main ENDP
END main