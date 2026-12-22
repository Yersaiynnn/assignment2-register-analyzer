; Assignment 2 - Register and Memory Operations Analyzer
; Architecture: x86-64


section .data
    ; Part A - Task 1: General-Purpose Registers
    value_a  dq 100
    value_b  dq 250
    value_c  dq 500
    byte_data db 0x3A
    word_data dw 0x1234
    numbers dq 10, 20, 30, 40, 50
    ; Stage 4 - Bitwise Operations
    bit_a db 0x3C
    bit_b db 0x0F

section .bss
    direct_result    resq 1
    indirect_result  resq 1
    indexed_result   resq 1
    second_element   resq 1
    third_element    resq 1
    fifth_element    resq 1
    ; Stage 3 - Processor Flags
    zero_result     resq 1
    borrow_result   resw 1
    overflow_result resb 1 

    ; Stage 4 - Bitwise Results
    and_result resb 1
    or_result  resb 1
    xor_result resb 1
    not_result resb 1
 
    section .text
    global main

main:
    push rbp
    mov rbp, rsp
    
    ; Part A - Task 1: Register Assignment
    mov rax, [rel value_a]
    mov rbx, [rel value_b]
    mov rcx, [rel value_c]
    mov al, [rel byte_data]
    mov dx, [rel word_data]
    ; Part A - Task 2: Register Relationships
    ; Initial value
    mov rax, 0x123456789ABCDEF0
    ; Modify the lowest 8 bits
    mov al, 0x55
    ; Modify the lowest 16 bits
    mov ax, 0x1122
    ; Modify the lowest 32 bits
    mov eax, 0xAABBCCDD

    ; =================================
    ; STAGE 2 - ADDRESSING MODES
    ; =================================

    ; Part A - Register Addressing
    mov rax, rbx

    ; Part A - Immediate Addressing
    mov rcx, 100
    mov rdx, 0x1234

    ; Task 1 - Direct Memory Addressing
    mov rax, [rel numbers]
    mov [rel direct_result], rax

    ; Task 2 - Register Indirect Addressing
    lea rbx, [rel numbers]
    mov rax, [rbx]
    mov [rel indirect_result], rax

    ; Task 3 - Based-Indexed Addressing
    mov rcx, 2
    mov rax, [rbx + rcx*8]
    mov [rel indexed_result], rax

    ; Task 4 - Displacement Addressing
    mov rax, [rbx + 8]
    mov [rel second_element], rax

    mov rax, [rbx + 16]
    mov [rel third_element], rax

    mov rax, [rbx + 32]
    mov [rel fifth_element], rax

    ; =================================
    ; STAGE 3 - PROCESSOR FLAGS
    ; =================================

    ; Part A - Zero Flag (ZF)
    mov rax, 25
    sub rax, 25
    mov [rel zero_result], rax

    ; Part B and C - Carry Flag (CF)
    ; and Sign Flag (SF)
    mov ax, 3
    sub ax, 5
    mov [rel borrow_result], ax

    ; Part D - Overflow Flag (OF)
    mov al, 127
    add al, 1
    mov [rel overflow_result], al
    
    ; =================================
    ; STAGE 4 - BITWISE OPERATIONS
    ; =================================

    ; Part A - AND
    mov al, [rel bit_a]
    and al, [rel bit_b]
    mov [rel and_result], al

    ; Part B - OR
    mov al, [rel bit_a]
    or al, [rel bit_b]
    mov [rel or_result], al

    ; Part C - XOR
    mov al, [rel bit_a]
    xor al, [rel bit_b]
    mov [rel xor_result], al

    ; Part D - NOT
    mov al, [rel bit_a]
    not al
    mov [rel not_result], al
    
    ;Program Termination 
    xor eax, eax
    
    pop rbp
    ret
