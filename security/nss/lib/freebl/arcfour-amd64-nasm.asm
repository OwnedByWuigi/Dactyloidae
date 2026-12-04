; This Source Code Form is subject to the terms of the Mozilla Public
; License, v. 2.0. If a copy of the MPL was not distributed with this
; file, You can obtain one at http://mozilla.org/MPL/2.0/.

; AMD64 ARCFOUR implementation, ported from arcfour-amd64-masm.asm.
bits 64
default rel

global ARCFOUR

section .text
ARCFOUR:
    push rbp
    push rbx
    push rsi
    push rdi

    mov rbp, rcx
    mov rbx, rdx
    mov rsi, r8
    mov rdi, r9
    mov rcx, [rbp]
    mov rdx, [rbp + 8]
    add rbp, 16
    inc rcx
    and rcx, 0xff
    lea rbx, [rbx + rsi - 8]
    mov r9, rbx
    mov rax, [rbp + rcx*8]
    cmp rbx, rsi
    jl .tail

.blocks:
    add rsi, 8
    add rdi, 8
    mov r11, 8
.block_byte:
    add dl, al
    mov ebx, [rbp + rdx*8]
    mov [rbp + rcx*8], ebx
    add bl, al
    mov [rbp + rdx*8], eax
    inc cl
    mov eax, [rbp + rcx*8]
    mov r8b, [rbp + rbx*8]
    dec r11b
    ror r8, 8
    jnz .block_byte

    xor r8, [rsi - 8]
    cmp rsi, r9
    mov [rdi - 8], r8
    jle .blocks

.tail:
    add r9, 8
.tail_byte:
    cmp r9, rsi
    jle .done
    add dl, al
    mov ebx, [rbp + rdx*8]
    mov [rbp + rcx*8], ebx
    add bl, al
    mov [rbp + rdx*8], eax
    inc cl
    mov eax, [rbp + rcx*8]
    mov r8b, [rbp + rbx*8]
    xor r8b, [rsi]
    mov [rdi], r8b
    inc rsi
    inc rdi
    jmp .tail_byte

.done:
    dec rcx
    mov [rbp - 8], dl
    mov [rbp - 16], cl
    pop rdi
    pop rsi
    pop rbx
    pop rbp
    ret
ARCFOUR_end:

; Win64 unwind description for pushes of RBP, RBX, RSI and RDI.
section .xdata rdata align=4
ARCFOUR_unwind:
    db 1, 4, 4, 0
    db 4, 0x70
    db 3, 0x60
    db 2, 0x30
    db 1, 0x50

section .pdata rdata align=4
    dd ARCFOUR wrt ..imagebase
    dd ARCFOUR_end wrt ..imagebase
    dd ARCFOUR_unwind wrt ..imagebase
