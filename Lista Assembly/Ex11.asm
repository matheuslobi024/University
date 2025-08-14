%include "asm_io.inc"

section .data
    prompt_input db "Enter a positive integer (negative to exit): ", 0
    output_max db "Maximum value: ", 0
    output_min db "Minimum value: ", 0

section .bss
    value resd 1
    max_value resd 1
    min_value resd 1
    first_iteration resb 1 ; Flag para controlar a primeira iteração

section .text
    global _start

_start:
    mov byte [first_iteration], 1  ; Inicializa a flag de primeira iteração com 1

input_loop:
    ; Solicita ao usuário para fornecer um número
    mov eax, prompt_input
    call print_string

    ; Lê o valor fornecido pelo usuário
    call read_int
    mov [value], eax

    ; Verifica se o valor é negativo para sair do loop
    cmp eax, 0
    jl end_program

    ; Compara com o valor máximo atual
    cmp byte [first_iteration], 1
    je first_iteration_check
    cmp eax, [max_value]
    jle not_greater_than_max
first_iteration_check:
    ; Se for a primeira iteração ou maior que o valor máximo atual, atualiza o valor máximo
    mov eax, [value]
    mov [max_value], eax
not_greater_than_max:

    ; Compara com o valor mínimo atual
    cmp byte [first_iteration], 1
    je first_iteration_check2
    cmp eax, [min_value]
    jge not_less_than_min
first_iteration_check2:
    ; Se for a primeira iteração ou menor que o valor mínimo atual, atualiza o valor mínimo
    mov eax, [value]
    mov [min_value], eax
not_less_than_min:

    ; Atualiza a flag de primeira iteração para 0 após a primeira iteração
    mov byte [first_iteration], 0

    ; Volta ao início do loop
    jmp input_loop

end_program:
    ; Imprime o maior e o menor valor
    mov eax, output_max
    call print_string
    mov eax, [max_value]
    call print_int
    call print_nl

    mov eax, output_min
    call print_string
    mov eax, [min_value]
    call print_int
    call print_nl

    ; Não modifique o código após este comentário
    popa
    mov eax, 0
    leave
    ret
%include "asm_io.inc"

section .data
    prompt_input db "Enter a positive integer (negative to exit): ", 0
    output_max db "Maximum value: ", 0
    output_min db "Minimum value: ", 0

section .bss
    value resd 1
    max_value resd 1
    min_value resd 1
    first_iteration resb 1 ; Flag para controlar a primeira iteração

section .text
    global _start

_start:
    mov byte [first_iteration], 1  ; Inicializa a flag de primeira iteração com 1

input_loop:
    ; Solicita ao usuário para fornecer um número
    mov eax, prompt_input
    call print_string

    ; Lê o valor fornecido pelo usuário
    call read_int
    mov [value], eax

    ; Verifica se o valor é negativo para sair do loop
    cmp eax, 0
    jl end_program

    ; Compara com o valor máximo atual
    cmp byte [first_iteration], 1
    je first_iteration_check
    cmp eax, [max_value]
    jle not_greater_than_max
first_iteration_check:
    ; Se for a primeira iteração ou maior que o valor máximo atual, atualiza o valor máximo
    mov eax, [value]
    mov [max_value], eax
not_greater_than_max:

    ; Compara com o valor mínimo atual
    cmp byte [first_iteration], 1
    je first_iteration_check2
    cmp eax, [min_value]
    jge not_less_than_min
first_iteration_check2:
    ; Se for a primeira iteração ou menor que o valor mínimo atual, atualiza o valor mínimo
    mov eax, [value]
    mov [min_value], eax
not_less_than_min:

    ; Atualiza a flag de primeira iteração para 0 após a primeira iteração
    mov byte [first_iteration], 0

    ; Volta ao início do loop
    jmp input_loop

end_program:
    ; Imprime o maior e o menor valor
    mov eax, output_max
    call print_string
    mov eax, [max_value]
    call print_int
    call print_nl

    mov eax, output_min
    call print_string
    mov eax, [min_value]
    call print_int
    call print_nl

    ; Não modifique o código após este comentário
    popa
    mov eax, 0
    leave
    ret
