format ELF64

;; ld main.o -o main          # entry _start call only syscall.
;; gcc -no-pie main.o -o main # entry main   call libc (mix asm + c)
public _start 
extrn printf
extrn _exit

;; raylib functions
extrn InitWindow
extrn CloseWindow
extrn WindowShouldClose
extrn BeginDrawing
extrn EndDrawing
extrn ClearBackground
extrn DrawRectangle

section '.text' executable

_start:
    mov rdi, 800
    mov rsi, 800
    mov rdx, title
    call InitWindow

.loop:
    call WindowShouldClose
    test rax, rax
    jnz .over

    call BeginDrawing

        mov rdi, 0xFF0000FF
        call ClearBackground

        mov rdi, 100
        mov rsi, 100
        mov rax, 100
        mov rcx, 100
        mov r8, 0xFFFF0000
        call DrawRectangle

    call EndDrawing

    jmp .loop


.over:
    call CloseWindow
    mov rdi, 0
    call _exit

section '.data' writeable
    title db "Snakey", 0
