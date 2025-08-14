%include "asm_io.inc"

section .data
    prompt_num1 db "Enter the first integer: ", 0
    prompt_num2 db "Enter the second integer: ", 0
    output_sum db "The sum is: ", 0

section .bss
    num1 resd 1
    num2 resd 1
    sum resd 1

section .text
    global _start

_start:
    ; Get the first integer
    mov eax, prompt_num1
    call print_string
    call read_int
    mov [num1], eax

    ; Get the second integer
    mov eax, prompt_num2
    call print_string
    call read_int
    mov [num2], eax

    ; Calculate the sum
    mov eax, [num1]
    add eax, [num2]
    mov [sum], eax

    ; Check if the sum is greater than 10
    mov eax, [sum]
    cmp eax, 10
    jbe not_greater_than_10

    ; Print the result
    mov eax, output_sum
    call print_string
    mov eax, [sum]
    call print_int
    call print_nl

not_greater_than_10:
    ; Não modifique o código após este comentário
    popa
    mov eax, 0
    leave
    ret
