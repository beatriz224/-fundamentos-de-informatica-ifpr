section .text
    global _start

_start:
    ; (100 + 50 - 30) * 2 / 10
    
    ; Primeiro: 100 + 50 - 30 = 120
    mov rax, 100      ; RAX = 100
    add rax, 50       ; RAX = 150
    sub rax, 30       ; RAX = 120
    
    ; Segundo: * 2
    mov rbx, 2        ; RBX = 2
    imul rax, rbx     ; RAX = 240
    
    ; Terceiro: / 10
    mov rbx, 10       ; RBX = 10
    cqo               ; Estende RAX para RDX:RAX
    idiv rbx          ; RAX = quociente (24), RDX = resto (0)
    
    ; Resultado em RAX = 24
    
    ; Exit
    mov rax, 60       ; sys_exit
    mov rdi, 24     ; status 0
    syscall