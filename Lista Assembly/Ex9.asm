%include "asm_io.inc"

section .data
    output_message db "The sum of the first 100 integers is: ", 0

section .text
    global _start

_start:
    mov ecx, 1  ; Inicializa o contador com 1
    mov eax, 0  ; Inicializa a soma com 0

    loop_start:
        ; Adiciona o número atual à soma
        add eax, ecx

        ; Incrementa o contador
        inc ecx

        ; Verifica se atingiu o limite de 100
        cmp ecx, 101
        jle loop_start

    ; Imprime o resultado
    mov ebx, output_message
    call print_string
    mov eax, eax
    call print_int
    call print_nl

    ; Não modifique o código após este comentário
    popa
    mov eax, 0
    leave
    ret
