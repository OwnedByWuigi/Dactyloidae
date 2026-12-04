; LICENSE:
; This submission to NSS is to be made available under the terms of the
; Mozilla Public License, v. 2.0. You can obtain one at http:
; //mozilla.org/MPL/2.0/.
;###############################################################################
; Copyright(c) 2014, Intel Corp.
; Developers and authors:
; Shay Gueron and Vlad Krasnov
; Intel Corporation, Israel Development Centre, Haifa, Israel
; Please send feedback directly to crypto.feedback.alias@intel.com
; NASM syntax port. The MASM macro bodies were expanded and translated.
bits 64
default rel

section .rdata align=16
ALIGN 16
Lmask dd 0c0f0e0dh,0c0f0e0dh,0c0f0e0dh,0c0f0e0dh
Lmask192 dd 004070605h, 004070605h, 004070605h, 004070605h
Lmask256 dd 00c0f0e0dh, 00c0f0e0dh, 00c0f0e0dh, 00c0f0e0dh
Lcon1 dd 1,1,1,1
Lcon2 dd 1bh,1bh,1bh,1bh
section .text
global intel_aes_encrypt_ecb_128
global intel_aes_encrypt_ecb_192
global intel_aes_encrypt_ecb_256
global intel_aes_decrypt_ecb_128
global intel_aes_decrypt_ecb_192
global intel_aes_decrypt_ecb_256
global intel_aes_encrypt_init_128
global intel_aes_decrypt_init_128
global intel_aes_encrypt_init_192
global intel_aes_decrypt_init_192
global intel_aes_encrypt_init_256
global intel_aes_decrypt_init_256
global intel_aes_encrypt_cbc_128
global intel_aes_encrypt_cbc_192
global intel_aes_encrypt_cbc_256
global intel_aes_decrypt_cbc_128
global intel_aes_decrypt_cbc_192
global intel_aes_decrypt_cbc_256
global intel_aes_encrypt_ctr_128
global intel_aes_encrypt_ctr_192
global intel_aes_encrypt_ctr_256

intel_aes_encrypt_ecb_128:
xor     r9d, r9d
mov     r8,      [rsp + 1*8 + 8*4]
mov     r9d,   [rsp + 1*8 + 8*5]
sub     rsp, 3*16
movdqu  [rsp + 0*16], xmm6
movdqu  [rsp + 1*16], xmm7
movdqu  [rsp + 2*16], xmm8
.Lmasm_1_loop8:
cmp     r9d, 8*16
jb      .Lmasm_2_loop1
movdqu  xmm0, [0*16 + r8]
movdqu  xmm1, [1*16 + r8]
movdqu  xmm2, [2*16 + r8]
movdqu  xmm3, [3*16 + r8]
movdqu  xmm4, [4*16 + r8]
movdqu  xmm5, [5*16 + r8]
movdqu  xmm6, [6*16 + r8]
movdqu  xmm7, [7*16 + r8]
movdqu  xmm8, [0*16 + rcx]
pxor    xmm0, xmm8
pxor    xmm1, xmm8
pxor    xmm2, xmm8
pxor    xmm3, xmm8
pxor    xmm4, xmm8
pxor    xmm5, xmm8
pxor    xmm6, xmm8
pxor    xmm7, xmm8
movdqu  xmm8, [1*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [2*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [3*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [4*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [5*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [6*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [7*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [8*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [9*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [10*16 + rcx]
aesenclast  xmm0, xmm8
aesenclast  xmm1, xmm8
aesenclast  xmm2, xmm8
aesenclast  xmm3, xmm8
aesenclast  xmm4, xmm8
aesenclast  xmm5, xmm8
aesenclast  xmm6, xmm8
aesenclast  xmm7, xmm8
movdqu  [0*16 + rdx], xmm0
movdqu  [1*16 + rdx], xmm1
movdqu  [2*16 + rdx], xmm2
movdqu  [3*16 + rdx], xmm3
movdqu  [4*16 + rdx], xmm4
movdqu  [5*16 + rdx], xmm5
movdqu  [6*16 + rdx], xmm6
movdqu  [7*16 + rdx], xmm7
lea r8, [8*16 + r8]
lea rdx, [8*16 + rdx]
sub r9d, 8*16
jmp .Lmasm_1_loop8
.Lmasm_2_loop1:
cmp     r9d, 1*16
jb      .Lmasm_3_bail
movdqu  xmm0, [r8]
movdqu  xmm7, [0*16 + rcx]
pxor    xmm0, xmm7
movdqu  xmm7, [1*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [2*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [3*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [4*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [5*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [6*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [7*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [8*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [9*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [10*16 + rcx]
aesenclast xmm0, xmm7
movdqu  [rdx], xmm0
lea r8, [1*16 + r8]
lea rdx, [1*16 + rdx]
sub r9d, 1*16
jmp .Lmasm_2_loop1
.Lmasm_3_bail:
xor rax, rax
movdqu  xmm6, [rsp + 0*16]
movdqu  xmm7, [rsp + 1*16]
movdqu  xmm8, [rsp + 2*16]
add     rsp, 3*16
ret
intel_aes_encrypt_ecb_192:
xor     r9d, r9d
mov     r8,      [rsp + 1*8 + 8*4]
mov     r9d,   [rsp + 1*8 + 8*5]
sub     rsp, 3*16
movdqu  [rsp + 0*16], xmm6
movdqu  [rsp + 1*16], xmm7
movdqu  [rsp + 2*16], xmm8
.Lmasm_4_loop8:
cmp     r9d, 8*16
jb      .Lmasm_5_loop1
movdqu  xmm0, [0*16 + r8]
movdqu  xmm1, [1*16 + r8]
movdqu  xmm2, [2*16 + r8]
movdqu  xmm3, [3*16 + r8]
movdqu  xmm4, [4*16 + r8]
movdqu  xmm5, [5*16 + r8]
movdqu  xmm6, [6*16 + r8]
movdqu  xmm7, [7*16 + r8]
movdqu  xmm8, [0*16 + rcx]
pxor    xmm0, xmm8
pxor    xmm1, xmm8
pxor    xmm2, xmm8
pxor    xmm3, xmm8
pxor    xmm4, xmm8
pxor    xmm5, xmm8
pxor    xmm6, xmm8
pxor    xmm7, xmm8
movdqu  xmm8, [1*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [2*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [3*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [4*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [5*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [6*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [7*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [8*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [9*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [10*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [11*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [12*16 + rcx]
aesenclast  xmm0, xmm8
aesenclast  xmm1, xmm8
aesenclast  xmm2, xmm8
aesenclast  xmm3, xmm8
aesenclast  xmm4, xmm8
aesenclast  xmm5, xmm8
aesenclast  xmm6, xmm8
aesenclast  xmm7, xmm8
movdqu  [0*16 + rdx], xmm0
movdqu  [1*16 + rdx], xmm1
movdqu  [2*16 + rdx], xmm2
movdqu  [3*16 + rdx], xmm3
movdqu  [4*16 + rdx], xmm4
movdqu  [5*16 + rdx], xmm5
movdqu  [6*16 + rdx], xmm6
movdqu  [7*16 + rdx], xmm7
lea r8, [8*16 + r8]
lea rdx, [8*16 + rdx]
sub r9d, 8*16
jmp .Lmasm_4_loop8
.Lmasm_5_loop1:
cmp     r9d, 1*16
jb      .Lmasm_6_bail
movdqu  xmm0, [r8]
movdqu  xmm7, [0*16 + rcx]
pxor    xmm0, xmm7
movdqu  xmm7, [1*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [2*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [3*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [4*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [5*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [6*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [7*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [8*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [9*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [10*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [11*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [12*16 + rcx]
aesenclast xmm0, xmm7
movdqu  [rdx], xmm0
lea r8, [1*16 + r8]
lea rdx, [1*16 + rdx]
sub r9d, 1*16
jmp .Lmasm_5_loop1
.Lmasm_6_bail:
xor rax, rax
movdqu  xmm6, [rsp + 0*16]
movdqu  xmm7, [rsp + 1*16]
movdqu  xmm8, [rsp + 2*16]
add     rsp, 3*16
ret
intel_aes_encrypt_ecb_256:
xor     r9d, r9d
mov     r8,      [rsp + 1*8 + 8*4]
mov     r9d,   [rsp + 1*8 + 8*5]
sub     rsp, 3*16
movdqu  [rsp + 0*16], xmm6
movdqu  [rsp + 1*16], xmm7
movdqu  [rsp + 2*16], xmm8
.Lmasm_7_loop8:
cmp     r9d, 8*16
jb      .Lmasm_8_loop1
movdqu  xmm0, [0*16 + r8]
movdqu  xmm1, [1*16 + r8]
movdqu  xmm2, [2*16 + r8]
movdqu  xmm3, [3*16 + r8]
movdqu  xmm4, [4*16 + r8]
movdqu  xmm5, [5*16 + r8]
movdqu  xmm6, [6*16 + r8]
movdqu  xmm7, [7*16 + r8]
movdqu  xmm8, [0*16 + rcx]
pxor    xmm0, xmm8
pxor    xmm1, xmm8
pxor    xmm2, xmm8
pxor    xmm3, xmm8
pxor    xmm4, xmm8
pxor    xmm5, xmm8
pxor    xmm6, xmm8
pxor    xmm7, xmm8
movdqu  xmm8, [1*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [2*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [3*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [4*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [5*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [6*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [7*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [8*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [9*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [10*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [11*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [12*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [13*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [14*16 + rcx]
aesenclast  xmm0, xmm8
aesenclast  xmm1, xmm8
aesenclast  xmm2, xmm8
aesenclast  xmm3, xmm8
aesenclast  xmm4, xmm8
aesenclast  xmm5, xmm8
aesenclast  xmm6, xmm8
aesenclast  xmm7, xmm8
movdqu  [0*16 + rdx], xmm0
movdqu  [1*16 + rdx], xmm1
movdqu  [2*16 + rdx], xmm2
movdqu  [3*16 + rdx], xmm3
movdqu  [4*16 + rdx], xmm4
movdqu  [5*16 + rdx], xmm5
movdqu  [6*16 + rdx], xmm6
movdqu  [7*16 + rdx], xmm7
lea r8, [8*16 + r8]
lea rdx, [8*16 + rdx]
sub r9d, 8*16
jmp .Lmasm_7_loop8
.Lmasm_8_loop1:
cmp     r9d, 1*16
jb      .Lmasm_9_bail
movdqu  xmm0, [r8]
movdqu  xmm7, [0*16 + rcx]
pxor    xmm0, xmm7
movdqu  xmm7, [1*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [2*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [3*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [4*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [5*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [6*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [7*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [8*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [9*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [10*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [11*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [12*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [13*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [14*16 + rcx]
aesenclast xmm0, xmm7
movdqu  [rdx], xmm0
lea r8, [1*16 + r8]
lea rdx, [1*16 + rdx]
sub r9d, 1*16
jmp .Lmasm_8_loop1
.Lmasm_9_bail:
xor rax, rax
movdqu  xmm6, [rsp + 0*16]
movdqu  xmm7, [rsp + 1*16]
movdqu  xmm8, [rsp + 2*16]
add     rsp, 3*16
ret
intel_aes_decrypt_ecb_128:
xor     r9d, r9d
mov     r8,      [rsp + 1*8 + 8*4]
mov     r9d,   [rsp + 1*8 + 8*5]
sub     rsp, 3*16
movdqu  [rsp + 0*16], xmm6
movdqu  [rsp + 1*16], xmm7
movdqu  [rsp + 2*16], xmm8
.Lmasm_10_loop8:
cmp     r9d, 8*16
jb      .Lmasm_11_loop1
movdqu  xmm0, [0*16 + r8]
movdqu  xmm1, [1*16 + r8]
movdqu  xmm2, [2*16 + r8]
movdqu  xmm3, [3*16 + r8]
movdqu  xmm4, [4*16 + r8]
movdqu  xmm5, [5*16 + r8]
movdqu  xmm6, [6*16 + r8]
movdqu  xmm7, [7*16 + r8]
movdqu  xmm8, [0*16 + rcx]
pxor    xmm0, xmm8
pxor    xmm1, xmm8
pxor    xmm2, xmm8
pxor    xmm3, xmm8
pxor    xmm4, xmm8
pxor    xmm5, xmm8
pxor    xmm6, xmm8
pxor    xmm7, xmm8
movdqu  xmm8, [1*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [2*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [3*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [4*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [5*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [6*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [7*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [8*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [9*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [10*16 + rcx]
aesdeclast  xmm0, xmm8
aesdeclast  xmm1, xmm8
aesdeclast  xmm2, xmm8
aesdeclast  xmm3, xmm8
aesdeclast  xmm4, xmm8
aesdeclast  xmm5, xmm8
aesdeclast  xmm6, xmm8
aesdeclast  xmm7, xmm8
movdqu  [0*16 + rdx], xmm0
movdqu  [1*16 + rdx], xmm1
movdqu  [2*16 + rdx], xmm2
movdqu  [3*16 + rdx], xmm3
movdqu  [4*16 + rdx], xmm4
movdqu  [5*16 + rdx], xmm5
movdqu  [6*16 + rdx], xmm6
movdqu  [7*16 + rdx], xmm7
lea r8, [8*16 + r8]
lea rdx, [8*16 + rdx]
sub r9d, 8*16
jmp .Lmasm_10_loop8
.Lmasm_11_loop1:
cmp     r9d, 1*16
jb      .Lmasm_12_bail
movdqu  xmm0, [r8]
movdqu  xmm7, [0*16 + rcx]
pxor    xmm0, xmm7
movdqu  xmm7, [1*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [2*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [3*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [4*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [5*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [6*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [7*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [8*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [9*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [10*16 + rcx]
aesdeclast xmm0, xmm7
movdqu  [rdx], xmm0
lea r8, [1*16 + r8]
lea rdx, [1*16 + rdx]
sub r9d, 1*16
jmp .Lmasm_11_loop1
.Lmasm_12_bail:
xor rax, rax
movdqu  xmm6, [rsp + 0*16]
movdqu  xmm7, [rsp + 1*16]
movdqu  xmm8, [rsp + 2*16]
add     rsp, 3*16
ret
intel_aes_decrypt_ecb_192:
xor     r9d, r9d
mov     r8,      [rsp + 1*8 + 8*4]
mov     r9d,   [rsp + 1*8 + 8*5]
sub     rsp, 3*16
movdqu  [rsp + 0*16], xmm6
movdqu  [rsp + 1*16], xmm7
movdqu  [rsp + 2*16], xmm8
.Lmasm_13_loop8:
cmp     r9d, 8*16
jb      .Lmasm_14_loop1
movdqu  xmm0, [0*16 + r8]
movdqu  xmm1, [1*16 + r8]
movdqu  xmm2, [2*16 + r8]
movdqu  xmm3, [3*16 + r8]
movdqu  xmm4, [4*16 + r8]
movdqu  xmm5, [5*16 + r8]
movdqu  xmm6, [6*16 + r8]
movdqu  xmm7, [7*16 + r8]
movdqu  xmm8, [0*16 + rcx]
pxor    xmm0, xmm8
pxor    xmm1, xmm8
pxor    xmm2, xmm8
pxor    xmm3, xmm8
pxor    xmm4, xmm8
pxor    xmm5, xmm8
pxor    xmm6, xmm8
pxor    xmm7, xmm8
movdqu  xmm8, [1*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [2*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [3*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [4*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [5*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [6*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [7*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [8*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [9*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [10*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [11*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [12*16 + rcx]
aesdeclast  xmm0, xmm8
aesdeclast  xmm1, xmm8
aesdeclast  xmm2, xmm8
aesdeclast  xmm3, xmm8
aesdeclast  xmm4, xmm8
aesdeclast  xmm5, xmm8
aesdeclast  xmm6, xmm8
aesdeclast  xmm7, xmm8
movdqu  [0*16 + rdx], xmm0
movdqu  [1*16 + rdx], xmm1
movdqu  [2*16 + rdx], xmm2
movdqu  [3*16 + rdx], xmm3
movdqu  [4*16 + rdx], xmm4
movdqu  [5*16 + rdx], xmm5
movdqu  [6*16 + rdx], xmm6
movdqu  [7*16 + rdx], xmm7
lea r8, [8*16 + r8]
lea rdx, [8*16 + rdx]
sub r9d, 8*16
jmp .Lmasm_13_loop8
.Lmasm_14_loop1:
cmp     r9d, 1*16
jb      .Lmasm_15_bail
movdqu  xmm0, [r8]
movdqu  xmm7, [0*16 + rcx]
pxor    xmm0, xmm7
movdqu  xmm7, [1*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [2*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [3*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [4*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [5*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [6*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [7*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [8*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [9*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [10*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [11*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [12*16 + rcx]
aesdeclast xmm0, xmm7
movdqu  [rdx], xmm0
lea r8, [1*16 + r8]
lea rdx, [1*16 + rdx]
sub r9d, 1*16
jmp .Lmasm_14_loop1
.Lmasm_15_bail:
xor rax, rax
movdqu  xmm6, [rsp + 0*16]
movdqu  xmm7, [rsp + 1*16]
movdqu  xmm8, [rsp + 2*16]
add     rsp, 3*16
ret
intel_aes_decrypt_ecb_256:
xor     r9d, r9d
mov     r8,      [rsp + 1*8 + 8*4]
mov     r9d,   [rsp + 1*8 + 8*5]
sub     rsp, 3*16
movdqu  [rsp + 0*16], xmm6
movdqu  [rsp + 1*16], xmm7
movdqu  [rsp + 2*16], xmm8
.Lmasm_16_loop8:
cmp     r9d, 8*16
jb      .Lmasm_17_loop1
movdqu  xmm0, [0*16 + r8]
movdqu  xmm1, [1*16 + r8]
movdqu  xmm2, [2*16 + r8]
movdqu  xmm3, [3*16 + r8]
movdqu  xmm4, [4*16 + r8]
movdqu  xmm5, [5*16 + r8]
movdqu  xmm6, [6*16 + r8]
movdqu  xmm7, [7*16 + r8]
movdqu  xmm8, [0*16 + rcx]
pxor    xmm0, xmm8
pxor    xmm1, xmm8
pxor    xmm2, xmm8
pxor    xmm3, xmm8
pxor    xmm4, xmm8
pxor    xmm5, xmm8
pxor    xmm6, xmm8
pxor    xmm7, xmm8
movdqu  xmm8, [1*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [2*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [3*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [4*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [5*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [6*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [7*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [8*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [9*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [10*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [11*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [12*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [13*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [14*16 + rcx]
aesdeclast  xmm0, xmm8
aesdeclast  xmm1, xmm8
aesdeclast  xmm2, xmm8
aesdeclast  xmm3, xmm8
aesdeclast  xmm4, xmm8
aesdeclast  xmm5, xmm8
aesdeclast  xmm6, xmm8
aesdeclast  xmm7, xmm8
movdqu  [0*16 + rdx], xmm0
movdqu  [1*16 + rdx], xmm1
movdqu  [2*16 + rdx], xmm2
movdqu  [3*16 + rdx], xmm3
movdqu  [4*16 + rdx], xmm4
movdqu  [5*16 + rdx], xmm5
movdqu  [6*16 + rdx], xmm6
movdqu  [7*16 + rdx], xmm7
lea r8, [8*16 + r8]
lea rdx, [8*16 + rdx]
sub r9d, 8*16
jmp .Lmasm_16_loop8
.Lmasm_17_loop1:
cmp     r9d, 1*16
jb      .Lmasm_18_bail
movdqu  xmm0, [r8]
movdqu  xmm7, [0*16 + rcx]
pxor    xmm0, xmm7
movdqu  xmm7, [1*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [2*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [3*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [4*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [5*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [6*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [7*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [8*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [9*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [10*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [11*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [12*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [13*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [14*16 + rcx]
aesdeclast xmm0, xmm7
movdqu  [rdx], xmm0
lea r8, [1*16 + r8]
lea rdx, [1*16 + rdx]
sub r9d, 1*16
jmp .Lmasm_17_loop1
.Lmasm_18_bail:
xor rax, rax
movdqu  xmm6, [rsp + 0*16]
movdqu  xmm7, [rsp + 1*16]
movdqu  xmm8, [rsp + 2*16]
add     rsp, 3*16
ret
intel_aes_encrypt_init_128:
movdqu  xmm1, [rcx]
movdqu  [rdx], xmm1
movdqa  xmm2, xmm1
lea r8, Lcon1
movdqa  xmm0, [r8]
lea r8, Lmask
movdqa  xmm4, [r8]
mov r8, 8
Lenc_128_ks_loop:
lea rdx, [16 + rdx]
dec r8
pshufb  xmm2, xmm4
aesenclast  xmm2, xmm0
pslld   xmm0, 1
movdqa  xmm3, xmm1
pslldq  xmm3, 4
pxor    xmm1, xmm3
pslldq  xmm3, 4
pxor    xmm1, xmm3
pslldq  xmm3, 4
pxor    xmm1, xmm3
pxor    xmm1, xmm2
movdqu  [rdx], xmm1
movdqa  xmm2, xmm1
jne Lenc_128_ks_loop
lea r8, Lcon2
movdqa  xmm0, [r8]
pshufb  xmm2, xmm4
aesenclast  xmm2, xmm0
pslld   xmm0, 1
movdqa  xmm3, xmm1
pslldq  xmm3, 4
pxor    xmm1, xmm3
pslldq  xmm3, 4
pxor    xmm1, xmm3
pslldq  xmm3, 4
pxor    xmm1, xmm3
pxor    xmm1, xmm2
movdqu  [16 + rdx], xmm1
movdqa  xmm2, xmm1
pshufb  xmm2, xmm4
aesenclast  xmm2, xmm0
movdqa  xmm3, xmm1
pslldq  xmm3, 4
pxor    xmm1, xmm3
pslldq  xmm3, 4
pxor    xmm1, xmm3
pslldq  xmm3, 4
pxor    xmm1, xmm3
pxor    xmm1, xmm2
movdqu  [32 + rdx], xmm1
movdqa  xmm2, xmm1
ret
intel_aes_decrypt_init_128:
push    rdx
push    rcx
call    intel_aes_encrypt_init_128
pop     rcx
pop     rdx
movdqu  xmm0, [0*16 + rdx]
movdqu  xmm1, [10*16 + rdx]
movdqu  [10*16 + rdx], xmm0
movdqu  [0*16 + rdx], xmm1
movdqu  xmm0, [1*16 + rdx]
movdqu  xmm1, [(10-1)*16 + rdx]
aesimc  xmm0, xmm0
aesimc  xmm1, xmm1
movdqu  [(10-1)*16 + rdx], xmm0
movdqu  [1*16 + rdx], xmm1
movdqu  xmm0, [2*16 + rdx]
movdqu  xmm1, [(10-2)*16 + rdx]
aesimc  xmm0, xmm0
aesimc  xmm1, xmm1
movdqu  [(10-2)*16 + rdx], xmm0
movdqu  [2*16 + rdx], xmm1
movdqu  xmm0, [3*16 + rdx]
movdqu  xmm1, [(10-3)*16 + rdx]
aesimc  xmm0, xmm0
aesimc  xmm1, xmm1
movdqu  [(10-3)*16 + rdx], xmm0
movdqu  [3*16 + rdx], xmm1
movdqu  xmm0, [4*16 + rdx]
movdqu  xmm1, [(10-4)*16 + rdx]
aesimc  xmm0, xmm0
aesimc  xmm1, xmm1
movdqu  [(10-4)*16 + rdx], xmm0
movdqu  [4*16 + rdx], xmm1
movdqu  xmm0, [5*16 + rdx]
aesimc  xmm0, xmm0
movdqu  [5*16 + rdx], xmm0
ret
intel_aes_encrypt_init_192:
sub     rsp, 16*2
movdqu  [16*0 + rsp], xmm6
movdqu  [16*1 + rsp], xmm7
movdqu  xmm1, [rcx]
mov     r8, [16 + rcx]
movd    xmm3, r8d
movdqu  [rdx], xmm1
movdqa  xmm5, xmm3
lea r8, Lcon1
movdqu  xmm0, [r8]
lea r8, Lmask192
movdqu  xmm4, [r8]
mov r8, 4
Lenc_192_ks_loop:
movdqa  xmm2, xmm3
pshufb  xmm2, xmm4
aesenclast xmm2, xmm0
pslld   xmm0, 1
movdqa  xmm6, xmm1
movdqa  xmm7, xmm3
pslldq  xmm6, 4
pslldq  xmm7, 4
pxor    xmm1, xmm6
pxor    xmm3, xmm7
pslldq  xmm6, 4
pxor    xmm1, xmm6
pslldq  xmm6, 4
pxor    xmm1, xmm6
pxor    xmm1, xmm2
pshufd  xmm2, xmm1, 0ffh
pxor    xmm3, xmm2
movdqa  xmm6, xmm1
shufpd  xmm5, xmm1, 00h
shufpd  xmm6, xmm3, 01h
movdqu  [16 + rdx], xmm5
movdqu  [32 + rdx], xmm6
movdqa  xmm2, xmm3
pshufb  xmm2, xmm4
aesenclast  xmm2, xmm0
pslld   xmm0, 1
movdqa  xmm6, xmm1
movdqa  xmm7, xmm3
pslldq  xmm6, 4
pslldq  xmm7, 4
pxor    xmm1, xmm6
pxor    xmm3, xmm7
pslldq  xmm6, 4
pxor    xmm1, xmm6
pslldq  xmm6, 4
pxor    xmm1, xmm6
pxor    xmm1, xmm2
pshufd  xmm2, xmm1, 0ffh
pxor    xmm3, xmm2
movdqu  [48 + rdx], xmm1
movdqa  xmm5, xmm3
lea rdx, [48 + rdx]
dec r8
jnz Lenc_192_ks_loop
movdqu  [16 + rdx], xmm5
movdqu  xmm7, [16*1 + rsp]
movdqu  xmm6, [16*0 + rsp]
add rsp, 16*2
ret
intel_aes_decrypt_init_192:
push    rdx
push    rcx
call    intel_aes_encrypt_init_192
pop     rcx
pop     rdx
movdqu  xmm0, [0*16 + rdx]
movdqu  xmm1, [12*16 + rdx]
movdqu  [12*16 + rdx], xmm0
movdqu  [0*16 + rdx], xmm1
movdqu  xmm0, [1*16 + rdx]
movdqu  xmm1, [(12-1)*16 + rdx]
aesimc  xmm0, xmm0
aesimc  xmm1, xmm1
movdqu  [(12-1)*16 + rdx], xmm0
movdqu  [1*16 + rdx], xmm1
movdqu  xmm0, [2*16 + rdx]
movdqu  xmm1, [(12-2)*16 + rdx]
aesimc  xmm0, xmm0
aesimc  xmm1, xmm1
movdqu  [(12-2)*16 + rdx], xmm0
movdqu  [2*16 + rdx], xmm1
movdqu  xmm0, [3*16 + rdx]
movdqu  xmm1, [(12-3)*16 + rdx]
aesimc  xmm0, xmm0
aesimc  xmm1, xmm1
movdqu  [(12-3)*16 + rdx], xmm0
movdqu  [3*16 + rdx], xmm1
movdqu  xmm0, [4*16 + rdx]
movdqu  xmm1, [(12-4)*16 + rdx]
aesimc  xmm0, xmm0
aesimc  xmm1, xmm1
movdqu  [(12-4)*16 + rdx], xmm0
movdqu  [4*16 + rdx], xmm1
movdqu  xmm0, [5*16 + rdx]
movdqu  xmm1, [(12-5)*16 + rdx]
aesimc  xmm0, xmm0
aesimc  xmm1, xmm1
movdqu  [(12-5)*16 + rdx], xmm0
movdqu  [5*16 + rdx], xmm1
movdqu  xmm0, [6*16 + rdx]
aesimc  xmm0, xmm0
movdqu  [6*16 + rdx], xmm0
ret
intel_aes_encrypt_init_256:
sub     rsp, 16*2
movdqu  [16*0 + rsp], xmm6
movdqu  [16*1 + rsp], xmm7
movdqu  xmm1, [16*0 + rcx]
movdqu  xmm3, [16*1 + rcx]
movdqu  [16*0 + rdx], xmm1
movdqu  [16*1 + rdx], xmm3
lea r8, Lcon1
movdqu  xmm0, [r8]
lea r8, Lmask256
movdqu  xmm5, [r8]
pxor    xmm6, xmm6
mov r8, 6
Lenc_256_ks_loop:
movdqa  xmm2, xmm3
pshufb  xmm2, xmm5
aesenclast  xmm2, xmm0
pslld   xmm0, 1
movdqa  xmm4, xmm1
pslldq  xmm4, 4
pxor    xmm1, xmm4
pslldq  xmm4, 4
pxor    xmm1, xmm4
pslldq  xmm4, 4
pxor    xmm1, xmm4
pxor    xmm1, xmm2
movdqu  [16*2 + rdx], xmm1
pshufd  xmm2, xmm1, 0ffh
aesenclast  xmm2, xmm6
movdqa  xmm4, xmm3
pslldq  xmm4, 4
pxor    xmm3, xmm4
pslldq  xmm4, 4
pxor    xmm3, xmm4
pslldq  xmm4, 4
pxor    xmm3, xmm4
pxor    xmm3, xmm2
movdqu  [16*3 + rdx], xmm3
lea rdx, [32 + rdx]
dec r8
jnz Lenc_256_ks_loop
movdqa  xmm2, xmm3
pshufb  xmm2, xmm5
aesenclast  xmm2, xmm0
movdqa  xmm4, xmm1
pslldq  xmm4, 4
pxor    xmm1, xmm4
pslldq  xmm4, 4
pxor    xmm1, xmm4
pslldq  xmm4, 4
pxor    xmm1, xmm4
pxor    xmm1, xmm2
movdqu  [16*2 + rdx], xmm1
movdqu  xmm7, [16*1 + rsp]
movdqu  xmm6, [16*0 + rsp]
add rsp, 16*2
ret
intel_aes_decrypt_init_256:
push    rdx
push    rcx
call    intel_aes_encrypt_init_256
pop     rcx
pop     rdx
movdqu  xmm0, [0*16 + rdx]
movdqu  xmm1, [14*16 + rdx]
movdqu  [14*16 + rdx], xmm0
movdqu  [0*16 + rdx], xmm1
movdqu  xmm0, [1*16 + rdx]
movdqu  xmm1, [(14-1)*16 + rdx]
aesimc  xmm0, xmm0
aesimc  xmm1, xmm1
movdqu  [(14-1)*16 + rdx], xmm0
movdqu  [1*16 + rdx], xmm1
movdqu  xmm0, [2*16 + rdx]
movdqu  xmm1, [(14-2)*16 + rdx]
aesimc  xmm0, xmm0
aesimc  xmm1, xmm1
movdqu  [(14-2)*16 + rdx], xmm0
movdqu  [2*16 + rdx], xmm1
movdqu  xmm0, [3*16 + rdx]
movdqu  xmm1, [(14-3)*16 + rdx]
aesimc  xmm0, xmm0
aesimc  xmm1, xmm1
movdqu  [(14-3)*16 + rdx], xmm0
movdqu  [3*16 + rdx], xmm1
movdqu  xmm0, [4*16 + rdx]
movdqu  xmm1, [(14-4)*16 + rdx]
aesimc  xmm0, xmm0
aesimc  xmm1, xmm1
movdqu  [(14-4)*16 + rdx], xmm0
movdqu  [4*16 + rdx], xmm1
movdqu  xmm0, [5*16 + rdx]
movdqu  xmm1, [(14-5)*16 + rdx]
aesimc  xmm0, xmm0
aesimc  xmm1, xmm1
movdqu  [(14-5)*16 + rdx], xmm0
movdqu  [5*16 + rdx], xmm1
movdqu  xmm0, [6*16 + rdx]
movdqu  xmm1, [(14-6)*16 + rdx]
aesimc  xmm0, xmm0
aesimc  xmm1, xmm1
movdqu  [(14-6)*16 + rdx], xmm0
movdqu  [6*16 + rdx], xmm1
movdqu  xmm0, [7*16 + rdx]
aesimc  xmm0, xmm0
movdqu  [7*16 + rdx], xmm0
ret
intel_aes_encrypt_cbc_128:
mov     r8,      [rsp + 1*8 + 8*4]
mov     r9d,   [rsp + 1*8 + 8*5]
sub     rsp, 3*16
movdqu  [rsp + 0*16], xmm6
movdqu  [rsp + 1*16], xmm7
movdqu  [rsp + 2*16], xmm8
movdqu  xmm0, [256+rcx]
movdqu  xmm2, [0*16 + rcx]
movdqu  xmm3, [1*16 + rcx]
movdqu  xmm4, [2*16 + rcx]
movdqu  xmm5, [3*16 + rcx]
movdqu  xmm6, [4*16 + rcx]
movdqu  xmm7, [5*16 + rcx]
.Lmasm_19_loop1:
cmp     r9d, 1*16
jb      .Lmasm_20_bail
movdqu  xmm1, [r8]
pxor    xmm1, xmm2
pxor    xmm0, xmm1
aesenc  xmm0, xmm3
aesenc  xmm0, xmm4
aesenc  xmm0, xmm5
aesenc  xmm0, xmm6
aesenc  xmm0, xmm7
movdqu  xmm8, [6*16 + rcx]
aesenc  xmm0, xmm8
movdqu  xmm8, [7*16 + rcx]
aesenc  xmm0, xmm8
movdqu  xmm8, [8*16 + rcx]
aesenc  xmm0, xmm8
movdqu  xmm8, [9*16 + rcx]
aesenc  xmm0, xmm8
movdqu  xmm8, [10*16 + rcx]
aesenclast xmm0, xmm8
movdqu  [rdx], xmm0
lea r8, [1*16 + r8]
lea rdx, [1*16 + rdx]
sub r9d, 1*16
jmp .Lmasm_19_loop1
.Lmasm_20_bail:
movdqu  [256+rcx], xmm0
xor rax, rax
movdqu  xmm6, [rsp + 0*16]
movdqu  xmm7, [rsp + 1*16]
movdqu  xmm8, [rsp + 2*16]
add     rsp, 3*16
ret
intel_aes_encrypt_cbc_192:
mov     r8,      [rsp + 1*8 + 8*4]
mov     r9d,   [rsp + 1*8 + 8*5]
sub     rsp, 3*16
movdqu  [rsp + 0*16], xmm6
movdqu  [rsp + 1*16], xmm7
movdqu  [rsp + 2*16], xmm8
movdqu  xmm0, [256+rcx]
movdqu  xmm2, [0*16 + rcx]
movdqu  xmm3, [1*16 + rcx]
movdqu  xmm4, [2*16 + rcx]
movdqu  xmm5, [3*16 + rcx]
movdqu  xmm6, [4*16 + rcx]
movdqu  xmm7, [5*16 + rcx]
.Lmasm_21_loop1:
cmp     r9d, 1*16
jb      .Lmasm_22_bail
movdqu  xmm1, [r8]
pxor    xmm1, xmm2
pxor    xmm0, xmm1
aesenc  xmm0, xmm3
aesenc  xmm0, xmm4
aesenc  xmm0, xmm5
aesenc  xmm0, xmm6
aesenc  xmm0, xmm7
movdqu  xmm8, [6*16 + rcx]
aesenc  xmm0, xmm8
movdqu  xmm8, [7*16 + rcx]
aesenc  xmm0, xmm8
movdqu  xmm8, [8*16 + rcx]
aesenc  xmm0, xmm8
movdqu  xmm8, [9*16 + rcx]
aesenc  xmm0, xmm8
movdqu  xmm8, [10*16 + rcx]
aesenc  xmm0, xmm8
movdqu  xmm8, [11*16 + rcx]
aesenc  xmm0, xmm8
movdqu  xmm8, [12*16 + rcx]
aesenclast xmm0, xmm8
movdqu  [rdx], xmm0
lea r8, [1*16 + r8]
lea rdx, [1*16 + rdx]
sub r9d, 1*16
jmp .Lmasm_21_loop1
.Lmasm_22_bail:
movdqu  [256+rcx], xmm0
xor rax, rax
movdqu  xmm6, [rsp + 0*16]
movdqu  xmm7, [rsp + 1*16]
movdqu  xmm8, [rsp + 2*16]
add     rsp, 3*16
ret
intel_aes_encrypt_cbc_256:
mov     r8,      [rsp + 1*8 + 8*4]
mov     r9d,   [rsp + 1*8 + 8*5]
sub     rsp, 3*16
movdqu  [rsp + 0*16], xmm6
movdqu  [rsp + 1*16], xmm7
movdqu  [rsp + 2*16], xmm8
movdqu  xmm0, [256+rcx]
movdqu  xmm2, [0*16 + rcx]
movdqu  xmm3, [1*16 + rcx]
movdqu  xmm4, [2*16 + rcx]
movdqu  xmm5, [3*16 + rcx]
movdqu  xmm6, [4*16 + rcx]
movdqu  xmm7, [5*16 + rcx]
.Lmasm_23_loop1:
cmp     r9d, 1*16
jb      .Lmasm_24_bail
movdqu  xmm1, [r8]
pxor    xmm1, xmm2
pxor    xmm0, xmm1
aesenc  xmm0, xmm3
aesenc  xmm0, xmm4
aesenc  xmm0, xmm5
aesenc  xmm0, xmm6
aesenc  xmm0, xmm7
movdqu  xmm8, [6*16 + rcx]
aesenc  xmm0, xmm8
movdqu  xmm8, [7*16 + rcx]
aesenc  xmm0, xmm8
movdqu  xmm8, [8*16 + rcx]
aesenc  xmm0, xmm8
movdqu  xmm8, [9*16 + rcx]
aesenc  xmm0, xmm8
movdqu  xmm8, [10*16 + rcx]
aesenc  xmm0, xmm8
movdqu  xmm8, [11*16 + rcx]
aesenc  xmm0, xmm8
movdqu  xmm8, [12*16 + rcx]
aesenc  xmm0, xmm8
movdqu  xmm8, [13*16 + rcx]
aesenc  xmm0, xmm8
movdqu  xmm8, [14*16 + rcx]
aesenclast xmm0, xmm8
movdqu  [rdx], xmm0
lea r8, [1*16 + r8]
lea rdx, [1*16 + rdx]
sub r9d, 1*16
jmp .Lmasm_23_loop1
.Lmasm_24_bail:
movdqu  [256+rcx], xmm0
xor rax, rax
movdqu  xmm6, [rsp + 0*16]
movdqu  xmm7, [rsp + 1*16]
movdqu  xmm8, [rsp + 2*16]
add     rsp, 3*16
ret
intel_aes_decrypt_cbc_128:
mov     r8,      [rsp + 1*8 + 8*4]
mov     r9d,   [rsp + 1*8 + 8*5]
sub     rsp, 3*16
movdqu  [rsp + 0*16], xmm6
movdqu  [rsp + 1*16], xmm7
movdqu  [rsp + 2*16], xmm8
.Lmasm_25_loop8:
cmp     r9d, 8*16
jb      .Lmasm_27_dec1
movdqu  xmm0, [0*16 + r8]
movdqu  xmm1, [1*16 + r8]
movdqu  xmm2, [2*16 + r8]
movdqu  xmm3, [3*16 + r8]
movdqu  xmm4, [4*16 + r8]
movdqu  xmm5, [5*16 + r8]
movdqu  xmm6, [6*16 + r8]
movdqu  xmm7, [7*16 + r8]
movdqu  xmm8, [0*16 + rcx]
pxor    xmm0, xmm8
pxor    xmm1, xmm8
pxor    xmm2, xmm8
pxor    xmm3, xmm8
pxor    xmm4, xmm8
pxor    xmm5, xmm8
pxor    xmm6, xmm8
pxor    xmm7, xmm8
movdqu  xmm8, [1*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [2*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [3*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [4*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [5*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [6*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [7*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [8*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [9*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [10*16 + rcx]
aesdeclast  xmm0, xmm8
aesdeclast  xmm1, xmm8
aesdeclast  xmm2, xmm8
aesdeclast  xmm3, xmm8
aesdeclast  xmm4, xmm8
aesdeclast  xmm5, xmm8
aesdeclast  xmm6, xmm8
aesdeclast  xmm7, xmm8
movdqu  xmm8, [256 + rcx]
pxor    xmm0, xmm8
movdqu  xmm8, [0*16 + r8]
pxor    xmm1, xmm8
movdqu  xmm8, [1*16 + r8]
pxor    xmm2, xmm8
movdqu  xmm8, [2*16 + r8]
pxor    xmm3, xmm8
movdqu  xmm8, [3*16 + r8]
pxor    xmm4, xmm8
movdqu  xmm8, [4*16 + r8]
pxor    xmm5, xmm8
movdqu  xmm8, [5*16 + r8]
pxor    xmm6, xmm8
movdqu  xmm8, [6*16 + r8]
pxor    xmm7, xmm8
movdqu  xmm8, [7*16 + r8]
movdqu  [0*16 + rdx], xmm0
movdqu  [1*16 + rdx], xmm1
movdqu  [2*16 + rdx], xmm2
movdqu  [3*16 + rdx], xmm3
movdqu  [4*16 + rdx], xmm4
movdqu  [5*16 + rdx], xmm5
movdqu  [6*16 + rdx], xmm6
movdqu  [7*16 + rdx], xmm7
movdqu  [256 + rcx], xmm8
lea r8, [8*16 + r8]
lea rdx, [8*16 + rdx]
sub r9d, 8*16
jmp .Lmasm_25_loop8
.Lmasm_27_dec1:
movdqu  xmm3, [256 + rcx]
.Lmasm_26_loop1:
cmp     r9d, 1*16
jb      .Lmasm_28_bail
movdqu  xmm0, [r8]
movdqa  xmm4, xmm0
movdqu  xmm7, [0*16 + rcx]
pxor    xmm0, xmm7
movdqu  xmm7, [1*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [2*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [3*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [4*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [5*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [6*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [7*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [8*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [9*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [10*16 + rcx]
aesdeclast xmm0, xmm7
pxor    xmm3, xmm0
movdqu  [rdx], xmm3
movdqa  xmm3, xmm4
lea r8, [1*16 + r8]
lea rdx, [1*16 + rdx]
sub r9d, 1*16
jmp .Lmasm_26_loop1
.Lmasm_28_bail:
movdqu  [256 + rcx], xmm3
xor rax, rax
movdqu  xmm6, [rsp + 0*16]
movdqu  xmm7, [rsp + 1*16]
movdqu  xmm8, [rsp + 2*16]
add     rsp, 3*16
ret
intel_aes_decrypt_cbc_192:
mov     r8,      [rsp + 1*8 + 8*4]
mov     r9d,   [rsp + 1*8 + 8*5]
sub     rsp, 3*16
movdqu  [rsp + 0*16], xmm6
movdqu  [rsp + 1*16], xmm7
movdqu  [rsp + 2*16], xmm8
.Lmasm_29_loop8:
cmp     r9d, 8*16
jb      .Lmasm_31_dec1
movdqu  xmm0, [0*16 + r8]
movdqu  xmm1, [1*16 + r8]
movdqu  xmm2, [2*16 + r8]
movdqu  xmm3, [3*16 + r8]
movdqu  xmm4, [4*16 + r8]
movdqu  xmm5, [5*16 + r8]
movdqu  xmm6, [6*16 + r8]
movdqu  xmm7, [7*16 + r8]
movdqu  xmm8, [0*16 + rcx]
pxor    xmm0, xmm8
pxor    xmm1, xmm8
pxor    xmm2, xmm8
pxor    xmm3, xmm8
pxor    xmm4, xmm8
pxor    xmm5, xmm8
pxor    xmm6, xmm8
pxor    xmm7, xmm8
movdqu  xmm8, [1*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [2*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [3*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [4*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [5*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [6*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [7*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [8*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [9*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [10*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [11*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [12*16 + rcx]
aesdeclast  xmm0, xmm8
aesdeclast  xmm1, xmm8
aesdeclast  xmm2, xmm8
aesdeclast  xmm3, xmm8
aesdeclast  xmm4, xmm8
aesdeclast  xmm5, xmm8
aesdeclast  xmm6, xmm8
aesdeclast  xmm7, xmm8
movdqu  xmm8, [256 + rcx]
pxor    xmm0, xmm8
movdqu  xmm8, [0*16 + r8]
pxor    xmm1, xmm8
movdqu  xmm8, [1*16 + r8]
pxor    xmm2, xmm8
movdqu  xmm8, [2*16 + r8]
pxor    xmm3, xmm8
movdqu  xmm8, [3*16 + r8]
pxor    xmm4, xmm8
movdqu  xmm8, [4*16 + r8]
pxor    xmm5, xmm8
movdqu  xmm8, [5*16 + r8]
pxor    xmm6, xmm8
movdqu  xmm8, [6*16 + r8]
pxor    xmm7, xmm8
movdqu  xmm8, [7*16 + r8]
movdqu  [0*16 + rdx], xmm0
movdqu  [1*16 + rdx], xmm1
movdqu  [2*16 + rdx], xmm2
movdqu  [3*16 + rdx], xmm3
movdqu  [4*16 + rdx], xmm4
movdqu  [5*16 + rdx], xmm5
movdqu  [6*16 + rdx], xmm6
movdqu  [7*16 + rdx], xmm7
movdqu  [256 + rcx], xmm8
lea r8, [8*16 + r8]
lea rdx, [8*16 + rdx]
sub r9d, 8*16
jmp .Lmasm_29_loop8
.Lmasm_31_dec1:
movdqu  xmm3, [256 + rcx]
.Lmasm_30_loop1:
cmp     r9d, 1*16
jb      .Lmasm_32_bail
movdqu  xmm0, [r8]
movdqa  xmm4, xmm0
movdqu  xmm7, [0*16 + rcx]
pxor    xmm0, xmm7
movdqu  xmm7, [1*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [2*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [3*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [4*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [5*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [6*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [7*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [8*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [9*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [10*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [11*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [12*16 + rcx]
aesdeclast xmm0, xmm7
pxor    xmm3, xmm0
movdqu  [rdx], xmm3
movdqa  xmm3, xmm4
lea r8, [1*16 + r8]
lea rdx, [1*16 + rdx]
sub r9d, 1*16
jmp .Lmasm_30_loop1
.Lmasm_32_bail:
movdqu  [256 + rcx], xmm3
xor rax, rax
movdqu  xmm6, [rsp + 0*16]
movdqu  xmm7, [rsp + 1*16]
movdqu  xmm8, [rsp + 2*16]
add     rsp, 3*16
ret
intel_aes_decrypt_cbc_256:
mov     r8,      [rsp + 1*8 + 8*4]
mov     r9d,   [rsp + 1*8 + 8*5]
sub     rsp, 3*16
movdqu  [rsp + 0*16], xmm6
movdqu  [rsp + 1*16], xmm7
movdqu  [rsp + 2*16], xmm8
.Lmasm_33_loop8:
cmp     r9d, 8*16
jb      .Lmasm_35_dec1
movdqu  xmm0, [0*16 + r8]
movdqu  xmm1, [1*16 + r8]
movdqu  xmm2, [2*16 + r8]
movdqu  xmm3, [3*16 + r8]
movdqu  xmm4, [4*16 + r8]
movdqu  xmm5, [5*16 + r8]
movdqu  xmm6, [6*16 + r8]
movdqu  xmm7, [7*16 + r8]
movdqu  xmm8, [0*16 + rcx]
pxor    xmm0, xmm8
pxor    xmm1, xmm8
pxor    xmm2, xmm8
pxor    xmm3, xmm8
pxor    xmm4, xmm8
pxor    xmm5, xmm8
pxor    xmm6, xmm8
pxor    xmm7, xmm8
movdqu  xmm8, [1*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [2*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [3*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [4*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [5*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [6*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [7*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [8*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [9*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [10*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [11*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [12*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [13*16 + rcx]
aesdec  xmm0, xmm8
aesdec  xmm1, xmm8
aesdec  xmm2, xmm8
aesdec  xmm3, xmm8
aesdec  xmm4, xmm8
aesdec  xmm5, xmm8
aesdec  xmm6, xmm8
aesdec  xmm7, xmm8
movdqu  xmm8, [14*16 + rcx]
aesdeclast  xmm0, xmm8
aesdeclast  xmm1, xmm8
aesdeclast  xmm2, xmm8
aesdeclast  xmm3, xmm8
aesdeclast  xmm4, xmm8
aesdeclast  xmm5, xmm8
aesdeclast  xmm6, xmm8
aesdeclast  xmm7, xmm8
movdqu  xmm8, [256 + rcx]
pxor    xmm0, xmm8
movdqu  xmm8, [0*16 + r8]
pxor    xmm1, xmm8
movdqu  xmm8, [1*16 + r8]
pxor    xmm2, xmm8
movdqu  xmm8, [2*16 + r8]
pxor    xmm3, xmm8
movdqu  xmm8, [3*16 + r8]
pxor    xmm4, xmm8
movdqu  xmm8, [4*16 + r8]
pxor    xmm5, xmm8
movdqu  xmm8, [5*16 + r8]
pxor    xmm6, xmm8
movdqu  xmm8, [6*16 + r8]
pxor    xmm7, xmm8
movdqu  xmm8, [7*16 + r8]
movdqu  [0*16 + rdx], xmm0
movdqu  [1*16 + rdx], xmm1
movdqu  [2*16 + rdx], xmm2
movdqu  [3*16 + rdx], xmm3
movdqu  [4*16 + rdx], xmm4
movdqu  [5*16 + rdx], xmm5
movdqu  [6*16 + rdx], xmm6
movdqu  [7*16 + rdx], xmm7
movdqu  [256 + rcx], xmm8
lea r8, [8*16 + r8]
lea rdx, [8*16 + rdx]
sub r9d, 8*16
jmp .Lmasm_33_loop8
.Lmasm_35_dec1:
movdqu  xmm3, [256 + rcx]
.Lmasm_34_loop1:
cmp     r9d, 1*16
jb      .Lmasm_36_bail
movdqu  xmm0, [r8]
movdqa  xmm4, xmm0
movdqu  xmm7, [0*16 + rcx]
pxor    xmm0, xmm7
movdqu  xmm7, [1*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [2*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [3*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [4*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [5*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [6*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [7*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [8*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [9*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [10*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [11*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [12*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [13*16 + rcx]
aesdec  xmm0, xmm7
movdqu  xmm7, [14*16 + rcx]
aesdeclast xmm0, xmm7
pxor    xmm3, xmm0
movdqu  [rdx], xmm3
movdqa  xmm3, xmm4
lea r8, [1*16 + r8]
lea rdx, [1*16 + rdx]
sub r9d, 1*16
jmp .Lmasm_34_loop1
.Lmasm_36_bail:
movdqu  [256 + rcx], xmm3
xor rax, rax
movdqu  xmm6, [rsp + 0*16]
movdqu  xmm7, [rsp + 1*16]
movdqu  xmm8, [rsp + 2*16]
add     rsp, 3*16
ret
intel_aes_encrypt_ctr_128:
mov     r8,      [rsp + 8*1 + 4*8]
mov     r9d,   [rsp + 8*1 + 5*8]
mov     r10, rcx
mov     rcx, [8+r10]
sub     rsp, 3*16
movdqu  [rsp + 0*16], xmm6
movdqu  [rsp + 1*16], xmm7
movdqu  [rsp + 2*16], xmm8
push    rbp
mov     rbp, rsp
sub     rsp, 8*16
and     rsp, -16
movdqu  xmm0, [16+r10]
mov     eax, dword [r10 + 16 + 3*4]
bswap   eax
movdqu  xmm1, [rcx + 0*16]
pxor    xmm0, xmm1
movdqa  [rsp + 0*16], xmm0
movdqa  [rsp + 1*16], xmm0
movdqa  [rsp + 2*16], xmm0
movdqa  [rsp + 3*16], xmm0
movdqa  [rsp + 4*16], xmm0
movdqa  [rsp + 5*16], xmm0
movdqa  [rsp + 6*16], xmm0
movdqa  [rsp + 7*16], xmm0
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + 1*16 + 3*4], r11d
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + 2*16 + 3*4], r11d
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + 3*16 + 3*4], r11d
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + 4*16 + 3*4], r11d
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + 5*16 + 3*4], r11d
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + 6*16 + 3*4], r11d
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + 7*16 + 3*4], r11d
.Lmasm_37_loop8:
cmp     r9d, 8*16
jb      .Lmasm_38_loop1
movdqu  xmm0, [0*16 + rsp]
movdqu  xmm1, [1*16 + rsp]
movdqu  xmm2, [2*16 + rsp]
movdqu  xmm3, [3*16 + rsp]
movdqu  xmm4, [4*16 + rsp]
movdqu  xmm5, [5*16 + rsp]
movdqu  xmm6, [6*16 + rsp]
movdqu  xmm7, [7*16 + rsp]
movdqu  xmm8, [1*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + (1-1)*16 + 3*4], r11d
movdqu  xmm8, [2*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + (2-1)*16 + 3*4], r11d
movdqu  xmm8, [3*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + (3-1)*16 + 3*4], r11d
movdqu  xmm8, [4*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + (4-1)*16 + 3*4], r11d
movdqu  xmm8, [5*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + (5-1)*16 + 3*4], r11d
movdqu  xmm8, [6*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + (6-1)*16 + 3*4], r11d
movdqu  xmm8, [7*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + (7-1)*16 + 3*4], r11d
movdqu  xmm8, [8*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + (8-1)*16 + 3*4], r11d
movdqu  xmm8, [9*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [10*16 + rcx]
aesenclast  xmm0, xmm8
aesenclast  xmm1, xmm8
aesenclast  xmm2, xmm8
aesenclast  xmm3, xmm8
aesenclast  xmm4, xmm8
aesenclast  xmm5, xmm8
aesenclast  xmm6, xmm8
aesenclast  xmm7, xmm8
movdqu  xmm8, [0*16 + r8]
pxor    xmm0, xmm8
movdqu  xmm8, [1*16 + r8]
pxor    xmm1, xmm8
movdqu  xmm8, [2*16 + r8]
pxor    xmm2, xmm8
movdqu  xmm8, [3*16 + r8]
pxor    xmm3, xmm8
movdqu  xmm8, [4*16 + r8]
pxor    xmm4, xmm8
movdqu  xmm8, [5*16 + r8]
pxor    xmm5, xmm8
movdqu  xmm8, [6*16 + r8]
pxor    xmm6, xmm8
movdqu  xmm8, [7*16 + r8]
pxor    xmm7, xmm8
movdqu  [0*16 + rdx], xmm0
movdqu  [1*16 + rdx], xmm1
movdqu  [2*16 + rdx], xmm2
movdqu  [3*16 + rdx], xmm3
movdqu  [4*16 + rdx], xmm4
movdqu  [5*16 + rdx], xmm5
movdqu  [6*16 + rdx], xmm6
movdqu  [7*16 + rdx], xmm7
lea r8, [8*16 + r8]
lea rdx, [8*16 + rdx]
sub r9d, 8*16
jmp .Lmasm_37_loop8
.Lmasm_38_loop1:
cmp     r9d, 1*16
jb      .Lmasm_40_bail
movdqu  xmm0, [rsp]
add     rsp, 16
movdqu  xmm7, [1*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [2*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [3*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [4*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [5*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [6*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [7*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [8*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [9*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [10*16 + rcx]
aesenclast xmm0, xmm7
movdqu  xmm7, [r8]
pxor    xmm0, xmm7
movdqu  [rdx], xmm0
lea r8, [1*16 + r8]
lea rdx, [1*16 + rdx]
sub r9d, 1*16
jmp .Lmasm_38_loop1
.Lmasm_40_bail:
movdqu  xmm0, [rsp]
movdqu  xmm1, [rcx + 0*16]
pxor    xmm0, xmm1
movdqu  [16+r10], xmm0
xor     rax, rax
mov     rsp, rbp
pop     rbp
movdqu  xmm6, [rsp + 0*16]
movdqu  xmm7, [rsp + 1*16]
movdqu  xmm8, [rsp + 2*16]
add     rsp, 3*16
ret
intel_aes_encrypt_ctr_192:
mov     r8,      [rsp + 8*1 + 4*8]
mov     r9d,   [rsp + 8*1 + 5*8]
mov     r10, rcx
mov     rcx, [8+r10]
sub     rsp, 3*16
movdqu  [rsp + 0*16], xmm6
movdqu  [rsp + 1*16], xmm7
movdqu  [rsp + 2*16], xmm8
push    rbp
mov     rbp, rsp
sub     rsp, 8*16
and     rsp, -16
movdqu  xmm0, [16+r10]
mov     eax, dword [r10 + 16 + 3*4]
bswap   eax
movdqu  xmm1, [rcx + 0*16]
pxor    xmm0, xmm1
movdqa  [rsp + 0*16], xmm0
movdqa  [rsp + 1*16], xmm0
movdqa  [rsp + 2*16], xmm0
movdqa  [rsp + 3*16], xmm0
movdqa  [rsp + 4*16], xmm0
movdqa  [rsp + 5*16], xmm0
movdqa  [rsp + 6*16], xmm0
movdqa  [rsp + 7*16], xmm0
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + 1*16 + 3*4], r11d
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + 2*16 + 3*4], r11d
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + 3*16 + 3*4], r11d
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + 4*16 + 3*4], r11d
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + 5*16 + 3*4], r11d
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + 6*16 + 3*4], r11d
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + 7*16 + 3*4], r11d
.Lmasm_41_loop8:
cmp     r9d, 8*16
jb      .Lmasm_42_loop1
movdqu  xmm0, [0*16 + rsp]
movdqu  xmm1, [1*16 + rsp]
movdqu  xmm2, [2*16 + rsp]
movdqu  xmm3, [3*16 + rsp]
movdqu  xmm4, [4*16 + rsp]
movdqu  xmm5, [5*16 + rsp]
movdqu  xmm6, [6*16 + rsp]
movdqu  xmm7, [7*16 + rsp]
movdqu  xmm8, [1*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + (1-1)*16 + 3*4], r11d
movdqu  xmm8, [2*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + (2-1)*16 + 3*4], r11d
movdqu  xmm8, [3*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + (3-1)*16 + 3*4], r11d
movdqu  xmm8, [4*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + (4-1)*16 + 3*4], r11d
movdqu  xmm8, [5*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + (5-1)*16 + 3*4], r11d
movdqu  xmm8, [6*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + (6-1)*16 + 3*4], r11d
movdqu  xmm8, [7*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + (7-1)*16 + 3*4], r11d
movdqu  xmm8, [8*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + (8-1)*16 + 3*4], r11d
movdqu  xmm8, [9*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [10*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [11*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [12*16 + rcx]
aesenclast  xmm0, xmm8
aesenclast  xmm1, xmm8
aesenclast  xmm2, xmm8
aesenclast  xmm3, xmm8
aesenclast  xmm4, xmm8
aesenclast  xmm5, xmm8
aesenclast  xmm6, xmm8
aesenclast  xmm7, xmm8
movdqu  xmm8, [0*16 + r8]
pxor    xmm0, xmm8
movdqu  xmm8, [1*16 + r8]
pxor    xmm1, xmm8
movdqu  xmm8, [2*16 + r8]
pxor    xmm2, xmm8
movdqu  xmm8, [3*16 + r8]
pxor    xmm3, xmm8
movdqu  xmm8, [4*16 + r8]
pxor    xmm4, xmm8
movdqu  xmm8, [5*16 + r8]
pxor    xmm5, xmm8
movdqu  xmm8, [6*16 + r8]
pxor    xmm6, xmm8
movdqu  xmm8, [7*16 + r8]
pxor    xmm7, xmm8
movdqu  [0*16 + rdx], xmm0
movdqu  [1*16 + rdx], xmm1
movdqu  [2*16 + rdx], xmm2
movdqu  [3*16 + rdx], xmm3
movdqu  [4*16 + rdx], xmm4
movdqu  [5*16 + rdx], xmm5
movdqu  [6*16 + rdx], xmm6
movdqu  [7*16 + rdx], xmm7
lea r8, [8*16 + r8]
lea rdx, [8*16 + rdx]
sub r9d, 8*16
jmp .Lmasm_41_loop8
.Lmasm_42_loop1:
cmp     r9d, 1*16
jb      .Lmasm_44_bail
movdqu  xmm0, [rsp]
add     rsp, 16
movdqu  xmm7, [1*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [2*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [3*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [4*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [5*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [6*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [7*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [8*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [9*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [10*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [11*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [12*16 + rcx]
aesenclast xmm0, xmm7
movdqu  xmm7, [r8]
pxor    xmm0, xmm7
movdqu  [rdx], xmm0
lea r8, [1*16 + r8]
lea rdx, [1*16 + rdx]
sub r9d, 1*16
jmp .Lmasm_42_loop1
.Lmasm_44_bail:
movdqu  xmm0, [rsp]
movdqu  xmm1, [rcx + 0*16]
pxor    xmm0, xmm1
movdqu  [16+r10], xmm0
xor     rax, rax
mov     rsp, rbp
pop     rbp
movdqu  xmm6, [rsp + 0*16]
movdqu  xmm7, [rsp + 1*16]
movdqu  xmm8, [rsp + 2*16]
add     rsp, 3*16
ret
intel_aes_encrypt_ctr_256:
mov     r8,      [rsp + 8*1 + 4*8]
mov     r9d,   [rsp + 8*1 + 5*8]
mov     r10, rcx
mov     rcx, [8+r10]
sub     rsp, 3*16
movdqu  [rsp + 0*16], xmm6
movdqu  [rsp + 1*16], xmm7
movdqu  [rsp + 2*16], xmm8
push    rbp
mov     rbp, rsp
sub     rsp, 8*16
and     rsp, -16
movdqu  xmm0, [16+r10]
mov     eax, dword [r10 + 16 + 3*4]
bswap   eax
movdqu  xmm1, [rcx + 0*16]
pxor    xmm0, xmm1
movdqa  [rsp + 0*16], xmm0
movdqa  [rsp + 1*16], xmm0
movdqa  [rsp + 2*16], xmm0
movdqa  [rsp + 3*16], xmm0
movdqa  [rsp + 4*16], xmm0
movdqa  [rsp + 5*16], xmm0
movdqa  [rsp + 6*16], xmm0
movdqa  [rsp + 7*16], xmm0
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + 1*16 + 3*4], r11d
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + 2*16 + 3*4], r11d
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + 3*16 + 3*4], r11d
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + 4*16 + 3*4], r11d
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + 5*16 + 3*4], r11d
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + 6*16 + 3*4], r11d
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + 7*16 + 3*4], r11d
.Lmasm_45_loop8:
cmp     r9d, 8*16
jb      .Lmasm_46_loop1
movdqu  xmm0, [0*16 + rsp]
movdqu  xmm1, [1*16 + rsp]
movdqu  xmm2, [2*16 + rsp]
movdqu  xmm3, [3*16 + rsp]
movdqu  xmm4, [4*16 + rsp]
movdqu  xmm5, [5*16 + rsp]
movdqu  xmm6, [6*16 + rsp]
movdqu  xmm7, [7*16 + rsp]
movdqu  xmm8, [1*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + (1-1)*16 + 3*4], r11d
movdqu  xmm8, [2*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + (2-1)*16 + 3*4], r11d
movdqu  xmm8, [3*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + (3-1)*16 + 3*4], r11d
movdqu  xmm8, [4*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + (4-1)*16 + 3*4], r11d
movdqu  xmm8, [5*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + (5-1)*16 + 3*4], r11d
movdqu  xmm8, [6*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + (6-1)*16 + 3*4], r11d
movdqu  xmm8, [7*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + (7-1)*16 + 3*4], r11d
movdqu  xmm8, [8*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
inc     eax
mov     r11d, eax
bswap   r11d
xor     r11d, dword [rcx + 3*4]
mov     dword [rsp + (8-1)*16 + 3*4], r11d
movdqu  xmm8, [9*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [10*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [11*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [12*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [13*16 + rcx]
aesenc  xmm0, xmm8
aesenc  xmm1, xmm8
aesenc  xmm2, xmm8
aesenc  xmm3, xmm8
aesenc  xmm4, xmm8
aesenc  xmm5, xmm8
aesenc  xmm6, xmm8
aesenc  xmm7, xmm8
movdqu  xmm8, [14*16 + rcx]
aesenclast  xmm0, xmm8
aesenclast  xmm1, xmm8
aesenclast  xmm2, xmm8
aesenclast  xmm3, xmm8
aesenclast  xmm4, xmm8
aesenclast  xmm5, xmm8
aesenclast  xmm6, xmm8
aesenclast  xmm7, xmm8
movdqu  xmm8, [0*16 + r8]
pxor    xmm0, xmm8
movdqu  xmm8, [1*16 + r8]
pxor    xmm1, xmm8
movdqu  xmm8, [2*16 + r8]
pxor    xmm2, xmm8
movdqu  xmm8, [3*16 + r8]
pxor    xmm3, xmm8
movdqu  xmm8, [4*16 + r8]
pxor    xmm4, xmm8
movdqu  xmm8, [5*16 + r8]
pxor    xmm5, xmm8
movdqu  xmm8, [6*16 + r8]
pxor    xmm6, xmm8
movdqu  xmm8, [7*16 + r8]
pxor    xmm7, xmm8
movdqu  [0*16 + rdx], xmm0
movdqu  [1*16 + rdx], xmm1
movdqu  [2*16 + rdx], xmm2
movdqu  [3*16 + rdx], xmm3
movdqu  [4*16 + rdx], xmm4
movdqu  [5*16 + rdx], xmm5
movdqu  [6*16 + rdx], xmm6
movdqu  [7*16 + rdx], xmm7
lea r8, [8*16 + r8]
lea rdx, [8*16 + rdx]
sub r9d, 8*16
jmp .Lmasm_45_loop8
.Lmasm_46_loop1:
cmp     r9d, 1*16
jb      .Lmasm_48_bail
movdqu  xmm0, [rsp]
add     rsp, 16
movdqu  xmm7, [1*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [2*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [3*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [4*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [5*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [6*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [7*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [8*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [9*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [10*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [11*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [12*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [13*16 + rcx]
aesenc  xmm0, xmm7
movdqu  xmm7, [14*16 + rcx]
aesenclast xmm0, xmm7
movdqu  xmm7, [r8]
pxor    xmm0, xmm7
movdqu  [rdx], xmm0
lea r8, [1*16 + r8]
lea rdx, [1*16 + rdx]
sub r9d, 1*16
jmp .Lmasm_46_loop1
.Lmasm_48_bail:
movdqu  xmm0, [rsp]
movdqu  xmm1, [rcx + 0*16]
pxor    xmm0, xmm1
movdqu  [16+r10], xmm0
xor     rax, rax
mov     rsp, rbp
pop     rbp
movdqu  xmm6, [rsp + 0*16]
movdqu  xmm7, [rsp + 1*16]
movdqu  xmm8, [rsp + 2*16]
add     rsp, 3*16
ret
