; Assignment 2 - Register and Memory Operations Analyzer
; Architecture: x86-64
; Assembler: NASM

section .data


section .bss


section .text
global main

main:
    push rbp
    mov rbp, rsp

    ; Register experiments will be implemented here

    xor eax, eax
    pop rbp
    ret