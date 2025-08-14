%include "asm_io.inc"

section .data
    prompt_weight db "Enter weight in kg: ", 0
    prompt_height db "Enter height in meters: ", 0
    output_message db "Your BMI is %.2f. Classification: %s", 10, 0

section .bss
    weight resd 1
    height resd 1
    bmi resd 1

section .text
    global _start

_start:
    ; Solicita o peso da pessoa
    mov eax, prompt_weight
    call print_string
    call read_float
    mov [weight], eax

    ; Solicita a altura da pessoa
    mov eax, prompt_height
    call print_string
    call read_float
    mov [height], eax

    ; Calcula o IMC
    mov eax, [weight]
    mov ebx, [height]
    imul ebx
    div ebx
    mov [bmi], eax

    ; Classifica o IMC
    mov eax, [bmi]
    cmp eax, 18
    jl below_normal
    cmp eax, 25
    jl healthy
    cmp eax, 30
    jl excess_weight
    cmp eax, 35
    jl obesity_1
    cmp eax, 40
    jl obesity_2
    jmp obesity_3

below_normal:
    mov eax, [bmi]
    mov ebx, output_message
    mov ecx, "Below Normal"
    jmp print_output

healthy:
    mov eax, [bmi]
    mov ebx, output_message
    mov ecx, "Healthy"
    jmp print_output

excess_weight:
    mov eax, [bmi]
    mov ebx, output_message
    mov ecx, "Excess Weight"
    jmp print_output

obesity_1:
    mov eax, [bmi]
    mov ebx, output_message
    mov ecx, "Obesity Grade 1"
    jmp print_output

obesity_2:
    mov eax, [bmi]
    mov ebx, output_message
    mov ecx, "Obesity Grade 2 (Severe)"
    jmp print_output

obesity_3:
    mov eax, [bmi]
    mov ebx, output_message
    mov ecx, "Obesity Grade 3 (Morbid)"
    jmp print_output

print_output:
    mov eax, ebx
    call print_string
    mov eax, [bmi]
    call print_float
    mov eax, ecx
    call print_string

    ; Não modifique o código após este comentário
    popa
    mov eax, 0
    leave
    ret
