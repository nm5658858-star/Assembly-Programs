INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

INCLUDELIB kernel32.lib
INCLUDELIB user32.lib

.data
source BYTE "This is the source string",0
target BYTE SIZEOF source DUP('#')

msg1 BYTE "Original String: ",0
msg2 BYTE "Reversed String: ",0

.code
main PROC

    ; -------------------------
    ; Print original string
    ; -------------------------

    mov edx, OFFSET msg1
    call WriteString

    mov edx, OFFSET source
    call WriteString
    call Crlf

    ; -------------------------
    ; Reverse copy
    ; -------------------------

    ; ESI -> last character of source
    mov esi, OFFSET source
    add esi, SIZEOF source - 2

    ; EDI -> beginning of target
    mov edi, OFFSET target

    ; number of characters
    mov ecx, SIZEOF source - 1

L1:

    mov al, [esi]
    mov [edi], al

    dec esi
    inc edi

    loop L1

    ; add null terminator
    mov BYTE PTR [edi], 0

    ; -------------------------
    ; Print reversed string
    ; -------------------------

    mov edx, OFFSET msg2
    call WriteString

    mov edx, OFFSET target
    call WriteString
    call Crlf

    exit
main ENDP
END main