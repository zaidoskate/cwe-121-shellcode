section .text               ; segmento TEXT
global _start               ; punto de entrada del ELF

_start:
    jmp short dummy          ; 1. salto a un dummy con el call

imprimir_str:                ; 3. syscall write()
    pop ecx                  ; ecx => "you win!"
    mov al, 4                ; syscall write: #4
    xor ebx, ebx
    inc ebx                  ; stdout filedescriptor: #1
    xor edx, edx
    mov dl, 14                ; longitud "you win!\0": 9
    int 0x80                 ; write(1, string, 9)

    mov al, 1                ; syscall exit: #1
    dec ebx                  ; ebx = 0
    int 0x80                 ; exit(0)

dummy:
    call imprimir_str         ; 2. llamo al código encargado de imprimir el mensaje
                              ; antes de saltar apila dirección de "you win!\v"
                              ; para retornar luego del call
    db 'ganaste Zaid!', 0x0b
