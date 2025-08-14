%include "asm_io.inc"

section .data
    prompt_input db "Enter an integer (0 to exit): ", 0
    output_average db "The average of multiples of 3 is: ", 0

section .bss
    total_sum resd 1
    count resd 1
    input resd 1

section .text
    global _start

_start:
    ; Inicializa as variáveis
    mov dword [total_sum], 0
    mov dword [count], 0

input_loop:
    ; Solicita um número inteiro do teclado
    mov eax, prompt_input
    call print_string
    call read_int
    mov [input], eax

    ; Verifica se o número é zero (para encerrar)
    cmp eax, 0
    je exit_program

    ; Verifica se o número é múltiplo de 3
    test eax, 2
    jnz not_multiple_of_3

    ; Adiciona o número ao somatório e incrementa a contagem
    add dword [total_sum], eax
    inc dword [count]

not_multiple_of_3:
    ; Continua o loop
    jmp input_loop

exit_program:
    ; Verifica se houve números múltiplos de 3 para calcular a média
    cmp dword [count], 0
    je no_multiples

    ; Calcula a média dos números múltiplos de 3
    mov eax, [total_sum]
    cdq
    idiv dword [count]

    ; Imprime o resultado
    mov eax, output_average
    call print_string
    mov eax, edx
    call print_int
    call print_nl
    jmp end_program

no_multiples:
    ; Caso não haja números múltiplos de 3
    mov eax, output_average
    call print_string
    mov eax, 0
    call print_int
    call print_nl

end_program:
    ; Não modifique o código após este comentário
    popa
    mov eax, 0
    leave
    ret
