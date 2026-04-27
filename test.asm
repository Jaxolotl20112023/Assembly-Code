.386
.model flat, stdcall
option casemap :none

includelib \masm32\lib\kernel32.lib
    ExitProcess PROTO :DWORD ; lets the assembler know to get specific import

includelib \masm32\lib\user32.lib ; when displaying windows or buttons use user32
    MessageBoxA PROTO :DWORD, :DWORD, :DWORD, :DWORD

; includelib \masm32\lib\msvcrt.lib
    ; puts PROTO C :DWORD ; don't use stdcall, but look in C

MB_OK equ 0 

.data 
    message db "Dummy :(",0
    WindowCaption db "Hello Titlebar!", 0

.data?
    ; carve out the space, but not assigning value
    MyByte db ? 

.code

_main:
     ; use offset to get the address
; push offset message ; push the address of message variable
; call puts ; knows to get the function parameters (in stack) 

push 0; last parameter
push offset WindowCaption
push offset message
push MB_OK ; first parameter
call MessageBoxA

invoke ExitProcess, 0

end _main