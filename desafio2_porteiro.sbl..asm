section .data
    testes dw 15, 18, 20, 18, 10  ; Array de números para testar
    num_testes equ 5              ; Quantidade de testes

section .text
    global _start

_start:
    mov esi, testes   ; Ponteiro para array
    mov ecx, num_testes ; Contador
    
loop_teste:
    mov ax, [esi]     ; Carrega número atual
    
    cmp ax, 18
    je encontrou
    
    ; Próximo número
    add esi, 2
    loop loop_teste
    
    ; Nenhum número era 18
    mov ax, 0
    jmp fim

encontrou:
    mov ax, 1         ; Encontrou pelo menos um 18

fim:
    ; AX contém 1 se encontrou, 0 se não
    mov ebx, eax
    mov eax, 1
    int 0x80