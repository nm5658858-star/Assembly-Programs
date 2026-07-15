INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
    msg1 byte "Patter4: ",0
    col dword 5
    neue dword 5
.code
main proc 
mov edx, offset msg1 
call writestring
call crlf 
mov ecx, 5 ; for rows

outer: 
    mov ebx, ecx
    mov ecx, col  ; for column  
    inner: 
        mov eax, neue 
        call writedec 
        mov al, ' '
        call writechar
        dec neue                                
    loop inner
    call crlf
    mov neue, 5
    mov ecx, ebx
    dec col    
loop outer
exit
main endp
end main 



; iteration 1
; col = 5
; num = 1
; ecx = 5
; ebx = 5 
; eax 1 
; print 1
; print space 
; num = 2
; loop: ecx = 4 

;       $
;      $$
;     $$$
;    $$$$


;    $$$$$
;     $$$     
;      $