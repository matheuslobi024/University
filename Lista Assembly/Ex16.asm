%include "asm_io.inc"

section .data
    prompt_a db "Enter the value for side A: ", 0
    prompt_b db "Enter the value for side B: ", 0
    prompt_c db "Enter the value for side C: ", 0
    output_triangle db "These values can form a triangle.", 0
    output_not_triangle db "These values cannot form a triangle.", 0

section .bss
    side_a resd 1
    side_b resd 1
    side_c resd 1

section .text
    global _start

_start:
    ; Solicita os valores dos lados A, B e C do teclado
    mov eax, prompt_a
    call print_string
    call read_int
    mov [side_a], eax

    mov eax, prompt_b
    call print_string
    call read_int
    mov [side_b], eax

    mov eax, prompt_c
    call print_string
    call read_int
    mov [side_c], eax

    ; Verifica se os valores podem formar um triângulo
    mov eax, [side_a]
    add eax, [side_b]
    cmp eax, [side_c]

    mov ebx, [side_b]
    add ebx, [side_c]
    cmp ebx, [side_a]

    mov ecx, [side_c]
    add ecx, [side_a]
    cmp ecx, [side_b]

    ; Se todas as condições são atendidas, imprime que é possível formar um triângulo
    jae not_triangle
    jmp is_triangle

is_triangle:
    mov eax, output_triangle
    call print_string
    jmp end_program

not_triangle:
    mov eax, output_not_triangle
    call print_string

end_program:
    ; Não modifique o código após este comentário
    popa
    mov eax, 0
    leave
    ret
