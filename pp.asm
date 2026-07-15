INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
msg byte "Enter a number: ",0
nm byte "Saif",0
nm2 byte "Reverse is: ",0
.code
main proc 
mov edx, offset nm
call writestring
call crlf
mov esi, offset nm 
mov ecx, lengthof nm
mov eax, 0
l1: 
    mov al, [esi]                
    push eax  
    inc esi
    ;add esi, type nm
loop L1
mov edx, offset nm2
call writestring
mov ecx, lengthof nm
l2:
    pop eax         
    call writechar
loop L2
call crlf


mov edx, offset msg 
call writestring
call readint
push eax 

mov edx, offset msg 
call writestring 
call readint
push eax
;mov ebx, eax
;push ebx                

mov edx, offset msg                   
call writestring 
call readint 
push eax
;mov ecx, eax
;push ecx                          

pop eax 
call writedec  

;pop ecx
;mov eax, ecx  
pop eax         
call writedec  

;pop edx                                  
;mov eax, edx  
pop eax                              
call writedec                

exit
main endp 
end main 