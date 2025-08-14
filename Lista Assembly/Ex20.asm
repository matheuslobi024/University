%include "asm_io.inc"

section .data
    prompt_ra db "Enter student's RA: ", 0
    prompt_name db "Enter first letter of student's name: ", 0
    prompt_grade1 db "Enter grade for evaluation 1: ", 0
    prompt_grade2 db "Enter grade for evaluation 2: ", 0
    prompt_grade3 db "Enter grade for evaluation 3: ", 0
    prompt_grade4 db "Enter grade for evaluation 4: ", 0
    prompt_absences db "Enter number of absences: ", 0
    output_header db "RA | Name | Average | Attendance | Status", 0
    output_format db "%d | %c | %.2f | %.2f%% | %s", 10, 0
    status_approved db "Approved", 0
    status_rejected db "Rejected", 0

section .bss
    ra resd 1
    name resb 1
    grade1 resd 1
    grade2 resd 1
    grade3 resd 1
    grade4 resd 1
    absences resd 1
    average resd 1
    attendance resd 1

section .text
    global _start

_start:
    ; Solicita o RA do aluno
    mov eax, prompt_ra
    call print_string
    call read_int
    mov [ra], eax

    ; Solicita a primeira letra do nome do aluno
    mov eax, prompt_name
    call print_string
    call read_char
    mov [name], al

    ; Solicita as notas das avaliações
    mov eax, prompt_grade1
    call print_string
    call read_float
    mov [grade1], eax

    mov eax, prompt_grade2
    call print_string
    call read_float
    mov [grade2], eax

    mov eax, prompt_grade3
    call print_string
    call read_float
    mov [grade3], eax

    mov eax, prompt_grade4
    call print_string
    call read_float
    mov [grade4], eax

    ; Solicita o número de faltas
    mov eax, prompt_absences
    call print_string
    call read_int
    mov [absences], eax

    ; Calcula a média
    mov eax, [grade1]
    add eax, [grade2]
    add eax, [grade3]
    add eax, [grade4]
    mov edx, 4
    idiv edx
    mov [average], eax

    ; Calcula a porcentagem de frequência
    mov eax, 72
    sub eax, [absences]
    imul eax, 100
    idiv 72
    mov [attendance], eax

    ; Verifica a situação do aluno
    mov eax, [attendance]
    cmp eax, 70
    jl rejected
    mov eax, [average]
    cmp eax, 7
    jl rejected
    jmp approved

rejected:
    mov eax, status_rejected
    jmp print_output

approved:
    mov eax, status_approved
    jmp print_output

print_output:
    mov ebx, [ra]
    mov ecx, [name]
    mov edx, [average]
    mov esi, [attendance]
    mov edi, eax
    mov eax, output_format
    call print_formatted_output

    ; Não modifique o código após este comentário
    popa
    mov eax, 0
    leave
    ret
