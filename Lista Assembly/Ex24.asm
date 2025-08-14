%include "asm_io.inc"

section .data
    prompt db "Digite um número inteiro: ", 0
    result_message db "O resultado é: ", 0

section .bss
    input_number resd 1
    result resd 1

section .text
    global _start

_start:
    ; Solicita o número ao usuário
    mov eax, prompt
    call print_string
    call read_int
    mov [input_number], eax

    ; Calcula a soma do sucessor do triplo com o antecessor do dobro
    mov eax, [input_number]
    imul eax, 3         ; Triplo
    add eax, 1          ; Sucessor do triplo
    mov ebx, [input_number]
    imul ebx, 2         ; Dobro
    sub ebx, 1          ; Antecessor do dobro
    add eax, ebx        ; Soma

    ; Armazena o resultado
    mov [result], eax

    ; Imprime o resultado
    mov eax, result_message
    call print_string
    mov eax, [result]
    call print_int
    call print_nl

    ; Não modifique o código após este comentário
    popa
    mov eax, 0
    leave
    ret
