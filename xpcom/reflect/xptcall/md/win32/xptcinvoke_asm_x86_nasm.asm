; This Source Code Form is subject to the terms of the Mozilla Public
; License, v. 2.0. If a copy of the MPL was not distributed with this
; file, You can obtain one at http://mozilla.org/MPL/2.0/.

; Windows x86 XPTC invocation stub, in NASM syntax.

bits 32

extern @invoke_copy_to_stack@12
global _NS_InvokeByIndex

section .text
_NS_InvokeByIndex:
    push ebp
    mov ebp, esp

    mov edx, [ebp + 16]
    test edx, edx
    jz .no_params

    ; invoke_copy_to_stack uses __fastcall: ECX, EDX, then one stack argument.
    mov eax, edx
    shl eax, 3
    sub esp, eax
    mov ecx, esp
    push dword [ebp + 20]
    call @invoke_copy_to_stack@12

.no_params:
    mov ecx, [ebp + 8]
    push ecx
    mov edx, [ecx]
    mov eax, [ebp + 12]
    call [edx + eax * 4]

    mov esp, ebp
    pop ebp
    ret
