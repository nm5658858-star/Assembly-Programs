; INCLUDE Irvine32.inc
; INCLUDELIB Irvine32.lib
; ; these two lines are only necessary if you're not using Visual Studio
; INCLUDELIB kernel32.lib
; INCLUDELIB user32.lib
; .data
; msg byte "Table of 5 is: ",0
; msg1 byte " * ",0
; msg2 byte " = ",0
; .code
; main proc
; mov edx, offset msg
; call WriteString

; mov ecx, 10
; mov ebx, 5
; mov esi, 1
; disp:
;     mov eax, ebx
;     call writedec

;     mov edx, offset msg1
;     call WriteString
    
;     mov eax, esi
;     call writedec

;     mov edx, offset msg2
;     call WriteString

;     mov eax, ebx
;     mul esi
;     inc esi
;     call writedec
;     call CRLF
; loop disp
; exit
; main ENDP
; end main

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; INCLUDE Irvine32.inc
; INCLUDELIB Irvine32.lib
; ; these two lines are only necessary if you're not using Visual Studio
; INCLUDELIB kernel32.lib
; INCLUDELIB user32.lib
; .data
;     msg byte "Factorial of 5 is: ",0
; .code
; main proc
;     mov edx, offset msg
;     call WriteString
;     mov ecx, 5
;     mov eax, 1
;     disp: 
;         mul ecx
;         loop disp
;     call writedec 
; exit
; main ENDP
; end main

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;



; these two lines are only necessary if you're not using Visual Studio
INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib

.data
space BYTE "   ",0

.code
main PROC

mov ecx, 128
mov eax, 0

disp:

call WriteDec

mov edx, OFFSET space
call WriteString

; print character
mov dl, al
call WriteChar

call Crlf

inc eax
loop disp

exit
main ENDP
END main
