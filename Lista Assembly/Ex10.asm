%include "asm_io.inc"

section .data
    prompt_input db "Enter a number (negative to exit): ", 0
    output_sum db "Sum: ", 0
    output_average db "Average: ", 0
    output_total_values db "Total values: ", 0

section .bss
    value resd 1
    sum resd 1
    total_values resd 1

section .text
    global _start

_start:
    mov eax, 0  ; Inicializa o somatório com 0
    mov ebx, 0  ; Inicializa o contador de valores com 0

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

    ; Adiciona o valor ao somatório
    add [sum], eax

    ; Incrementa o contador de valores
    inc [total_values]

    ; Volta ao início do loop
    jmp input_loop

end_program:
    ; Imprime o somatório, a média e o total de valores lidos
    mov eax, output_sum
    call print_string
    mov eax, [sum]
    call print_int
    call print_nl

    mov eax, output_average
    call print_string
    mov eax, [sum]
    cdq
    idiv dword [total_values]
    call print_int
    call print_nl

    mov eax, output_total_values
    call print_string
    mov eax, [total_values]
    call print_int
    call print_nl

    ; Não modifique o código após este comentário
    popa
    mov eax, 0
    leave
    ret
