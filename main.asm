global _start

extern WriteFile
extern GetStdHandle

section .data
    a dq 2
    b dq -6
    message db "equation: 2*x-6=0", 13, 10, "result: x="
    sign db ' '
    result  db ' ', 13, 10
    len equ $ - message
    bytes_written dd 0

section .text
_start:
    sub rsp, 40
    mov rax, [rel b]
    neg rax
    cqo
    idiv qword [rel a]
    cmp rax, 0
    jge positive
    mov byte [rel sign], '-'
    neg rax
positive:
    add al, '0'
    mov [rel result], al
    mov ecx, -11
    call GetStdHandle
    mov rcx, rax
    lea rdx, [rel message]
    mov r8d, len
    lea r9, [rel bytes_written]
    mov qword [rsp + 32], 0
    call WriteFile
    xor eax, eax
    add rsp, 40
    ret
