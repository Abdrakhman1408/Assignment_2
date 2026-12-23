; Assignment 2: Register and Memory Operations Analyzer
; NASM x86-64, SASM (режим x64). BP = место для breakpoint.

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
    mov rbp, rsp                ; для корректной отладки в SASM
    push rbx                    ; RBX нужно сохранить для вызывающего кода

    ; ===== 1. Регистры =====
    mov rax, [value_a]
    mov rbx, [value_b]
    mov rcx, [value_c]
    nop                         ; BP1: RAX=100, RBX=250, RCX=500
    mov al, [byte_data]         ; меняет только младший байт RAX
    mov dx, [word_data]         ; меняет только младшие 16 бит RDX
    nop                         ; BP2: AL=0x3A, DX=0x1234

    ; Связь RAX / EAX / AX / AH / AL
    mov rax, 0x123456789ABCDEF0
    nop                         ; BP3: EAX=0x9ABCDEF0, AX=0xDEF0, AH=0xDE, AL=0xF0
    mov al, 0x55
    nop                         ; BP4: RAX=0x123456789ABCDE55
    mov ax, 0x1122
    nop                         ; BP5: RAX=0x123456789ABC1122
    mov eax, 0xAABBCCDD         ; запись в 32 бита обнуляет старшие 32
    nop                         ; BP6: RAX=0x00000000AABBCCDD

    ; Та же структура у RBX, RCX, RDX
    mov rbx, 0x1111222233334444
    mov rcx, 0x5555666677778888
    mov rdx, 0x9999AAAABBBBCCCC
    nop                         ; BP7: EBX/BX/BH/BL и т.д.

    ; ===== 2. Адресация =====
    ; Регистровая и непосредственная (слева приёмник, справа источник)
    mov rax, rbx                ; регистр <- регистр
    mov rcx, 100                ; регистр <- константа
    mov rdx, 0x1234             ; регистр <- константа
    nop                         ; BP8

    ; Прямая
    mov rax, [numbers]          ; EA = numbers
    mov [direct_result], rax    ; 10

    ; Косвенная регистровая
    lea rbx, [numbers]          ; RBX = адрес массива
    mov rax, [rbx]              ; EA = RBX
    mov [indirect_result], rax  ; 10

    ; Базово-индексная: EA = база + индекс*8
    mov rcx, 2
    mov rax, [rbx + rcx*8]      ; EA = numbers + 16
    mov [indexed_result], rax   ; 30

    ; Смещение и индекс
    mov rax, [rbx + 8]          ; numbers[1], EA = numbers + 8
    mov [second_element], rax   ; 20
    mov rcx, 1
    mov rax, [rbx + rcx*8 + 8]  ; numbers[2], EA = numbers + 8 + 8
    mov [third_element], rax    ; 30
    mov rcx, 3
    mov rax, [rbx + rcx*8 + 8]  ; numbers[4], EA = numbers + 24 + 8
    mov [fifth_element], rax    ; 50
    nop                         ; BP9: проверить переменные

    ; ===== 3. Флаги =====
    mov rax, 25
    sub rax, 25
    nop                         ; BP10: RAX=0, ZF=1 CF=0 SF=0 OF=0

    mov ax, 3
    sub ax, 5
    nop                         ; BP11: AX=0xFFFE, ZF=0 CF=1 SF=1 OF=0

    mov al, 127
    add al, 1
    nop                         ; BP12: AL=0x80, ZF=0 CF=0 SF=1 OF=1

    ; ===== 4. Битовые операции =====
    mov al, [bit_a]
    and al, [bit_b]
    mov [and_result], al        ; 0x0C
    nop                         ; BP13

    mov al, [bit_a]
    or al, [bit_b]
    mov [or_result], al         ; 0x3F
    nop                         ; BP14

    mov al, [bit_a]
    xor al, [bit_b]
    mov [xor_result], al        ; 0x33
    nop                         ; BP15

    mov al, [bit_a]
    not al                      ; флаги не меняются
    mov [not_result], al        ; 0xC3
    nop                         ; BP16

    pop rbx
    xor eax, eax                ; код возврата 0
    ret
