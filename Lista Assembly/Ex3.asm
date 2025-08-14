%include "asm_io.inc"

section .data
    prompt_time db "Enter time in hours: ", 0
    prompt_velocity db "Enter average velocity in km/h: ", 0
    prompt_distance db "Enter distance in km: ", 0
    output_consumption db "Vehicle consumption is: ", 0

section .bss
    time resd 1
    velocity resd 1
    distance resd 1
    consumption resd 1

section .text
    global _start

_start:
    ; Get time in hours
    mov eax, prompt_time
    call print_string
    call read_float
    mov [time], eax

    ; Get average velocity
    mov eax, prompt_velocity
    call print_string
    call read_float
    mov [velocity], eax

    ; Get distance
    mov eax, prompt_distance
    call print_string
    call read_float
    mov [distance], eax

    ; Calculate consumption: Consumption = Distance / (Velocity * Time)
    mov eax, [velocity]
    imul eax, [time]
    mov ebx, [distance]
    idiv ebx
    mov [consumption], eax

    ; Print the result
    mov eax, output_consumption
    call print_string
    mov eax, [consumption]
    call print_float
    call print_nl

    ; Não modifique o código após este comentário
    popa
    mov eax, 0
    leave
    ret
