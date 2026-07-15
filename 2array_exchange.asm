INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
arr DWORD 1,2,3,4,5,6
arrSize = LENGTHOF arr

msg1 BYTE "Original Array: ",0
msg2 BYTE "After Exchange: ",0

; space BYTE " ",0

.code
main PROC

   ; ----------------------------
    ; Print original array
    ; ----------------------------

    mov edx, OFFSET msg1
    call WriteString

    mov esi, OFFSET arr
    mov ecx, arrSize

L1:
    mov eax, [esi]
    call writedec
mov al, ' '
call writechar
   ; mov edx, OFFSET space
   ; call WriteString

    add esi, TYPE arr
    loop L1

    call Crlf

    ; ----------------------------
    ; Exchange pairs
    ; ----------------------------

 
    mov esi, OFFSET arr
    mov ecx, arrSize / 2

L2:

    ; swap arr[i] and arr[i+1]

    mov eax, [esi]
    mov ebx, [esi+4]

    mov [esi], ebx
    mov [esi+4], eax

    add esi,8
    loop L2

    ; ----------------------------
    ; Print modified array
    ; ----------------------------

    mov edx, OFFSET msg2
    call WriteString

    mov esi, OFFSET arr
    mov ecx, arrSize

L3:
    mov eax, [esi]
    call Writedec
    mov al, ' '
    call writechar
   ; mov edx, OFFSET space
   ; call WriteString

    add esi, TYPE arr
    loop L3

    call Crlf

    exit
main ENDP
END main