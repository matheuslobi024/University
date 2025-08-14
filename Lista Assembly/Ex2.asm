%include "asm_io.inc"

section .data
    prompt_celsius db "Enter temperature in Celsius: ", 0
    output_fahrenheit db "Temperature in Fahrenheit: ", 0

section .bss
    celsius resd 1
    fahrenheit resd 1

section .text
    global _start

_start:
    ; Get temperature in Celsius
    mov eax, prompt_celsius
    call print_string
    call read_float
    mov [celsius], eax

    ; Convert to Fahrenheit: F = (9 * C + 160) / 5
    mov eax, 9
    imul eax, [celsius]
    add eax, 160
    mov ebx, 5
    idiv ebx
    mov [fahrenheit], eax

    ; Print the result
    mov eax, output_fahrenheit
    call print_string
    mov eax, [fahrenheit]
    call print_int
    call print_nl

    ; Não modifique o código após este comentário
    popa
    mov eax, 0
    leave
    ret
