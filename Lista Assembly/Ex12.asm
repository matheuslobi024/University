%include "asm_io.inc"

section .data
    prompt_age db "Enter the worker's age: ", 0
    prompt_service_time db "Enter the worker's years of service: ", 0
    output_can_retire db "The worker can retire.", 0
    output_cannot_retire db "The worker cannot retire.", 0

section .bss
    age resd 1
    service_time resd 1

section .text
    global _start

_start:
    ; Solicita a idade do trabalhador
    mov eax, prompt_age
    call print_string
    call read_int
    mov [age], eax

    ; Solicita o tempo de serviço do trabalhador
    mov eax, prompt_service_time
    call print_string
    call read_int
    mov [service_time], eax

    ; Verifica as condições de aposentadoria
    cmp [age], 65
    jge can_retire

    cmp [service_time], 45
    jge can_retire

    cmp [age], 60
    jl cannot_retire

    cmp [service_time], 25
    jl cannot_retire

can_retire:
    ; O trabalhador pode se aposentar
    mov eax, output_can_retire
    call print_string
    jmp end_program

cannot_retire:
    ; O trabalhador não pode se aposentar
    mov eax, output_cannot_retire
    call print_string

end_program:
    ; Não modifique o código após este comentário
    popa
    mov eax, 0
    leave
    ret
