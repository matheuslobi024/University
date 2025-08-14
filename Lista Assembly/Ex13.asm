%include "asm_io.inc"

section .data
    prompt_purchase_value db "Enter the purchase value of the product: ", 0
    output_sale_value db "The sale value of the product is: ", 0

section .bss
    purchase_value resd 1
    sale_value resd 1

section .text
    global _start

_start:
    ; Solicita o valor de compra do produto
    mov eax, prompt_purchase_value
    call print_string
    call read_int
    mov [purchase_value], eax

    ; Calcula o valor de venda com base nas condições dadas
    cmp [purchase_value], 20
    jl less_than_20
    ; Se o valor de compra for menor que 20, aplica um lucro de 45%
    mov eax, [purchase_value]
    imul eax, 45
    idiv dword 100
    add eax, [purchase_value]
    mov [sale_value], eax
    jmp print_result

less_than_20:
    ; Se o valor de compra for 20 ou mais, aplica um lucro de 30%
    mov eax, [purchase_value]
    imul eax, 30
    idiv dword 100
    add eax, [purchase_value]
    mov [sale_value], eax

print_result:
    ; Imprime o valor de venda do produto
    mov eax, output_sale_value
    call print_string
    mov eax, [sale_value]
    call print_int
    call print_nl

    ; Não modifique o código após este comentário
    popa
    mov eax, 0
    leave
    ret
