; INCLUDE Irvine32.inc
; INCLUDELIB Irvine32.lib

; ; these two lines are only necessary if you're not using Visual Studio
; INCLUDELIB kernel32.lib
; INCLUDELIB user32.lib
; .data
;     msg byte "Table of 5 is: ",0
;    ; var dword 5
;     msg1 byte " * ",0
;     msg2 byte " = ",0
; .code
; main proc

; mov edx, offset msg
; call WriteString
; call CRLF

; mov ecx, 10
; mov esi, 1
; mov ebx, 5

; ;mov eax, var
; disp:
; mov eax, ebx
; call writedec

; mov edx, offset msg1
; call WriteString

; ;mov eax, 1
; mov eax, esi
; call writedec

; mov edx, offset msg2
; call WriteString

; ;mul var
; mov eax, ebx 
; mul esi

; call writedec
; call CRLF

; add esi, 1      ; inc esi
; loop disp
; exit
; main ENDP
; end main

































.data
msg1 BYTE "Enter number: ",0
table_ki_hd dword 10
.code
main PROC

    mov edx, OFFSET msg1
    call WriteString
    call ReadInt        
    mov ebx,eax
    mov esi,1
    mov ecx, table_ki_hd
    table:
          mov eax,ebx
          call writedec
          mov al,'*'
          call writechar
          mov eax,esi
          call writedec
          mov al,'='
          call writechar
          mov eax,ebx
          imul eax, esi      ;ebx*esi
          call writedec
          call crlf
          inc esi
    loop table       
    exit
main ENDP
END main