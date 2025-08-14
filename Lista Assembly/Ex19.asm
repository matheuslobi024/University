%include "asm_io.inc"

section .data
    prompt_age db "Enter age (-99 to exit): ", 0
    output_less_than_21 db "Total people less than 21 years old: ", 0
    output_more_than_50 db "Total people more than 50 years old: ", 0

section .bss
    count_less_than_21 resd 1
    count_more_than_50 resd 1
    age resd 1

section .text
    global _start

_start:
    ; Inicializa os contadores
    mov dword [count_less_than_21], 0
    mov dword [count_more_than_50], 0

input_loop:
    ; Solicita a idade da pessoa
    mov eax, prompt_age
    call print_string
    call read_int
    mov [age], eax

    ; Verifica se a idade é -99 para sair
    cmp eax, -99
    je exit_program

    ; Verifica a idade e incrementa o contador apropriado
    cmp eax, 21
    jl less_than_21
    cmp eax, 50
    jg more_than_50
    jmp input_loop

less_than_21:
    ; Incrementa o contador de pessoas com menos de 21 anos
    inc dword [count_less_than_21]
    jmp input_loop

more_than_50:
    ; Incrementa o contador de pessoas com mais de 50 anos
    inc dword [count_more_than_50]
    jmp input_loop

exit_program:
    ; Imprime o total de pessoas com menos de 21 anos
    mov eax, output_less_than_21
    call print_string
    mov eax, [count_less_than_21]
    call print_int
    call print_nl

    ; Imprime o total de pessoas com mais de 50 anos
    mov eax, output_more_than_50
    call print_string
    mov eax, [count_more_than_50]
    call print_int
    call print_nl

    ; Não modifique o código após este comentário
    popa
    mov eax, 0
    leave
    ret
