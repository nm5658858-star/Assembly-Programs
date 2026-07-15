INCLUDE Irvine32.inc
INCLUDELIB Irvine32.lib

; these two lines are only necessary if you're not using Visual Studio
INCLUDELIB kernel32.lib
INCLUDELIB user32.lib
.data
    msg1 byte "Enter element: ",0
    msg2 byte "Your elements are: ",0
    arr dword 5 dup (?) ; int arr[5] = {};
    var byte 10,20,30,40,50
    
.code
main PROC
    mov al, var
    call writedec
    call CRLF
    add al, type var
    call writedec
    call CRLF
    add al, type [var+1]
    call writedec
    
    exit
main ENDP
END main
