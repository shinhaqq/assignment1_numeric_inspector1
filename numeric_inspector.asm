section .data
    byte_value     db  0x2A
    word_value     dw  0x1234
    dword_value    dd  0x12345678
    qword_value    dq  0x1122334455667788
    first_number   dq  125
    second_number  dq  8
    signed_number  dq  -37

    MULTIPLIER     equ 3

section .bss
    saved_byte     resb 1
    saved_word     resw 1
    saved_dword    resd 1
    saved_qword    resq 1
    saved_first    resq 1
    saved_second   resq 1

    add_result     resq 1
    sub_result     resq 1
    mul_result     resq 1
    div_quotient   resq 1
    div_remainder  resq 1
    signed_result  resq 1

section .text
    global main

main:
    mov rbp, rsp
    movzx   rax, byte [byte_value]
    mov     byte [saved_byte], al

    movzx   rbx, word [word_value]
    mov     word [saved_word], bx

    mov     eax, dword [dword_value]
    mov     dword [saved_dword], eax

    mov     rcx, qword [qword_value]
    mov     qword [saved_qword], rcx

    mov     rax, qword [first_number]
    mov     qword [saved_first], rax

    mov     rbx, qword [second_number]
    mov     qword [saved_second], rbx

    mov     rax, qword [first_number]
    add     rax, qword [second_number]
    mov     qword [add_result], rax

    mov     rax, qword [first_number]
    sub     rax, qword [second_number]
    mov     qword [sub_result], rax

    mov     rax, qword [first_number]
    imul    rax, qword [second_number]
    mov     qword [mul_result], rax

    xor     rdx, rdx
    mov     rax, qword [first_number]
    mov     rcx, qword [second_number]
    div     rcx
    mov     qword [div_quotient], rax
    mov     qword [div_remainder], rdx

    mov     rax, qword [signed_number]
    add     rax, qword [second_number]
    mov     qword [signed_result], rax

    xor     rax, rax
     ret