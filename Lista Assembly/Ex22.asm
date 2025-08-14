%include "asm_io.inc"

section .data
    total_prize dd 520000.00
    winner1_percentage dd 0.36
    winner2_percentage dd 0.22

section .bss
    winner1_share resd 1
    winner2_share resd 1
    winner3_share resd 1

section .text
    global _start

_start:
    ; Calcula a quantia ganha pelo primeiro ganhador
    mov eax, total_prize
    mov ebx, winner1_percentage
    fild dword [eax]
    fimul dword [ebx]
    fistp dword [winner1_share]

    ; Calcula a quantia ganha pelo segundo ganhador
    mov eax, total_prize
    mov ebx, winner2_percentage
    fild dword [eax]
    fimul dword [ebx]
    fistp dword [winner2_share]

    ; Calcula a quantia ganha pelo terceiro ganhador
    mov eax, total_prize
    mov ebx, winner1_percentage
    fild dword [eax]
    fimul dword [ebx]
    sub dword [eax], [winner1_share]  ; subtrai a quantia do primeiro ganhador
    mov ebx, winner2_percentage
    fild dword [eax]
    fimul dword [ebx]
    fistp dword [winner3_share]

    ; Imprime os resultados
    mov eax, winner1_share
    call print_float
    call print_nl
    mov eax, winner2_share
    call print_float
    call print_nl
    mov eax, winner3_share
    call print_float
    call print_nl

    ; Não modifique o código após este comentário
    popa
    mov eax, 0
    leave
    ret
