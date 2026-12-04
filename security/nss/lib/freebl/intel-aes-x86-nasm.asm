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
bits 32


section .rdata align=16
ALIGN 16
Lmask dd 0c0f0e0dh,0c0f0e0dh,0c0f0e0dh,0c0f0e0dh
Lmask192 dd 004070605h, 004070605h, 004070605h, 004070605h
Lmask256 dd 00c0f0e0dh, 00c0f0e0dh, 00c0f0e0dh, 00c0f0e0dh
Lcon1 dd 1,1,1,1
Lcon2 dd 1bh,1bh,1bh,1bh
section .text
global _intel_aes_encrypt_ecb_128
global _intel_aes_encrypt_ecb_192
global _intel_aes_encrypt_ecb_256
global _intel_aes_decrypt_ecb_128
global _intel_aes_decrypt_ecb_192
global _intel_aes_decrypt_ecb_256
global _intel_aes_encrypt_init_128
global _intel_aes_decrypt_init_128
global _intel_aes_encrypt_init_192
global _intel_aes_decrypt_init_192
global _intel_aes_encrypt_init_256
global _intel_aes_decrypt_init_256
global _intel_aes_encrypt_cbc_128
global _intel_aes_encrypt_cbc_192
global _intel_aes_encrypt_cbc_256
global _intel_aes_decrypt_cbc_128
global _intel_aes_decrypt_cbc_192
global _intel_aes_decrypt_cbc_256
global _intel_aes_encrypt_ctr_128
global _intel_aes_encrypt_ctr_192
global _intel_aes_encrypt_ctr_256

ALIGN 16
_intel_aes_encrypt_ecb_128:
intel_aes_encrypt_ecb_128:
push    edi
mov     ecx,    [esp + 2*4 + 0*4]
mov     edx,     [esp + 2*4 + 1*4]
mov     eax,      [esp + 2*4 + 4*4]
mov     edi,   [esp + 2*4 + 5*4]
.Lmasm_1_loop7:
cmp     edi, 7*16
jb      .Lmasm_2_loop1
movdqu  xmm0, [0*16 + eax]
movdqu  xmm1, [1*16 + eax]
movdqu  xmm2, [2*16 + eax]
movdqu  xmm3, [3*16 + eax]
movdqu  xmm4, [4*16 + eax]
movdqu  xmm5, [5*16 + eax]
movdqu  xmm6, [6*16 + eax]
movdqu  xmm7, [0*16 + ecx]
pxor    xmm0, xmm7
pxor    xmm1, xmm7
pxor    xmm2, xmm7
pxor    xmm3, xmm7
pxor    xmm4, xmm7
pxor    xmm5, xmm7
pxor    xmm6, xmm7
movdqu  xmm7, [1*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [2*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [3*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [4*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [5*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [6*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [7*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [8*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [9*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [10*16 + ecx]
aesenclast  xmm0, xmm7
aesenclast  xmm1, xmm7
aesenclast  xmm2, xmm7
aesenclast  xmm3, xmm7
aesenclast  xmm4, xmm7
aesenclast  xmm5, xmm7
aesenclast  xmm6, xmm7
movdqu  [0*16 + edx], xmm0
movdqu  [1*16 + edx], xmm1
movdqu  [2*16 + edx], xmm2
movdqu  [3*16 + edx], xmm3
movdqu  [4*16 + edx], xmm4
movdqu  [5*16 + edx], xmm5
movdqu  [6*16 + edx], xmm6
lea eax, [7*16 + eax]
lea edx, [7*16 + edx]
sub edi, 7*16
jmp .Lmasm_1_loop7
.Lmasm_2_loop1:
cmp     edi, 1*16
jb      .Lmasm_3_bail
movdqu  xmm0, [eax]
movdqu  xmm7, [0*16 + ecx]
pxor    xmm0, xmm7
movdqu  xmm7, [1*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [2*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [3*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [4*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [5*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [6*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [7*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [8*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [9*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [10*16 + ecx]
aesenclast xmm0, xmm7
movdqu  [edx], xmm0
lea eax, [1*16 + eax]
lea edx, [1*16 + edx]
sub edi, 1*16
jmp .Lmasm_2_loop1
.Lmasm_3_bail:
xor eax, eax
pop     edi
ret
ALIGN 16
_intel_aes_encrypt_ecb_192:
intel_aes_encrypt_ecb_192:
push    edi
mov     ecx,    [esp + 2*4 + 0*4]
mov     edx,     [esp + 2*4 + 1*4]
mov     eax,      [esp + 2*4 + 4*4]
mov     edi,   [esp + 2*4 + 5*4]
.Lmasm_4_loop7:
cmp     edi, 7*16
jb      .Lmasm_5_loop1
movdqu  xmm0, [0*16 + eax]
movdqu  xmm1, [1*16 + eax]
movdqu  xmm2, [2*16 + eax]
movdqu  xmm3, [3*16 + eax]
movdqu  xmm4, [4*16 + eax]
movdqu  xmm5, [5*16 + eax]
movdqu  xmm6, [6*16 + eax]
movdqu  xmm7, [0*16 + ecx]
pxor    xmm0, xmm7
pxor    xmm1, xmm7
pxor    xmm2, xmm7
pxor    xmm3, xmm7
pxor    xmm4, xmm7
pxor    xmm5, xmm7
pxor    xmm6, xmm7
movdqu  xmm7, [1*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [2*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [3*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [4*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [5*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [6*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [7*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [8*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [9*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [10*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [11*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [12*16 + ecx]
aesenclast  xmm0, xmm7
aesenclast  xmm1, xmm7
aesenclast  xmm2, xmm7
aesenclast  xmm3, xmm7
aesenclast  xmm4, xmm7
aesenclast  xmm5, xmm7
aesenclast  xmm6, xmm7
movdqu  [0*16 + edx], xmm0
movdqu  [1*16 + edx], xmm1
movdqu  [2*16 + edx], xmm2
movdqu  [3*16 + edx], xmm3
movdqu  [4*16 + edx], xmm4
movdqu  [5*16 + edx], xmm5
movdqu  [6*16 + edx], xmm6
lea eax, [7*16 + eax]
lea edx, [7*16 + edx]
sub edi, 7*16
jmp .Lmasm_4_loop7
.Lmasm_5_loop1:
cmp     edi, 1*16
jb      .Lmasm_6_bail
movdqu  xmm0, [eax]
movdqu  xmm7, [0*16 + ecx]
pxor    xmm0, xmm7
movdqu  xmm7, [1*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [2*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [3*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [4*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [5*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [6*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [7*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [8*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [9*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [10*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [11*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [12*16 + ecx]
aesenclast xmm0, xmm7
movdqu  [edx], xmm0
lea eax, [1*16 + eax]
lea edx, [1*16 + edx]
sub edi, 1*16
jmp .Lmasm_5_loop1
.Lmasm_6_bail:
xor eax, eax
pop     edi
ret
ALIGN 16
_intel_aes_encrypt_ecb_256:
intel_aes_encrypt_ecb_256:
push    edi
mov     ecx,    [esp + 2*4 + 0*4]
mov     edx,     [esp + 2*4 + 1*4]
mov     eax,      [esp + 2*4 + 4*4]
mov     edi,   [esp + 2*4 + 5*4]
.Lmasm_7_loop7:
cmp     edi, 7*16
jb      .Lmasm_8_loop1
movdqu  xmm0, [0*16 + eax]
movdqu  xmm1, [1*16 + eax]
movdqu  xmm2, [2*16 + eax]
movdqu  xmm3, [3*16 + eax]
movdqu  xmm4, [4*16 + eax]
movdqu  xmm5, [5*16 + eax]
movdqu  xmm6, [6*16 + eax]
movdqu  xmm7, [0*16 + ecx]
pxor    xmm0, xmm7
pxor    xmm1, xmm7
pxor    xmm2, xmm7
pxor    xmm3, xmm7
pxor    xmm4, xmm7
pxor    xmm5, xmm7
pxor    xmm6, xmm7
movdqu  xmm7, [1*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [2*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [3*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [4*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [5*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [6*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [7*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [8*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [9*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [10*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [11*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [12*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [13*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [14*16 + ecx]
aesenclast  xmm0, xmm7
aesenclast  xmm1, xmm7
aesenclast  xmm2, xmm7
aesenclast  xmm3, xmm7
aesenclast  xmm4, xmm7
aesenclast  xmm5, xmm7
aesenclast  xmm6, xmm7
movdqu  [0*16 + edx], xmm0
movdqu  [1*16 + edx], xmm1
movdqu  [2*16 + edx], xmm2
movdqu  [3*16 + edx], xmm3
movdqu  [4*16 + edx], xmm4
movdqu  [5*16 + edx], xmm5
movdqu  [6*16 + edx], xmm6
lea eax, [7*16 + eax]
lea edx, [7*16 + edx]
sub edi, 7*16
jmp .Lmasm_7_loop7
.Lmasm_8_loop1:
cmp     edi, 1*16
jb      .Lmasm_9_bail
movdqu  xmm0, [eax]
movdqu  xmm7, [0*16 + ecx]
pxor    xmm0, xmm7
movdqu  xmm7, [1*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [2*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [3*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [4*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [5*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [6*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [7*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [8*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [9*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [10*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [11*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [12*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [13*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [14*16 + ecx]
aesenclast xmm0, xmm7
movdqu  [edx], xmm0
lea eax, [1*16 + eax]
lea edx, [1*16 + edx]
sub edi, 1*16
jmp .Lmasm_8_loop1
.Lmasm_9_bail:
xor eax, eax
pop     edi
ret
ALIGN 16
_intel_aes_decrypt_ecb_128:
intel_aes_decrypt_ecb_128:
push    edi
mov     ecx,    [esp + 2*4 + 0*4]
mov     edx,     [esp + 2*4 + 1*4]
mov     eax,      [esp + 2*4 + 4*4]
mov     edi,   [esp + 2*4 + 5*4]
.Lmasm_10_loop7:
cmp     edi, 7*16
jb      .Lmasm_11_loop1
movdqu  xmm0, [0*16 + eax]
movdqu  xmm1, [1*16 + eax]
movdqu  xmm2, [2*16 + eax]
movdqu  xmm3, [3*16 + eax]
movdqu  xmm4, [4*16 + eax]
movdqu  xmm5, [5*16 + eax]
movdqu  xmm6, [6*16 + eax]
movdqu  xmm7, [0*16 + ecx]
pxor    xmm0, xmm7
pxor    xmm1, xmm7
pxor    xmm2, xmm7
pxor    xmm3, xmm7
pxor    xmm4, xmm7
pxor    xmm5, xmm7
pxor    xmm6, xmm7
movdqu  xmm7, [1*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [2*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [3*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [4*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [5*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [6*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [7*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [8*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [9*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [10*16 + ecx]
aesdeclast  xmm0, xmm7
aesdeclast  xmm1, xmm7
aesdeclast  xmm2, xmm7
aesdeclast  xmm3, xmm7
aesdeclast  xmm4, xmm7
aesdeclast  xmm5, xmm7
aesdeclast  xmm6, xmm7
movdqu  [0*16 + edx], xmm0
movdqu  [1*16 + edx], xmm1
movdqu  [2*16 + edx], xmm2
movdqu  [3*16 + edx], xmm3
movdqu  [4*16 + edx], xmm4
movdqu  [5*16 + edx], xmm5
movdqu  [6*16 + edx], xmm6
lea eax, [7*16 + eax]
lea edx, [7*16 + edx]
sub edi, 7*16
jmp .Lmasm_10_loop7
.Lmasm_11_loop1:
cmp     edi, 1*16
jb      .Lmasm_12_bail
movdqu  xmm0, [eax]
movdqu  xmm7, [0*16 + ecx]
pxor    xmm0, xmm7
movdqu  xmm7, [1*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [2*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [3*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [4*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [5*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [6*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [7*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [8*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [9*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [10*16 + ecx]
aesdeclast xmm0, xmm7
movdqu  [edx], xmm0
lea eax, [1*16 + eax]
lea edx, [1*16 + edx]
sub edi, 1*16
jmp .Lmasm_11_loop1
.Lmasm_12_bail:
xor eax, eax
pop     edi
ret
ALIGN 16
_intel_aes_decrypt_ecb_192:
intel_aes_decrypt_ecb_192:
push    edi
mov     ecx,    [esp + 2*4 + 0*4]
mov     edx,     [esp + 2*4 + 1*4]
mov     eax,      [esp + 2*4 + 4*4]
mov     edi,   [esp + 2*4 + 5*4]
.Lmasm_13_loop7:
cmp     edi, 7*16
jb      .Lmasm_14_loop1
movdqu  xmm0, [0*16 + eax]
movdqu  xmm1, [1*16 + eax]
movdqu  xmm2, [2*16 + eax]
movdqu  xmm3, [3*16 + eax]
movdqu  xmm4, [4*16 + eax]
movdqu  xmm5, [5*16 + eax]
movdqu  xmm6, [6*16 + eax]
movdqu  xmm7, [0*16 + ecx]
pxor    xmm0, xmm7
pxor    xmm1, xmm7
pxor    xmm2, xmm7
pxor    xmm3, xmm7
pxor    xmm4, xmm7
pxor    xmm5, xmm7
pxor    xmm6, xmm7
movdqu  xmm7, [1*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [2*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [3*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [4*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [5*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [6*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [7*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [8*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [9*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [10*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [11*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [12*16 + ecx]
aesdeclast  xmm0, xmm7
aesdeclast  xmm1, xmm7
aesdeclast  xmm2, xmm7
aesdeclast  xmm3, xmm7
aesdeclast  xmm4, xmm7
aesdeclast  xmm5, xmm7
aesdeclast  xmm6, xmm7
movdqu  [0*16 + edx], xmm0
movdqu  [1*16 + edx], xmm1
movdqu  [2*16 + edx], xmm2
movdqu  [3*16 + edx], xmm3
movdqu  [4*16 + edx], xmm4
movdqu  [5*16 + edx], xmm5
movdqu  [6*16 + edx], xmm6
lea eax, [7*16 + eax]
lea edx, [7*16 + edx]
sub edi, 7*16
jmp .Lmasm_13_loop7
.Lmasm_14_loop1:
cmp     edi, 1*16
jb      .Lmasm_15_bail
movdqu  xmm0, [eax]
movdqu  xmm7, [0*16 + ecx]
pxor    xmm0, xmm7
movdqu  xmm7, [1*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [2*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [3*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [4*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [5*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [6*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [7*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [8*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [9*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [10*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [11*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [12*16 + ecx]
aesdeclast xmm0, xmm7
movdqu  [edx], xmm0
lea eax, [1*16 + eax]
lea edx, [1*16 + edx]
sub edi, 1*16
jmp .Lmasm_14_loop1
.Lmasm_15_bail:
xor eax, eax
pop     edi
ret
ALIGN 16
_intel_aes_decrypt_ecb_256:
intel_aes_decrypt_ecb_256:
push    edi
mov     ecx,    [esp + 2*4 + 0*4]
mov     edx,     [esp + 2*4 + 1*4]
mov     eax,      [esp + 2*4 + 4*4]
mov     edi,   [esp + 2*4 + 5*4]
.Lmasm_16_loop7:
cmp     edi, 7*16
jb      .Lmasm_17_loop1
movdqu  xmm0, [0*16 + eax]
movdqu  xmm1, [1*16 + eax]
movdqu  xmm2, [2*16 + eax]
movdqu  xmm3, [3*16 + eax]
movdqu  xmm4, [4*16 + eax]
movdqu  xmm5, [5*16 + eax]
movdqu  xmm6, [6*16 + eax]
movdqu  xmm7, [0*16 + ecx]
pxor    xmm0, xmm7
pxor    xmm1, xmm7
pxor    xmm2, xmm7
pxor    xmm3, xmm7
pxor    xmm4, xmm7
pxor    xmm5, xmm7
pxor    xmm6, xmm7
movdqu  xmm7, [1*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [2*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [3*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [4*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [5*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [6*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [7*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [8*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [9*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [10*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [11*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [12*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [13*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [14*16 + ecx]
aesdeclast  xmm0, xmm7
aesdeclast  xmm1, xmm7
aesdeclast  xmm2, xmm7
aesdeclast  xmm3, xmm7
aesdeclast  xmm4, xmm7
aesdeclast  xmm5, xmm7
aesdeclast  xmm6, xmm7
movdqu  [0*16 + edx], xmm0
movdqu  [1*16 + edx], xmm1
movdqu  [2*16 + edx], xmm2
movdqu  [3*16 + edx], xmm3
movdqu  [4*16 + edx], xmm4
movdqu  [5*16 + edx], xmm5
movdqu  [6*16 + edx], xmm6
lea eax, [7*16 + eax]
lea edx, [7*16 + edx]
sub edi, 7*16
jmp .Lmasm_16_loop7
.Lmasm_17_loop1:
cmp     edi, 1*16
jb      .Lmasm_18_bail
movdqu  xmm0, [eax]
movdqu  xmm7, [0*16 + ecx]
pxor    xmm0, xmm7
movdqu  xmm7, [1*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [2*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [3*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [4*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [5*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [6*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [7*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [8*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [9*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [10*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [11*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [12*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [13*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [14*16 + ecx]
aesdeclast xmm0, xmm7
movdqu  [edx], xmm0
lea eax, [1*16 + eax]
lea edx, [1*16 + edx]
sub edi, 1*16
jmp .Lmasm_17_loop1
.Lmasm_18_bail:
xor eax, eax
pop     edi
ret
ALIGN 16
_intel_aes_encrypt_init_128:
intel_aes_encrypt_init_128:
mov     ecx,        [esp + 1*4 + 0*4]
mov     edx,         [esp + 1*4 + 1*4]
movdqu  xmm1, [ecx]
movdqu  [edx], xmm1
movdqa  xmm2, xmm1
lea eax, Lcon1
movdqa  xmm0, [eax]
lea eax, Lmask
movdqa  xmm4, [eax]
mov eax, 8
Lenc_128_ks_loop:
lea edx, [16 + edx]
dec eax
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
movdqu  [edx], xmm1
movdqa  xmm2, xmm1
jne Lenc_128_ks_loop
lea eax, Lcon2
movdqa  xmm0, [eax]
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
movdqu  [16 + edx], xmm1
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
movdqu  [32 + edx], xmm1
movdqa  xmm2, xmm1
ret
ALIGN 16
_intel_aes_decrypt_init_128:
intel_aes_decrypt_init_128:
mov     ecx,        [esp + 1*4 + 0*4]
mov     edx,         [esp + 1*4 + 1*4]
push    edx
push    ecx
call    intel_aes_encrypt_init_128
pop     ecx
pop     edx
movdqu  xmm0, [0*16 + edx]
movdqu  xmm1, [10*16 + edx]
movdqu  [10*16 + edx], xmm0
movdqu  [0*16 + edx], xmm1
movdqu  xmm0, [1*16 + edx]
movdqu  xmm1, [(10-1)*16 + edx]
aesimc  xmm0, xmm0
aesimc  xmm1, xmm1
movdqu  [(10-1)*16 + edx], xmm0
movdqu  [1*16 + edx], xmm1
movdqu  xmm0, [2*16 + edx]
movdqu  xmm1, [(10-2)*16 + edx]
aesimc  xmm0, xmm0
aesimc  xmm1, xmm1
movdqu  [(10-2)*16 + edx], xmm0
movdqu  [2*16 + edx], xmm1
movdqu  xmm0, [3*16 + edx]
movdqu  xmm1, [(10-3)*16 + edx]
aesimc  xmm0, xmm0
aesimc  xmm1, xmm1
movdqu  [(10-3)*16 + edx], xmm0
movdqu  [3*16 + edx], xmm1
movdqu  xmm0, [4*16 + edx]
movdqu  xmm1, [(10-4)*16 + edx]
aesimc  xmm0, xmm0
aesimc  xmm1, xmm1
movdqu  [(10-4)*16 + edx], xmm0
movdqu  [4*16 + edx], xmm1
movdqu  xmm0, [5*16 + edx]
aesimc  xmm0, xmm0
movdqu  [5*16 + edx], xmm0
ret
ALIGN 16
_intel_aes_encrypt_init_192:
intel_aes_encrypt_init_192:
mov     ecx, [esp + 1*4 + 0*4]
mov     edx,  [esp + 1*4 + 1*4]
pxor    xmm3, xmm3
movdqu  xmm1, [ecx]
pinsrd  xmm3, dword [16 + ecx], 0
pinsrd  xmm3, dword [20 + ecx], 1
movdqu  [edx], xmm1
movdqa  xmm5, xmm3
lea eax, Lcon1
movdqu  xmm0, [eax]
lea eax, Lmask192
movdqu  xmm4, [eax]
mov eax, 4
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
movdqu  [16 + edx], xmm5
movdqu  [32 + edx], xmm6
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
movdqu  [48 + edx], xmm1
movdqa  xmm5, xmm3
lea edx, [48 + edx]
dec eax
jnz Lenc_192_ks_loop
movdqu  [16 + edx], xmm5
ret
ALIGN 16
_intel_aes_decrypt_init_192:
intel_aes_decrypt_init_192:
mov     ecx,        [esp + 1*4 + 0*4]
mov     edx,         [esp + 1*4 + 1*4]
push    edx
push    ecx
call    intel_aes_encrypt_init_192
pop     ecx
pop     edx
movdqu  xmm0, [0*16 + edx]
movdqu  xmm1, [12*16 + edx]
movdqu  [12*16 + edx], xmm0
movdqu  [0*16 + edx], xmm1
movdqu  xmm0, [1*16 + edx]
movdqu  xmm1, [(12-1)*16 + edx]
aesimc  xmm0, xmm0
aesimc  xmm1, xmm1
movdqu  [(12-1)*16 + edx], xmm0
movdqu  [1*16 + edx], xmm1
movdqu  xmm0, [2*16 + edx]
movdqu  xmm1, [(12-2)*16 + edx]
aesimc  xmm0, xmm0
aesimc  xmm1, xmm1
movdqu  [(12-2)*16 + edx], xmm0
movdqu  [2*16 + edx], xmm1
movdqu  xmm0, [3*16 + edx]
movdqu  xmm1, [(12-3)*16 + edx]
aesimc  xmm0, xmm0
aesimc  xmm1, xmm1
movdqu  [(12-3)*16 + edx], xmm0
movdqu  [3*16 + edx], xmm1
movdqu  xmm0, [4*16 + edx]
movdqu  xmm1, [(12-4)*16 + edx]
aesimc  xmm0, xmm0
aesimc  xmm1, xmm1
movdqu  [(12-4)*16 + edx], xmm0
movdqu  [4*16 + edx], xmm1
movdqu  xmm0, [5*16 + edx]
movdqu  xmm1, [(12-5)*16 + edx]
aesimc  xmm0, xmm0
aesimc  xmm1, xmm1
movdqu  [(12-5)*16 + edx], xmm0
movdqu  [5*16 + edx], xmm1
movdqu  xmm0, [6*16 + edx]
aesimc  xmm0, xmm0
movdqu  [6*16 + edx], xmm0
ret
ALIGN 16
_intel_aes_encrypt_init_256:
intel_aes_encrypt_init_256:
mov     ecx,    [esp + 1*4 + 0*4]
mov     edx,     [esp + 1*4 + 1*4]
movdqu  xmm1, [16*0 + ecx]
movdqu  xmm3, [16*1 + ecx]
movdqu  [16*0 + edx], xmm1
movdqu  [16*1 + edx], xmm3
lea eax, Lcon1
movdqu  xmm0, [eax]
lea eax, Lmask256
movdqu  xmm5, [eax]
pxor    xmm6, xmm6
mov eax, 6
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
movdqu  [16*2 + edx], xmm1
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
movdqu  [16*3 + edx], xmm3
lea edx, [32 + edx]
dec eax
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
movdqu  [16*2 + edx], xmm1
ret
ALIGN 16
_intel_aes_decrypt_init_256:
intel_aes_decrypt_init_256:
mov     ecx,        [esp + 1*4 + 0*4]
mov     edx,         [esp + 1*4 + 1*4]
push    edx
push    ecx
call    intel_aes_encrypt_init_256
pop     ecx
pop     edx
movdqu  xmm0, [0*16 + edx]
movdqu  xmm1, [14*16 + edx]
movdqu  [14*16 + edx], xmm0
movdqu  [0*16 + edx], xmm1
movdqu  xmm0, [1*16 + edx]
movdqu  xmm1, [(14-1)*16 + edx]
aesimc  xmm0, xmm0
aesimc  xmm1, xmm1
movdqu  [(14-1)*16 + edx], xmm0
movdqu  [1*16 + edx], xmm1
movdqu  xmm0, [2*16 + edx]
movdqu  xmm1, [(14-2)*16 + edx]
aesimc  xmm0, xmm0
aesimc  xmm1, xmm1
movdqu  [(14-2)*16 + edx], xmm0
movdqu  [2*16 + edx], xmm1
movdqu  xmm0, [3*16 + edx]
movdqu  xmm1, [(14-3)*16 + edx]
aesimc  xmm0, xmm0
aesimc  xmm1, xmm1
movdqu  [(14-3)*16 + edx], xmm0
movdqu  [3*16 + edx], xmm1
movdqu  xmm0, [4*16 + edx]
movdqu  xmm1, [(14-4)*16 + edx]
aesimc  xmm0, xmm0
aesimc  xmm1, xmm1
movdqu  [(14-4)*16 + edx], xmm0
movdqu  [4*16 + edx], xmm1
movdqu  xmm0, [5*16 + edx]
movdqu  xmm1, [(14-5)*16 + edx]
aesimc  xmm0, xmm0
aesimc  xmm1, xmm1
movdqu  [(14-5)*16 + edx], xmm0
movdqu  [5*16 + edx], xmm1
movdqu  xmm0, [6*16 + edx]
movdqu  xmm1, [(14-6)*16 + edx]
aesimc  xmm0, xmm0
aesimc  xmm1, xmm1
movdqu  [(14-6)*16 + edx], xmm0
movdqu  [6*16 + edx], xmm1
movdqu  xmm0, [7*16 + edx]
aesimc  xmm0, xmm0
movdqu  [7*16 + edx], xmm0
ret
ALIGN 16
_intel_aes_encrypt_cbc_128:
intel_aes_encrypt_cbc_128:
push    edi
mov     ecx,    [esp + 2*4 + 0*4]
mov     edx,     [esp + 2*4 + 1*4]
mov     eax,      [esp + 2*4 + 4*4]
mov     edi,   [esp + 2*4 + 5*4]
movdqu  xmm0, [252+ecx]
movdqu  xmm2, [0*16 + ecx]
movdqu  xmm3, [1*16 + ecx]
movdqu  xmm4, [2*16 + ecx]
movdqu  xmm5, [3*16 + ecx]
movdqu  xmm6, [4*16 + ecx]
.Lmasm_19_loop1:
cmp     edi, 1*16
jb      .Lmasm_20_bail
movdqu  xmm1, [eax]
pxor    xmm1, xmm2
pxor    xmm0, xmm1
aesenc  xmm0, xmm3
aesenc  xmm0, xmm4
aesenc  xmm0, xmm5
aesenc  xmm0, xmm6
movdqu  xmm7, [5*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [6*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [7*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [8*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [9*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [10*16 + ecx]
aesenclast xmm0, xmm7
movdqu  [edx], xmm0
lea eax, [1*16 + eax]
lea edx, [1*16 + edx]
sub edi, 1*16
jmp .Lmasm_19_loop1
.Lmasm_20_bail:
movdqu  [252+ecx], xmm0
xor eax, eax
pop edi
ret
ALIGN 16
_intel_aes_encrypt_cbc_192:
intel_aes_encrypt_cbc_192:
push    edi
mov     ecx,    [esp + 2*4 + 0*4]
mov     edx,     [esp + 2*4 + 1*4]
mov     eax,      [esp + 2*4 + 4*4]
mov     edi,   [esp + 2*4 + 5*4]
movdqu  xmm0, [252+ecx]
movdqu  xmm2, [0*16 + ecx]
movdqu  xmm3, [1*16 + ecx]
movdqu  xmm4, [2*16 + ecx]
movdqu  xmm5, [3*16 + ecx]
movdqu  xmm6, [4*16 + ecx]
.Lmasm_21_loop1:
cmp     edi, 1*16
jb      .Lmasm_22_bail
movdqu  xmm1, [eax]
pxor    xmm1, xmm2
pxor    xmm0, xmm1
aesenc  xmm0, xmm3
aesenc  xmm0, xmm4
aesenc  xmm0, xmm5
aesenc  xmm0, xmm6
movdqu  xmm7, [5*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [6*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [7*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [8*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [9*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [10*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [11*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [12*16 + ecx]
aesenclast xmm0, xmm7
movdqu  [edx], xmm0
lea eax, [1*16 + eax]
lea edx, [1*16 + edx]
sub edi, 1*16
jmp .Lmasm_21_loop1
.Lmasm_22_bail:
movdqu  [252+ecx], xmm0
xor eax, eax
pop edi
ret
ALIGN 16
_intel_aes_encrypt_cbc_256:
intel_aes_encrypt_cbc_256:
push    edi
mov     ecx,    [esp + 2*4 + 0*4]
mov     edx,     [esp + 2*4 + 1*4]
mov     eax,      [esp + 2*4 + 4*4]
mov     edi,   [esp + 2*4 + 5*4]
movdqu  xmm0, [252+ecx]
movdqu  xmm2, [0*16 + ecx]
movdqu  xmm3, [1*16 + ecx]
movdqu  xmm4, [2*16 + ecx]
movdqu  xmm5, [3*16 + ecx]
movdqu  xmm6, [4*16 + ecx]
.Lmasm_23_loop1:
cmp     edi, 1*16
jb      .Lmasm_24_bail
movdqu  xmm1, [eax]
pxor    xmm1, xmm2
pxor    xmm0, xmm1
aesenc  xmm0, xmm3
aesenc  xmm0, xmm4
aesenc  xmm0, xmm5
aesenc  xmm0, xmm6
movdqu  xmm7, [5*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [6*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [7*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [8*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [9*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [10*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [11*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [12*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [13*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [14*16 + ecx]
aesenclast xmm0, xmm7
movdqu  [edx], xmm0
lea eax, [1*16 + eax]
lea edx, [1*16 + edx]
sub edi, 1*16
jmp .Lmasm_23_loop1
.Lmasm_24_bail:
movdqu  [252+ecx], xmm0
xor eax, eax
pop edi
ret
ALIGN 16
_intel_aes_decrypt_cbc_128:
intel_aes_decrypt_cbc_128:
push    edi
mov     ecx,    [esp + 2*4 + 0*4]
mov     edx,     [esp + 2*4 + 1*4]
mov     eax,      [esp + 2*4 + 4*4]
mov     edi,   [esp + 2*4 + 5*4]
.Lmasm_25_loop7:
cmp     edi, 7*16
jb      .Lmasm_27_dec1
movdqu  xmm0, [0*16 + eax]
movdqu  xmm1, [1*16 + eax]
movdqu  xmm2, [2*16 + eax]
movdqu  xmm3, [3*16 + eax]
movdqu  xmm4, [4*16 + eax]
movdqu  xmm5, [5*16 + eax]
movdqu  xmm6, [6*16 + eax]
movdqu  xmm7, [0*16 + ecx]
pxor    xmm0, xmm7
pxor    xmm1, xmm7
pxor    xmm2, xmm7
pxor    xmm3, xmm7
pxor    xmm4, xmm7
pxor    xmm5, xmm7
pxor    xmm6, xmm7
movdqu  xmm7, [1*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [2*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [3*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [4*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [5*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [6*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [7*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [8*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [9*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [10*16 + ecx]
aesdeclast  xmm0, xmm7
aesdeclast  xmm1, xmm7
aesdeclast  xmm2, xmm7
aesdeclast  xmm3, xmm7
aesdeclast  xmm4, xmm7
aesdeclast  xmm5, xmm7
aesdeclast  xmm6, xmm7
movdqu  xmm7, [252 + ecx]
pxor    xmm0, xmm7
movdqu  xmm7, [0*16 + eax]
pxor    xmm1, xmm7
movdqu  xmm7, [1*16 + eax]
pxor    xmm2, xmm7
movdqu  xmm7, [2*16 + eax]
pxor    xmm3, xmm7
movdqu  xmm7, [3*16 + eax]
pxor    xmm4, xmm7
movdqu  xmm7, [4*16 + eax]
pxor    xmm5, xmm7
movdqu  xmm7, [5*16 + eax]
pxor    xmm6, xmm7
movdqu  xmm7, [6*16 + eax]
movdqu  [0*16 + edx], xmm0
movdqu  [1*16 + edx], xmm1
movdqu  [2*16 + edx], xmm2
movdqu  [3*16 + edx], xmm3
movdqu  [4*16 + edx], xmm4
movdqu  [5*16 + edx], xmm5
movdqu  [6*16 + edx], xmm6
movdqu  [252 + ecx], xmm7
lea eax, [7*16 + eax]
lea edx, [7*16 + edx]
sub edi, 7*16
jmp .Lmasm_25_loop7
.Lmasm_27_dec1:
movdqu  xmm3, [252 + ecx]
.Lmasm_26_loop1:
cmp     edi, 1*16
jb      .Lmasm_28_bail
movdqu  xmm0, [eax]
movdqa  xmm4, xmm0
movdqu  xmm7, [0*16 + ecx]
pxor    xmm0, xmm7
movdqu  xmm7, [1*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [2*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [3*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [4*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [5*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [6*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [7*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [8*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [9*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [10*16 + ecx]
aesdeclast xmm0, xmm7
pxor    xmm3, xmm0
movdqu  [edx], xmm3
movdqa  xmm3, xmm4
lea eax, [1*16 + eax]
lea edx, [1*16 + edx]
sub edi, 1*16
jmp .Lmasm_26_loop1
.Lmasm_28_bail:
movdqu  [252 + ecx], xmm3
xor eax, eax
pop     edi
ret
ALIGN 16
_intel_aes_decrypt_cbc_192:
intel_aes_decrypt_cbc_192:
push    edi
mov     ecx,    [esp + 2*4 + 0*4]
mov     edx,     [esp + 2*4 + 1*4]
mov     eax,      [esp + 2*4 + 4*4]
mov     edi,   [esp + 2*4 + 5*4]
.Lmasm_29_loop7:
cmp     edi, 7*16
jb      .Lmasm_31_dec1
movdqu  xmm0, [0*16 + eax]
movdqu  xmm1, [1*16 + eax]
movdqu  xmm2, [2*16 + eax]
movdqu  xmm3, [3*16 + eax]
movdqu  xmm4, [4*16 + eax]
movdqu  xmm5, [5*16 + eax]
movdqu  xmm6, [6*16 + eax]
movdqu  xmm7, [0*16 + ecx]
pxor    xmm0, xmm7
pxor    xmm1, xmm7
pxor    xmm2, xmm7
pxor    xmm3, xmm7
pxor    xmm4, xmm7
pxor    xmm5, xmm7
pxor    xmm6, xmm7
movdqu  xmm7, [1*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [2*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [3*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [4*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [5*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [6*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [7*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [8*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [9*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [10*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [11*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [12*16 + ecx]
aesdeclast  xmm0, xmm7
aesdeclast  xmm1, xmm7
aesdeclast  xmm2, xmm7
aesdeclast  xmm3, xmm7
aesdeclast  xmm4, xmm7
aesdeclast  xmm5, xmm7
aesdeclast  xmm6, xmm7
movdqu  xmm7, [252 + ecx]
pxor    xmm0, xmm7
movdqu  xmm7, [0*16 + eax]
pxor    xmm1, xmm7
movdqu  xmm7, [1*16 + eax]
pxor    xmm2, xmm7
movdqu  xmm7, [2*16 + eax]
pxor    xmm3, xmm7
movdqu  xmm7, [3*16 + eax]
pxor    xmm4, xmm7
movdqu  xmm7, [4*16 + eax]
pxor    xmm5, xmm7
movdqu  xmm7, [5*16 + eax]
pxor    xmm6, xmm7
movdqu  xmm7, [6*16 + eax]
movdqu  [0*16 + edx], xmm0
movdqu  [1*16 + edx], xmm1
movdqu  [2*16 + edx], xmm2
movdqu  [3*16 + edx], xmm3
movdqu  [4*16 + edx], xmm4
movdqu  [5*16 + edx], xmm5
movdqu  [6*16 + edx], xmm6
movdqu  [252 + ecx], xmm7
lea eax, [7*16 + eax]
lea edx, [7*16 + edx]
sub edi, 7*16
jmp .Lmasm_29_loop7
.Lmasm_31_dec1:
movdqu  xmm3, [252 + ecx]
.Lmasm_30_loop1:
cmp     edi, 1*16
jb      .Lmasm_32_bail
movdqu  xmm0, [eax]
movdqa  xmm4, xmm0
movdqu  xmm7, [0*16 + ecx]
pxor    xmm0, xmm7
movdqu  xmm7, [1*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [2*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [3*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [4*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [5*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [6*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [7*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [8*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [9*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [10*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [11*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [12*16 + ecx]
aesdeclast xmm0, xmm7
pxor    xmm3, xmm0
movdqu  [edx], xmm3
movdqa  xmm3, xmm4
lea eax, [1*16 + eax]
lea edx, [1*16 + edx]
sub edi, 1*16
jmp .Lmasm_30_loop1
.Lmasm_32_bail:
movdqu  [252 + ecx], xmm3
xor eax, eax
pop     edi
ret
ALIGN 16
_intel_aes_decrypt_cbc_256:
intel_aes_decrypt_cbc_256:
push    edi
mov     ecx,    [esp + 2*4 + 0*4]
mov     edx,     [esp + 2*4 + 1*4]
mov     eax,      [esp + 2*4 + 4*4]
mov     edi,   [esp + 2*4 + 5*4]
.Lmasm_33_loop7:
cmp     edi, 7*16
jb      .Lmasm_35_dec1
movdqu  xmm0, [0*16 + eax]
movdqu  xmm1, [1*16 + eax]
movdqu  xmm2, [2*16 + eax]
movdqu  xmm3, [3*16 + eax]
movdqu  xmm4, [4*16 + eax]
movdqu  xmm5, [5*16 + eax]
movdqu  xmm6, [6*16 + eax]
movdqu  xmm7, [0*16 + ecx]
pxor    xmm0, xmm7
pxor    xmm1, xmm7
pxor    xmm2, xmm7
pxor    xmm3, xmm7
pxor    xmm4, xmm7
pxor    xmm5, xmm7
pxor    xmm6, xmm7
movdqu  xmm7, [1*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [2*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [3*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [4*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [5*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [6*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [7*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [8*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [9*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [10*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [11*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [12*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [13*16 + ecx]
aesdec  xmm0, xmm7
aesdec  xmm1, xmm7
aesdec  xmm2, xmm7
aesdec  xmm3, xmm7
aesdec  xmm4, xmm7
aesdec  xmm5, xmm7
aesdec  xmm6, xmm7
movdqu  xmm7, [14*16 + ecx]
aesdeclast  xmm0, xmm7
aesdeclast  xmm1, xmm7
aesdeclast  xmm2, xmm7
aesdeclast  xmm3, xmm7
aesdeclast  xmm4, xmm7
aesdeclast  xmm5, xmm7
aesdeclast  xmm6, xmm7
movdqu  xmm7, [252 + ecx]
pxor    xmm0, xmm7
movdqu  xmm7, [0*16 + eax]
pxor    xmm1, xmm7
movdqu  xmm7, [1*16 + eax]
pxor    xmm2, xmm7
movdqu  xmm7, [2*16 + eax]
pxor    xmm3, xmm7
movdqu  xmm7, [3*16 + eax]
pxor    xmm4, xmm7
movdqu  xmm7, [4*16 + eax]
pxor    xmm5, xmm7
movdqu  xmm7, [5*16 + eax]
pxor    xmm6, xmm7
movdqu  xmm7, [6*16 + eax]
movdqu  [0*16 + edx], xmm0
movdqu  [1*16 + edx], xmm1
movdqu  [2*16 + edx], xmm2
movdqu  [3*16 + edx], xmm3
movdqu  [4*16 + edx], xmm4
movdqu  [5*16 + edx], xmm5
movdqu  [6*16 + edx], xmm6
movdqu  [252 + ecx], xmm7
lea eax, [7*16 + eax]
lea edx, [7*16 + edx]
sub edi, 7*16
jmp .Lmasm_33_loop7
.Lmasm_35_dec1:
movdqu  xmm3, [252 + ecx]
.Lmasm_34_loop1:
cmp     edi, 1*16
jb      .Lmasm_36_bail
movdqu  xmm0, [eax]
movdqa  xmm4, xmm0
movdqu  xmm7, [0*16 + ecx]
pxor    xmm0, xmm7
movdqu  xmm7, [1*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [2*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [3*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [4*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [5*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [6*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [7*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [8*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [9*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [10*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [11*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [12*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [13*16 + ecx]
aesdec  xmm0, xmm7
movdqu  xmm7, [14*16 + ecx]
aesdeclast xmm0, xmm7
pxor    xmm3, xmm0
movdqu  [edx], xmm3
movdqa  xmm3, xmm4
lea eax, [1*16 + eax]
lea edx, [1*16 + edx]
sub edi, 1*16
jmp .Lmasm_34_loop1
.Lmasm_36_bail:
movdqu  [252 + ecx], xmm3
xor eax, eax
pop     edi
ret
ALIGN 16
_intel_aes_encrypt_ctr_128:
intel_aes_encrypt_ctr_128:
push    edi
push    esi
push    ebx
push    ebp
mov     esi, [esp + 4*5 + 0*4]
mov     edx, [esp + 4*5 + 1*4]
mov     eax,  [esp + 4*5 + 4*4]
mov     edi, [esp + 4*5 + 5*4]
mov     ecx, [4+esi]
mov     ebp, esp
sub     esp, 7*16
and     esp, -16
movdqu  xmm0, [8+esi]
mov     esi, [esi + 8 + 3*4]
bswap   esi
movdqu  xmm1, [ecx + 0*16]
pxor    xmm0, xmm1
movdqa  [esp + 0*16], xmm0
movdqa  [esp + 1*16], xmm0
movdqa  [esp + 2*16], xmm0
movdqa  [esp + 3*16], xmm0
movdqa  [esp + 4*16], xmm0
movdqa  [esp + 5*16], xmm0
movdqa  [esp + 6*16], xmm0
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + 1*16 + 3*4], ebx
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + 2*16 + 3*4], ebx
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + 3*16 + 3*4], ebx
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + 4*16 + 3*4], ebx
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + 5*16 + 3*4], ebx
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + 6*16 + 3*4], ebx
.Lmasm_37_loop7:
cmp     edi, 7*16
jb      .Lmasm_38_loop1
movdqu  xmm0, [0*16 + esp]
movdqu  xmm1, [1*16 + esp]
movdqu  xmm2, [2*16 + esp]
movdqu  xmm3, [3*16 + esp]
movdqu  xmm4, [4*16 + esp]
movdqu  xmm5, [5*16 + esp]
movdqu  xmm6, [6*16 + esp]
movdqu  xmm7, [1*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + (1-1)*16 + 3*4], ebx
movdqu  xmm7, [2*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + (2-1)*16 + 3*4], ebx
movdqu  xmm7, [3*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + (3-1)*16 + 3*4], ebx
movdqu  xmm7, [4*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + (4-1)*16 + 3*4], ebx
movdqu  xmm7, [5*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + (5-1)*16 + 3*4], ebx
movdqu  xmm7, [6*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + (6-1)*16 + 3*4], ebx
movdqu  xmm7, [7*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + (7-1)*16 + 3*4], ebx
movdqu  xmm7, [8*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [9*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [10*16 + ecx]
aesenclast  xmm0, xmm7
aesenclast  xmm1, xmm7
aesenclast  xmm2, xmm7
aesenclast  xmm3, xmm7
aesenclast  xmm4, xmm7
aesenclast  xmm5, xmm7
aesenclast  xmm6, xmm7
movdqu  xmm7, [0*16 + eax]
pxor    xmm0, xmm7
movdqu  xmm7, [1*16 + eax]
pxor    xmm1, xmm7
movdqu  xmm7, [2*16 + eax]
pxor    xmm2, xmm7
movdqu  xmm7, [3*16 + eax]
pxor    xmm3, xmm7
movdqu  xmm7, [4*16 + eax]
pxor    xmm4, xmm7
movdqu  xmm7, [5*16 + eax]
pxor    xmm5, xmm7
movdqu  xmm7, [6*16 + eax]
pxor    xmm6, xmm7
movdqu  [0*16 + edx], xmm0
movdqu  [1*16 + edx], xmm1
movdqu  [2*16 + edx], xmm2
movdqu  [3*16 + edx], xmm3
movdqu  [4*16 + edx], xmm4
movdqu  [5*16 + edx], xmm5
movdqu  [6*16 + edx], xmm6
lea eax, [7*16 + eax]
lea edx, [7*16 + edx]
sub edi, 7*16
jmp .Lmasm_37_loop7
.Lmasm_38_loop1:
cmp     edi, 1*16
jb      .Lmasm_40_bail
movdqu  xmm0, [esp]
add     esp, 16
movdqu  xmm7, [1*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [2*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [3*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [4*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [5*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [6*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [7*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [8*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [9*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [10*16 + ecx]
aesenclast xmm0, xmm7
movdqu  xmm7, [eax]
pxor    xmm0, xmm7
movdqu  [edx], xmm0
lea eax, [1*16 + eax]
lea edx, [1*16 + edx]
sub edi, 1*16
jmp .Lmasm_38_loop1
.Lmasm_40_bail:
mov     esi, [ebp + 4*5 + 0*4]
movdqu  xmm0, [esp]
movdqu  xmm1, [ecx + 0*16]
pxor    xmm0, xmm1
movdqu  [8+esi], xmm0
xor     eax, eax
mov     esp, ebp
pop     ebp
pop     ebx
pop     esi
pop     edi
ret
ALIGN 16
_intel_aes_encrypt_ctr_192:
intel_aes_encrypt_ctr_192:
push    edi
push    esi
push    ebx
push    ebp
mov     esi, [esp + 4*5 + 0*4]
mov     edx, [esp + 4*5 + 1*4]
mov     eax,  [esp + 4*5 + 4*4]
mov     edi, [esp + 4*5 + 5*4]
mov     ecx, [4+esi]
mov     ebp, esp
sub     esp, 7*16
and     esp, -16
movdqu  xmm0, [8+esi]
mov     esi, [esi + 8 + 3*4]
bswap   esi
movdqu  xmm1, [ecx + 0*16]
pxor    xmm0, xmm1
movdqa  [esp + 0*16], xmm0
movdqa  [esp + 1*16], xmm0
movdqa  [esp + 2*16], xmm0
movdqa  [esp + 3*16], xmm0
movdqa  [esp + 4*16], xmm0
movdqa  [esp + 5*16], xmm0
movdqa  [esp + 6*16], xmm0
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + 1*16 + 3*4], ebx
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + 2*16 + 3*4], ebx
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + 3*16 + 3*4], ebx
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + 4*16 + 3*4], ebx
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + 5*16 + 3*4], ebx
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + 6*16 + 3*4], ebx
.Lmasm_41_loop7:
cmp     edi, 7*16
jb      .Lmasm_42_loop1
movdqu  xmm0, [0*16 + esp]
movdqu  xmm1, [1*16 + esp]
movdqu  xmm2, [2*16 + esp]
movdqu  xmm3, [3*16 + esp]
movdqu  xmm4, [4*16 + esp]
movdqu  xmm5, [5*16 + esp]
movdqu  xmm6, [6*16 + esp]
movdqu  xmm7, [1*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + (1-1)*16 + 3*4], ebx
movdqu  xmm7, [2*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + (2-1)*16 + 3*4], ebx
movdqu  xmm7, [3*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + (3-1)*16 + 3*4], ebx
movdqu  xmm7, [4*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + (4-1)*16 + 3*4], ebx
movdqu  xmm7, [5*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + (5-1)*16 + 3*4], ebx
movdqu  xmm7, [6*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + (6-1)*16 + 3*4], ebx
movdqu  xmm7, [7*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + (7-1)*16 + 3*4], ebx
movdqu  xmm7, [8*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [9*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [10*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [11*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [12*16 + ecx]
aesenclast  xmm0, xmm7
aesenclast  xmm1, xmm7
aesenclast  xmm2, xmm7
aesenclast  xmm3, xmm7
aesenclast  xmm4, xmm7
aesenclast  xmm5, xmm7
aesenclast  xmm6, xmm7
movdqu  xmm7, [0*16 + eax]
pxor    xmm0, xmm7
movdqu  xmm7, [1*16 + eax]
pxor    xmm1, xmm7
movdqu  xmm7, [2*16 + eax]
pxor    xmm2, xmm7
movdqu  xmm7, [3*16 + eax]
pxor    xmm3, xmm7
movdqu  xmm7, [4*16 + eax]
pxor    xmm4, xmm7
movdqu  xmm7, [5*16 + eax]
pxor    xmm5, xmm7
movdqu  xmm7, [6*16 + eax]
pxor    xmm6, xmm7
movdqu  [0*16 + edx], xmm0
movdqu  [1*16 + edx], xmm1
movdqu  [2*16 + edx], xmm2
movdqu  [3*16 + edx], xmm3
movdqu  [4*16 + edx], xmm4
movdqu  [5*16 + edx], xmm5
movdqu  [6*16 + edx], xmm6
lea eax, [7*16 + eax]
lea edx, [7*16 + edx]
sub edi, 7*16
jmp .Lmasm_41_loop7
.Lmasm_42_loop1:
cmp     edi, 1*16
jb      .Lmasm_44_bail
movdqu  xmm0, [esp]
add     esp, 16
movdqu  xmm7, [1*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [2*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [3*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [4*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [5*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [6*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [7*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [8*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [9*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [10*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [11*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [12*16 + ecx]
aesenclast xmm0, xmm7
movdqu  xmm7, [eax]
pxor    xmm0, xmm7
movdqu  [edx], xmm0
lea eax, [1*16 + eax]
lea edx, [1*16 + edx]
sub edi, 1*16
jmp .Lmasm_42_loop1
.Lmasm_44_bail:
mov     esi, [ebp + 4*5 + 0*4]
movdqu  xmm0, [esp]
movdqu  xmm1, [ecx + 0*16]
pxor    xmm0, xmm1
movdqu  [8+esi], xmm0
xor     eax, eax
mov     esp, ebp
pop     ebp
pop     ebx
pop     esi
pop     edi
ret
ALIGN 16
_intel_aes_encrypt_ctr_256:
intel_aes_encrypt_ctr_256:
push    edi
push    esi
push    ebx
push    ebp
mov     esi, [esp + 4*5 + 0*4]
mov     edx, [esp + 4*5 + 1*4]
mov     eax,  [esp + 4*5 + 4*4]
mov     edi, [esp + 4*5 + 5*4]
mov     ecx, [4+esi]
mov     ebp, esp
sub     esp, 7*16
and     esp, -16
movdqu  xmm0, [8+esi]
mov     esi, [esi + 8 + 3*4]
bswap   esi
movdqu  xmm1, [ecx + 0*16]
pxor    xmm0, xmm1
movdqa  [esp + 0*16], xmm0
movdqa  [esp + 1*16], xmm0
movdqa  [esp + 2*16], xmm0
movdqa  [esp + 3*16], xmm0
movdqa  [esp + 4*16], xmm0
movdqa  [esp + 5*16], xmm0
movdqa  [esp + 6*16], xmm0
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + 1*16 + 3*4], ebx
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + 2*16 + 3*4], ebx
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + 3*16 + 3*4], ebx
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + 4*16 + 3*4], ebx
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + 5*16 + 3*4], ebx
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + 6*16 + 3*4], ebx
.Lmasm_45_loop7:
cmp     edi, 7*16
jb      .Lmasm_46_loop1
movdqu  xmm0, [0*16 + esp]
movdqu  xmm1, [1*16 + esp]
movdqu  xmm2, [2*16 + esp]
movdqu  xmm3, [3*16 + esp]
movdqu  xmm4, [4*16 + esp]
movdqu  xmm5, [5*16 + esp]
movdqu  xmm6, [6*16 + esp]
movdqu  xmm7, [1*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + (1-1)*16 + 3*4], ebx
movdqu  xmm7, [2*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + (2-1)*16 + 3*4], ebx
movdqu  xmm7, [3*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + (3-1)*16 + 3*4], ebx
movdqu  xmm7, [4*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + (4-1)*16 + 3*4], ebx
movdqu  xmm7, [5*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + (5-1)*16 + 3*4], ebx
movdqu  xmm7, [6*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + (6-1)*16 + 3*4], ebx
movdqu  xmm7, [7*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
inc     esi
mov     ebx, esi
bswap   ebx
xor     ebx, [ecx + 3*4]
mov     [esp + (7-1)*16 + 3*4], ebx
movdqu  xmm7, [8*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [9*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [10*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [11*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [12*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [13*16 + ecx]
aesenc  xmm0, xmm7
aesenc  xmm1, xmm7
aesenc  xmm2, xmm7
aesenc  xmm3, xmm7
aesenc  xmm4, xmm7
aesenc  xmm5, xmm7
aesenc  xmm6, xmm7
movdqu  xmm7, [14*16 + ecx]
aesenclast  xmm0, xmm7
aesenclast  xmm1, xmm7
aesenclast  xmm2, xmm7
aesenclast  xmm3, xmm7
aesenclast  xmm4, xmm7
aesenclast  xmm5, xmm7
aesenclast  xmm6, xmm7
movdqu  xmm7, [0*16 + eax]
pxor    xmm0, xmm7
movdqu  xmm7, [1*16 + eax]
pxor    xmm1, xmm7
movdqu  xmm7, [2*16 + eax]
pxor    xmm2, xmm7
movdqu  xmm7, [3*16 + eax]
pxor    xmm3, xmm7
movdqu  xmm7, [4*16 + eax]
pxor    xmm4, xmm7
movdqu  xmm7, [5*16 + eax]
pxor    xmm5, xmm7
movdqu  xmm7, [6*16 + eax]
pxor    xmm6, xmm7
movdqu  [0*16 + edx], xmm0
movdqu  [1*16 + edx], xmm1
movdqu  [2*16 + edx], xmm2
movdqu  [3*16 + edx], xmm3
movdqu  [4*16 + edx], xmm4
movdqu  [5*16 + edx], xmm5
movdqu  [6*16 + edx], xmm6
lea eax, [7*16 + eax]
lea edx, [7*16 + edx]
sub edi, 7*16
jmp .Lmasm_45_loop7
.Lmasm_46_loop1:
cmp     edi, 1*16
jb      .Lmasm_48_bail
movdqu  xmm0, [esp]
add     esp, 16
movdqu  xmm7, [1*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [2*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [3*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [4*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [5*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [6*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [7*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [8*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [9*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [10*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [11*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [12*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [13*16 + ecx]
aesenc  xmm0, xmm7
movdqu  xmm7, [14*16 + ecx]
aesenclast xmm0, xmm7
movdqu  xmm7, [eax]
pxor    xmm0, xmm7
movdqu  [edx], xmm0
lea eax, [1*16 + eax]
lea edx, [1*16 + edx]
sub edi, 1*16
jmp .Lmasm_46_loop1
.Lmasm_48_bail:
mov     esi, [ebp + 4*5 + 0*4]
movdqu  xmm0, [esp]
movdqu  xmm1, [ecx + 0*16]
pxor    xmm0, xmm1
movdqu  [8+esi], xmm0
xor     eax, eax
mov     esp, ebp
pop     ebp
pop     ebx
pop     esi
pop     edi
ret
