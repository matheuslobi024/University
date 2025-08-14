%include "asm_io.inc"

section .data
    prompt_car_type db "Enter the car type (A, B, or C): ", 0
    prompt_distance db "Enter the distance traveled in km: ", 0
    output_consumption db "The estimated consumption is: ", 0

section .bss
    car_type resb 1
    distance resd 1

section .text
    global _start

_start:
    ; Solicita o tipo de carro (A, B ou C) do teclado
    mov eax, prompt_car_type
    call print_string
    call read_char
    mov [car_type], al

    ; Solicita o percurso rodado em km do teclado
    mov eax, prompt_distance
    call print_string
    call read_int
    mov [distance], eax

    ; Calcula o consumo estimado com base no tipo de carro
    mov eax, 0 ; Valor padrão para tipo de carro inválido
    cmp byte [car_type], 'A'
    je type_A
    cmp byte [car_type], 'B'
    je type_B
    cmp byte [car_type], 'C'
    je type_C

type_A:
    mov eax, 8 ; Consumo estimado para o tipo A
    jmp calculate_consumption

type_B:
    mov eax, 9 ; Consumo estimado para o tipo B
    jmp calculate_consumption

type_C:
    mov eax, 12 ; Consumo estimado para o tipo C

calculate_consumption:
    ; Calcula o consumo estimado
    mov ebx, [distance]
    imul ebx, eax

    ; Imprime o resultado
    mov eax, output_consumption
    call print_string
    mov eax, ebx
    call print_int
    call print_nl

    ; Não modifique o código após este comentário
    popa
    mov eax, 0
    leave
    ret
