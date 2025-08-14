%include "asm_io.inc"

section .data
    prompt_hourly_rate db "Enter the hourly rate: ", 0
    prompt_num_classes db "Enter the number of classes taught: ", 0
    prompt_inss_discount db "Enter the INSS discount percentage: ", 0
    output_salary db "The net salary of the professor is: ", 0

section .bss
    hourly_rate resd 1
    num_classes resd 1
    inss_discount resd 1
    gross_salary resd 1
    inss_amount resd 1
    net_salary resd 1

section .text
    global _start

_start:
    ; Get hourly rate
    mov eax, prompt_hourly_rate
    call print_string
    call read_float
    mov [hourly_rate], eax

    ; Get number of classes
    mov eax, prompt_num_classes
    call print_string
    call read_int
    mov [num_classes], eax

    ; Get INSS discount percentage
    mov eax, prompt_inss_discount
    call print_string
    call read_float
    mov [inss_discount], eax

    ; Calculate gross salary
    mov eax, [hourly_rate]
    imul eax, [num_classes]
    mov [gross_salary], eax

    ; Calculate INSS amount
    mov eax, [inss_discount]
    mov ebx, 100
    imul eax, [gross_salary]
    idiv ebx
    mov [inss_amount], eax

    ; Calculate net salary
    mov eax, [gross_salary]
    sub eax, [inss_amount]
    mov [net_salary], eax

    ; Print the result
    mov eax, output_salary
    call print_string
    mov eax, [net_salary]
    call print_int
    call print_nl

    ; Não modifique o código após este comentário
    popa
    mov eax, 0
    leave
    ret
