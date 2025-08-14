%include "asm_io.inc"

section .data
    output_message db "Square of ", 0
    output_result db " is: ", 0

section .text
    global _start

_start:
    mov ecx, 15 ; Inicializa o contador com 15

    loop_start:
        ; Calcula o quadrado do número atual
        mov eax, ecx
        imul eax, ecx

        ; Imprime a mensagem e o resultado
        mov ebx, output_message
        call print_string
        mov eax, ecx
        call print_int
        mov ebx, output_result
        call print_string
        mov eax, ecx
        call print_int
        call print_nl

        ; Incrementa o contador
        inc ecx

        ; Verifica se atingiu o limite superior (200)
        cmp ecx, 200
        jle loop_start

    ; Não modifique o código após este comentário
    popa
    mov eax, 0
    leave
    ret
