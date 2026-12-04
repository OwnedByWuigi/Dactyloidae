; This Source Code Form is subject to the terms of the Mozilla Public
; License, v. 2.0. If a copy of the MPL was not distributed with this
; file, You can obtain one at http://mozilla.org/MPL/2.0/.

; Windows x64 XPTC invocation stub, in NASM syntax.

bits 64
default rel

extern invoke_copy_to_stack
global XPTC__InvokebyIndex

section .text
XPTC__InvokebyIndex:
    push rbp
    mov rbp, rsp

    ; Save the incoming register arguments in the caller-provided home area.
    mov [rbp + 40], r9
    mov [rbp + 32], r8d
    mov [rbp + 24], edx
    mov [rbp + 16], rcx

    ; Describe push rbp and mov rbp,rsp to the Windows unwinder.
    sub rsp, 32

    ; There may be no parameters to copy.
    test r8d, r8d
    jz .no_params

    ; Build the stack area for the target method.
    mov eax, r8d
    or eax, 1
    shl rax, 3
    sub rsp, rax
    mov rcx, rsp
    mov edx, r8d
    mov r8, r9

    sub rsp, 40
    call invoke_copy_to_stack
    add rsp, 32

    ; Pass the first three stack arguments in registers as required by Win64.
    mov rdx, [rsp + 8]
    movsd xmm1, [rsp + 8]
    mov r8, [rsp + 16]
    movsd xmm2, [rsp + 16]
    mov r9, [rsp + 24]
    movsd xmm3, [rsp + 24]
    mov rcx, [rbp + 16]

.no_params:
    mov r11, [rcx]
    mov eax, [rbp + 24]
    call [r11 + rax * 8]

    lea rsp, [rbp]
    pop rbp
    ret
XPTC__InvokebyIndex_end:

section .xdata rdata align=4
XPTC__InvokebyIndex_unwind:
    ; Version 1, 4-byte prologue, two unwind codes, frame register RBP.
    db 1, 4, 2, 0x50
    db 4, 3                 ; UWOP_SET_FPREG at offset 4
    db 1, 0x50              ; UWOP_PUSH_NONVOL RBP at offset 1

section .pdata rdata align=4
    dd XPTC__InvokebyIndex wrt ..imagebase
    dd XPTC__InvokebyIndex_end wrt ..imagebase
    dd XPTC__InvokebyIndex_unwind wrt ..imagebase
