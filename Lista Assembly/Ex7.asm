%include "asm_io.inc"

section .data
    prompt_lower db "Enter the lower limit of the interval: ", 0
    prompt_upper db "Enter the upper limit of the interval: ", 0
    output_even_numbers db "Even numbers in the interval: ", 0
    output_sum db "Sum of even numbers: ", 0

section .bss
    lower_limit resd 1
    upper_limit resd 1
    sum resd 1

section .text
    global _start

_start:
    ; Get the lower limit of the interval
    mov eax, prompt_lower
    call print_string
    call read_int
    mov [lower_limit], eax

    ; Get the upper limit of the interval
    mov eax, prompt_upper
    call print_string
    call read_int
    mov [upper_limit], eax

    ; Initialize sum to 0
    mov [sum], 0

    ; Calculate sum of even numbers in the interval
    mov eax, [lower_limit]
    inc eax ; Skip the lower limit
    calc_loop:
        cmp eax, [upper_limit]
        jg end_program

        ; Check if the number is even
        test eax, 1
        jnz not_even

        ; Add even number to the sum
        add [sum], eax

        not_even:
        ; Move to the next number
        inc eax
        jmp calc_loop

    end_program:
    ; Print the sum of even numbers
    mov eax, output_sum
    call print_string
    mov eax, [sum]
    call print_int
    call print_nl

    ; Não modifique o código após este comentário
    popa
    mov eax, 0
    leave
    ret
