%include "asm_io.inc"

section .data
    prompt_number db "Enter a number (<= 0 to exit): ", 0
    output_perfect_square db "Perfect square!", 0
    output_not_perfect_square db "Not a perfect square.", 0

section .bss
    number resd 1

section .text
    global _start

_start:
input_loop:
    ; Solicita um número do teclado
    mov eax, prompt_number
    call print_string
    call read_int
    mov [number], eax

    ; Verifica se o número é um quadrado perfeito
    cmp [number], 0
    jle end_program ; Se o número for menor ou igual a zero, encerra o programa

    ; Calcula a raiz quadrada do número
    mov eax, [number]
    fild dword [eax]
    fsqrt

    ; Converte a raiz quadrada para inteiro
    fistp dword [eax]

    ; Compara o quadrado da raiz com o número original
    imul eax, eax
    cmp eax, [number]

    ; Imprime o resultado
    je perfect_square
    jmp not_perfect_square

perfect_square:
    ; Imprime que é um quadrado perfeito
    mov eax, output_perfect_square
    call print_string
    jmp input_loop

not_perfect_square:
    ; Imprime que não é um quadrado perfeito
    mov eax, output_not_perfect_square
    call print_string
    jmp input_loop

end_program:
    ; Não modifique o código após este comentário
    popa
    mov eax, 0
    leave
    ret
