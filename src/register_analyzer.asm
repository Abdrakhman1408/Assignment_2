
default rel

section .data
    value_a     dq 100
    value_b     dq 250
    value_c     dq 500
    byte_data   db 0x3A
    word_data   dw 0x1234
    numbers     dq 10, 20, 30, 40, 50
    bit_a       db 0x3C
    bit_b       db 0x0F

section .bss
    direct_result    resq 1
    indirect_result  resq 1
    indexed_result   resq 1
    second_element   resq 1
    third_element    resq 1
    fifth_element    resq 1
    and_result       resb 1
    or_result        resb 1
    xor_result       resb 1
    not_result       resb 1

section .text
    global main

main:
    mov rbp, rsp
    push rbx

    mov rax, [value_a]
    mov rbx, [value_b]
    mov rcx, [value_c]
    nop
    mov al, [byte_data]
    mov dx, [word_data]
    nop

    mov rax, 0x123456789ABCDEF0
    nop
    mov al, 0x55
    nop
    mov ax, 0x1122
    nop
    mov eax, 0xAABBCCDD
    nop

    mov rbx, 0x1111222233334444
    mov rcx, 0x5555666677778888
    mov rdx, 0x9999AAAABBBBCCCC
    nop

    mov rax, rbx
    mov rcx, 100
    mov rdx, 0x1234
    nop

    mov rax, [numbers]
    mov [direct_result], rax

    lea rbx, [numbers]
    mov rax, [rbx]
    mov [indirect_result], rax

    mov rcx, 2
    mov rax, [rbx + rcx*8]
    mov [indexed_result], rax

    mov rax, [rbx + 8]
    mov [second_element], rax
    mov rcx, 1
    mov rax, [rbx + rcx*8 + 8]
    mov [third_element], rax
    mov rcx, 3
    mov rax, [rbx + rcx*8 + 8]
    mov [fifth_element], rax
    nop

    mov rax, 25
    sub rax, 25
    nop

    mov ax, 3
    sub ax, 5
    nop

    mov al, 127
    add al, 1
    nop

    mov al, [bit_a]
    and al, [bit_b]
    mov [and_result], al
    nop

    mov al, [bit_a]
    or al, [bit_b]
    mov [or_result], al
    nop

    mov al, [bit_a]
    xor al, [bit_b]
    mov [xor_result], al
    nop

    mov al, [bit_a]
    not al
    mov [not_result], al
    nop

    pop rbx
    xor eax, eax
    ret
