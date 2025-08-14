%include "asm_io.inc"

section .data
    prompt db "Digite um número de três dígitos (100 a 999): ", 0
    reversed_number_message db "Número invertido: ", 0

section .bss
    input_number resd 1
    reversed_number resd 1

section .text
    global _start

_start:
    ; Solicita o número ao usuário
    mov eax, prompt
    call print_string
    call read_int
    mov [input_number], eax

    ; Verifica se o número está no intervalo correto
    cmp eax, 100
    jl  _start
    cmp eax, 999
    jg  _start

    ; Inverte os dígitos do número
    mov eax, [input_number]
    mov ecx, 10
    mov ebx, 0

reverse_loop:
    imul edx, ecx, ebx
    idiv eax, ecx
    add ebx, edx
    cmp eax, 0
    jne reverse_loop

    ; Armazena o número invertido
    mov [reversed_number], ebx

    ; Imprime o número invertido
    mov eax, reversed_number_message
    call print_string
    mov eax, [reversed_number]
    call print_int
    call print_nl

    ; Não modifique o código após este comentário
    popa
    mov eax, 0
    leave
    ret
