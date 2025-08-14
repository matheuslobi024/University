%include "asm_io.inc"

section .data
    prompt_degrau db "Digite a altura de um degrau (em centímetros): ", 0
    prompt_altura db "Digite a altura desejada (em centímetros): ", 0
    resultado_msg db "Você precisará subir ", 0

section .bss
    altura_degrau resd 1
    altura_desejada resd 1
    resultado resd 1

section .text
    global _start

_start:
    ; Solicita a altura de um degrau ao usuário
    mov eax, prompt_degrau
    call print_string
    call read_int
    mov [altura_degrau], eax

    ; Solicita a altura desejada ao usuário
    mov eax, prompt_altura
    call print_string
    call read_int
    mov [altura_desejada], eax

    ; Calcula quantos degraus o usuário deverá subir
    mov eax, [altura_desejada]
    mov ebx, [altura_degrau]
    idiv ebx
    mov [resultado], eax

    ; Imprime o resultado
    mov eax, resultado_msg
    call print_string
    mov eax, [resultado]
    call print_int
    call print_string
    mov eax, " degraus."
    call print_string
    call print_nl

    ; Não modifique o código após este comentário
    popa
    mov eax, 0
    leave
    ret
