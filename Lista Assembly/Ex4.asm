%include "asm_io.inc"

section .data
    prompt_number db "Enter a number: ", 0
    output_half db "Half of the number is: ", 0

section .bss
    user_number resd 1
    half_number resd 1

section .text
    global _start

_start:
    ; Get user input
    mov eax, prompt_number
    call print_string
    call read_int
    mov [user_number], eax

    ; Check if the number is greater than 20
    mov eax, [user_number]
    cmp eax, 20
    jbe not_greater_than_20

    ; Calculate half of the number
    mov eax, [user_number]
    shr eax, 1
    mov [half_number], eax

    ; Print the result
    mov eax, output_half
    call print_string
    mov eax, [half_number]
    call print_int
    call print_nl

not_greater_than_20:
    ; Não modifique o código após este comentário
    popa
    mov eax, 0
    leave
    ret
