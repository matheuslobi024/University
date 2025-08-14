%include "asm_io.inc"

section .data
    prompt_number db "Enter a number: ", 0
    output_triangular db "The number is triangular!", 0
    output_not_triangular db "The number is not triangular.", 0

section .bss
    number resd 1

section .text
    global _start

_start:
    ; Solicita um número do teclado
    mov eax, prompt_number
    call print_string
    call read_int
    mov [number], eax

    ; Calcula a raiz cúbica do número
    mov eax, [number]
    fild dword [eax]
    fsqrt
    fstp st0 ; Remove a raiz quadrada da pilha

    ; Converte a raiz quadrada para inteiro
    fistp dword [eax]

    ; Calcula o cubo da raiz
    imul eax, eax
    imul eax, eax

    ; Verifica se o resultado é igual ao número original
    cmp eax, [number]

    ; Imprime o resultado
    je is_triangular
    jmp not_triangular

is_triangular:
    ; Imprime que o número é triangular
    mov eax, output_triangular
    call print_string
    jmp end_program

not_triangular:
    ; Imprime que o número não é triangular
    mov eax, output_not_triangular
    call print_string
    jmp end_program

end_program:
    ; Não modifique o código após este comentário
    popa
    mov eax, 0
    leave
    ret
