section .data
    contador db 5      ; Inicia em 5
    nova_linha db 0xA, 0xD  ; \n\r
    len_nova_linha equ $ - nova_linha

section .bss
    output resb 1      ; Buffer para output

section .text
    global _start

_start:
    mov ecx, [contador] ; Inicia contador em 5

loop_contagem:
    ; Converte número para ASCII
    mov eax, ecx
    add eax, '0'
    mov [output], eax
    
    ; Imprime o número
    mov eax, 4         ; sys_write
    mov ebx, 1         ; stdout
    mov ecx, output
    mov edx, 1
    int 0x80
    
    ; Imprime nova linha
    mov eax, 4
    mov ebx, 1
    mov ecx, nova_linha
    mov edx, len_nova_linha
    int 0x80
    
    ; Decrementa contador
    dec ecx
    
    ; Verifica se chegou a 0
    cmp ecx, 0
    jge loop_contagem  ; Continua se >= 0
    
fim:
    ; Finaliza programa
    mov eax, 1
    mov ebx, 0
    int 0x80