%include "asm_io.inc"

section .data
    prompt_birth_year db "Enter the birth year: ", 0
    prompt_current_year db "Enter the current year: ", 0
    output_message db "Your age is: ", 0

section .bss
    birth_year resd 1
    current_year resd 1
    age resd 1

section .text
    global _start

_start:
    ; Get birth year
    mov eax, prompt_birth_year
    call print_string
    call read_int
    mov [birth_year], eax

    ; Get current year
    mov eax, prompt_current_year
    call print_string
    call read_int
    mov [current_year], eax

    ; Calculate age
    mov eax, [current_year]
    sub eax, [birth_year]
    mov [age], eax

    ; Print the result
    mov eax, output_message
    call print_string
    mov eax, [age]
    call print_int
    call print_nl

    ; Não modifique o código após este comentário
    popa
    mov eax, 0
    leave
    ret
