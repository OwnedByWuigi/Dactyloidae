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
Lone            dq 1,0
Ltwo            dq 2,0
Lbswap_mask     db 15,14,13,12,11,10,9,8,7,6,5,4,3,2,1,0
Lshuff_mask     dq 0f0f0f0f0f0f0f0fh, 0f0f0f0f0f0f0f0fh
Lpoly           dq 01h, 0c200000000000000h
section .text
global intel_aes_gcmTAG
global intel_aes_gcmINIT
global intel_aes_gcmAAD
global intel_aes_gcmENC
global intel_aes_gcmDEC

ALIGN 16
intel_aes_gcmTAG:
mov     r10, [rsp + 1*8 + 4*8]
mov     r11, [rsp + 1*8 + 5*8]
vzeroupper
vmovdqu xmm0, oword [rdx]
vpxor   xmm1, xmm1, xmm1
shl     r8, 3
shl     r9, 3
vpinsrd xmm1, xmm1, r8d, 0
vpinsrd xmm1, xmm1, r9d, 2
shr r8, 32
shr r9, 32
vpinsrd xmm1, xmm1, r8d, 1
vpinsrd xmm1, xmm1, r9d, 3
vpxor   xmm0, xmm0, xmm1
vmovdqu xmm1, oword [rcx]
vpclmulqdq  xmm2, xmm1, xmm0, 0h
vpclmulqdq  xmm5, xmm1, xmm0, 011h
vpshufd     xmm3, xmm1, 78
vpshufd     xmm4, xmm0, 78
vpxor       xmm3, xmm3, xmm1
vpxor       xmm4, xmm4, xmm0
vpclmulqdq  xmm3, xmm3, xmm4, 0h
vpxor       xmm3, xmm3, xmm2
vpxor       xmm3, xmm3, xmm5
vpslldq     xmm4, xmm3, 8
vpsrldq     xmm3, xmm3, 8
vpxor       xmm2, xmm2, xmm4
vpxor       xmm5, xmm5, xmm3
vpclmulqdq  xmm3, xmm2, [Lpoly], 010h
vpshufd     xmm4, xmm2, 78
vpxor       xmm2, xmm3, xmm4
vpclmulqdq  xmm3, xmm2, [Lpoly], 010h
vpshufd     xmm4, xmm2, 78
vpxor       xmm2, xmm3, xmm4
vpxor       xmm0, xmm2, xmm5
vpshufb xmm0, xmm0, [Lbswap_mask]
vpxor   xmm0, xmm0, [r10]
vmovdqu oword [r11], xmm0
vzeroupper
ret
ALIGN 16
intel_aes_gcmINIT:
vzeroupper
vmovdqu xmm0, oword [rdx]
lea rdx, [16 + rdx]
dec r8d
Lenc_loop:
vaesenc xmm0, xmm0, [rdx]
lea rdx, [16 + rdx]
dec r8d
jnz Lenc_loop
vaesenclast xmm0, xmm0, [rdx]
vpshufb xmm0, xmm0, [Lbswap_mask]
vpsrad  xmm3, xmm0, 31
vpshufd xmm3, xmm3, 0ffh
vpand   xmm5, xmm3, [Lpoly]
vpsrld  xmm3, xmm0, 31
vpslld  xmm4, xmm0, 1
vpslldq xmm3, xmm3, 4
vpxor   xmm0, xmm4, xmm3
vpxor   xmm0, xmm0, xmm5
vmovdqu xmm1, xmm0
vmovdqu oword [rcx + 0*16], xmm0
vpshufd xmm2, xmm0, 78
vpxor   xmm2, xmm2, xmm0
vmovdqu oword [rcx + 8*16 + 0*16], xmm2
vpclmulqdq  xmm2, xmm1, xmm0, 0h
vpclmulqdq  xmm5, xmm1, xmm0, 011h
vpshufd     xmm3, xmm1, 78
vpshufd     xmm4, xmm0, 78
vpxor       xmm3, xmm3, xmm1
vpxor       xmm4, xmm4, xmm0
vpclmulqdq  xmm3, xmm3, xmm4, 0h
vpxor       xmm3, xmm3, xmm2
vpxor       xmm3, xmm3, xmm5
vpslldq     xmm4, xmm3, 8
vpsrldq     xmm3, xmm3, 8
vpxor       xmm2, xmm2, xmm4
vpxor       xmm5, xmm5, xmm3
vpclmulqdq  xmm3, xmm2, [Lpoly], 010h
vpshufd     xmm4, xmm2, 78
vpxor       xmm2, xmm3, xmm4
vpclmulqdq  xmm3, xmm2, [Lpoly], 010h
vpshufd     xmm4, xmm2, 78
vpxor       xmm2, xmm3, xmm4
vpxor       xmm0, xmm2, xmm5
vmovdqu oword [rcx + 1*16], xmm0
vpshufd xmm2, xmm0, 78
vpxor   xmm2, xmm2, xmm0
vmovdqu oword [rcx + 8*16 + 1*16], xmm2
vpclmulqdq  xmm2, xmm1, xmm0, 0h
vpclmulqdq  xmm5, xmm1, xmm0, 011h
vpshufd     xmm3, xmm1, 78
vpshufd     xmm4, xmm0, 78
vpxor       xmm3, xmm3, xmm1
vpxor       xmm4, xmm4, xmm0
vpclmulqdq  xmm3, xmm3, xmm4, 0h
vpxor       xmm3, xmm3, xmm2
vpxor       xmm3, xmm3, xmm5
vpslldq     xmm4, xmm3, 8
vpsrldq     xmm3, xmm3, 8
vpxor       xmm2, xmm2, xmm4
vpxor       xmm5, xmm5, xmm3
vpclmulqdq  xmm3, xmm2, [Lpoly], 010h
vpshufd     xmm4, xmm2, 78
vpxor       xmm2, xmm3, xmm4
vpclmulqdq  xmm3, xmm2, [Lpoly], 010h
vpshufd     xmm4, xmm2, 78
vpxor       xmm2, xmm3, xmm4
vpxor       xmm0, xmm2, xmm5
vmovdqu oword [rcx + 2*16], xmm0
vpshufd xmm2, xmm0, 78
vpxor   xmm2, xmm2, xmm0
vmovdqu oword [rcx + 8*16 + 2*16], xmm2
vpclmulqdq  xmm2, xmm1, xmm0, 0h
vpclmulqdq  xmm5, xmm1, xmm0, 011h
vpshufd     xmm3, xmm1, 78
vpshufd     xmm4, xmm0, 78
vpxor       xmm3, xmm3, xmm1
vpxor       xmm4, xmm4, xmm0
vpclmulqdq  xmm3, xmm3, xmm4, 0h
vpxor       xmm3, xmm3, xmm2
vpxor       xmm3, xmm3, xmm5
vpslldq     xmm4, xmm3, 8
vpsrldq     xmm3, xmm3, 8
vpxor       xmm2, xmm2, xmm4
vpxor       xmm5, xmm5, xmm3
vpclmulqdq  xmm3, xmm2, [Lpoly], 010h
vpshufd     xmm4, xmm2, 78
vpxor       xmm2, xmm3, xmm4
vpclmulqdq  xmm3, xmm2, [Lpoly], 010h
vpshufd     xmm4, xmm2, 78
vpxor       xmm2, xmm3, xmm4
vpxor       xmm0, xmm2, xmm5
vmovdqu oword [rcx + 3*16], xmm0
vpshufd xmm2, xmm0, 78
vpxor   xmm2, xmm2, xmm0
vmovdqu oword [rcx + 8*16 + 3*16], xmm2
vpclmulqdq  xmm2, xmm1, xmm0, 0h
vpclmulqdq  xmm5, xmm1, xmm0, 011h
vpshufd     xmm3, xmm1, 78
vpshufd     xmm4, xmm0, 78
vpxor       xmm3, xmm3, xmm1
vpxor       xmm4, xmm4, xmm0
vpclmulqdq  xmm3, xmm3, xmm4, 0h
vpxor       xmm3, xmm3, xmm2
vpxor       xmm3, xmm3, xmm5
vpslldq     xmm4, xmm3, 8
vpsrldq     xmm3, xmm3, 8
vpxor       xmm2, xmm2, xmm4
vpxor       xmm5, xmm5, xmm3
vpclmulqdq  xmm3, xmm2, [Lpoly], 010h
vpshufd     xmm4, xmm2, 78
vpxor       xmm2, xmm3, xmm4
vpclmulqdq  xmm3, xmm2, [Lpoly], 010h
vpshufd     xmm4, xmm2, 78
vpxor       xmm2, xmm3, xmm4
vpxor       xmm0, xmm2, xmm5
vmovdqu oword [rcx + 4*16], xmm0
vpshufd xmm2, xmm0, 78
vpxor   xmm2, xmm2, xmm0
vmovdqu oword [rcx + 8*16 + 4*16], xmm2
vpclmulqdq  xmm2, xmm1, xmm0, 0h
vpclmulqdq  xmm5, xmm1, xmm0, 011h
vpshufd     xmm3, xmm1, 78
vpshufd     xmm4, xmm0, 78
vpxor       xmm3, xmm3, xmm1
vpxor       xmm4, xmm4, xmm0
vpclmulqdq  xmm3, xmm3, xmm4, 0h
vpxor       xmm3, xmm3, xmm2
vpxor       xmm3, xmm3, xmm5
vpslldq     xmm4, xmm3, 8
vpsrldq     xmm3, xmm3, 8
vpxor       xmm2, xmm2, xmm4
vpxor       xmm5, xmm5, xmm3
vpclmulqdq  xmm3, xmm2, [Lpoly], 010h
vpshufd     xmm4, xmm2, 78
vpxor       xmm2, xmm3, xmm4
vpclmulqdq  xmm3, xmm2, [Lpoly], 010h
vpshufd     xmm4, xmm2, 78
vpxor       xmm2, xmm3, xmm4
vpxor       xmm0, xmm2, xmm5
vmovdqu oword [rcx + 5*16], xmm0
vpshufd xmm2, xmm0, 78
vpxor   xmm2, xmm2, xmm0
vmovdqu oword [rcx + 8*16 + 5*16], xmm2
vpclmulqdq  xmm2, xmm1, xmm0, 0h
vpclmulqdq  xmm5, xmm1, xmm0, 011h
vpshufd     xmm3, xmm1, 78
vpshufd     xmm4, xmm0, 78
vpxor       xmm3, xmm3, xmm1
vpxor       xmm4, xmm4, xmm0
vpclmulqdq  xmm3, xmm3, xmm4, 0h
vpxor       xmm3, xmm3, xmm2
vpxor       xmm3, xmm3, xmm5
vpslldq     xmm4, xmm3, 8
vpsrldq     xmm3, xmm3, 8
vpxor       xmm2, xmm2, xmm4
vpxor       xmm5, xmm5, xmm3
vpclmulqdq  xmm3, xmm2, [Lpoly], 010h
vpshufd     xmm4, xmm2, 78
vpxor       xmm2, xmm3, xmm4
vpclmulqdq  xmm3, xmm2, [Lpoly], 010h
vpshufd     xmm4, xmm2, 78
vpxor       xmm2, xmm3, xmm4
vpxor       xmm0, xmm2, xmm5
vmovdqu oword [rcx + 6*16], xmm0
vpshufd xmm2, xmm0, 78
vpxor   xmm2, xmm2, xmm0
vmovdqu oword [rcx + 8*16 + 6*16], xmm2
vpclmulqdq  xmm2, xmm1, xmm0, 0h
vpclmulqdq  xmm5, xmm1, xmm0, 011h
vpshufd     xmm3, xmm1, 78
vpshufd     xmm4, xmm0, 78
vpxor       xmm3, xmm3, xmm1
vpxor       xmm4, xmm4, xmm0
vpclmulqdq  xmm3, xmm3, xmm4, 0h
vpxor       xmm3, xmm3, xmm2
vpxor       xmm3, xmm3, xmm5
vpslldq     xmm4, xmm3, 8
vpsrldq     xmm3, xmm3, 8
vpxor       xmm2, xmm2, xmm4
vpxor       xmm5, xmm5, xmm3
vpclmulqdq  xmm3, xmm2, [Lpoly], 010h
vpshufd     xmm4, xmm2, 78
vpxor       xmm2, xmm3, xmm4
vpclmulqdq  xmm3, xmm2, [Lpoly], 010h
vpshufd     xmm4, xmm2, 78
vpxor       xmm2, xmm3, xmm4
vpxor       xmm0, xmm2, xmm5
vmovdqu oword [rcx + 7*16], xmm0
vpshufd xmm2, xmm0, 78
vpxor   xmm2, xmm2, xmm0
vmovdqu oword [rcx + 8*16 + 7*16], xmm2
vzeroupper
ret
ALIGN 16
intel_aes_gcmAAD:
test  r8, r8
jnz   LbeginAAD
ret
LbeginAAD:
vzeroupper
sub rsp, 2*16
vmovdqu oword [rsp + 0*16], xmm6
vmovdqu oword [rsp + 1*16], xmm7
vpxor   xmm7, xmm7, xmm7
vmovdqu xmm1, oword [r9]
mov r10, r8
and r10, 128-1
jz  Lmod_loop
and r8, -128
sub r10, 16
vmovdqu xmm0, oword [rdx]
vpshufb xmm0, xmm0, [Lbswap_mask]
vpxor   xmm0, xmm0, xmm1
vpclmulqdq  xmm2, xmm0, [rcx + r10], 0h
vpclmulqdq  xmm3, xmm0, [rcx + r10], 011h
vpshufd     xmm5, xmm0, 78
vpxor       xmm5, xmm5, xmm0
vpclmulqdq  xmm4, xmm5, [rcx + 8*16 + r10], 0h
lea     rdx, [rdx+16]
test    r10, r10
jnz     Lpre_loop
jmp     Lred1
Lpre_loop:
sub r10, 16
vmovdqu xmm0, oword [rdx]
vpshufb xmm0, xmm0, [Lbswap_mask]
vpclmulqdq  xmm5, xmm0, [rcx + r10], 0h
vpxor       xmm2, xmm2, xmm5
vpclmulqdq  xmm5, xmm0, [rcx + r10], 011h
vpxor       xmm3, xmm3, xmm5
vpshufd     xmm5, xmm0, 78
vpxor       xmm5, xmm5, xmm0
vpclmulqdq  xmm5, xmm5, [rcx + 8*16 + r10], 0h
vpxor       xmm4, xmm4, xmm5
test    r10, r10
lea     rdx, [rdx+16]
jnz     Lpre_loop
Lred1:
vpxor       xmm4, xmm4, xmm2
vpxor       xmm4, xmm4, xmm3
vpsrldq     xmm5, xmm4, 8
vpslldq     xmm4, xmm4, 8
vpxor       xmm7, xmm3, xmm5
vpxor       xmm1, xmm2, xmm4
Lmod_loop:
sub r8, 16*8
jb  Ldone
vmovdqu xmm0, oword [rdx + 16*7]
vpshufb xmm0, xmm0, [Lbswap_mask]
vpclmulqdq  xmm2, xmm0, [rcx + 0*16], 0h
vpclmulqdq  xmm3, xmm0, [rcx + 0*16], 011h
vpshufd     xmm5, xmm0, 78
vpxor       xmm5, xmm5, xmm0
vpclmulqdq  xmm4, xmm5, [rcx + 8*16 + 0*16], 0h
vmovdqu xmm0, oword [rdx + 16*6]
vpshufb xmm0, xmm0, [Lbswap_mask]
vpclmulqdq  xmm5, xmm0, [rcx + 1*16], 0h
vpxor       xmm2, xmm2, xmm5
vpclmulqdq  xmm5, xmm0, [rcx + 1*16], 011h
vpxor       xmm3, xmm3, xmm5
vpshufd     xmm5, xmm0, 78
vpxor       xmm5, xmm5, xmm0
vpclmulqdq  xmm5, xmm5, [rcx + 8*16 + 1*16], 0h
vpxor       xmm4, xmm4, xmm5
vmovdqu xmm0, oword [rdx + 16*5]
vpshufb xmm0, xmm0, [Lbswap_mask]
vpclmulqdq  xmm6, xmm1, [Lpoly], 010h
vpalignr    xmm1, xmm1, xmm1, 8
vpclmulqdq  xmm5, xmm0, [rcx + 2*16], 0h
vpxor       xmm2, xmm2, xmm5
vpclmulqdq  xmm5, xmm0, [rcx + 2*16], 011h
vpxor       xmm3, xmm3, xmm5
vpshufd     xmm5, xmm0, 78
vpxor       xmm5, xmm5, xmm0
vpclmulqdq  xmm5, xmm5, [rcx + 8*16 + 2*16], 0h
vpxor       xmm4, xmm4, xmm5
vpxor       xmm1, xmm1, xmm6
vmovdqu xmm0, oword [rdx + 16*4]
vpshufb xmm0, xmm0, [Lbswap_mask]
vpclmulqdq  xmm5, xmm0, [rcx + 3*16], 0h
vpxor       xmm2, xmm2, xmm5
vpclmulqdq  xmm5, xmm0, [rcx + 3*16], 011h
vpxor       xmm3, xmm3, xmm5
vpshufd     xmm5, xmm0, 78
vpxor       xmm5, xmm5, xmm0
vpclmulqdq  xmm5, xmm5, [rcx + 8*16 + 3*16], 0h
vpxor       xmm4, xmm4, xmm5
vmovdqu xmm0, oword [rdx + 16*3]
vpshufb xmm0, xmm0, [Lbswap_mask]
vpclmulqdq  xmm6, xmm1, [Lpoly], 010h
vpalignr    xmm1, xmm1, xmm1, 8
vpclmulqdq  xmm5, xmm0, [rcx + 4*16], 0h
vpxor       xmm2, xmm2, xmm5
vpclmulqdq  xmm5, xmm0, [rcx + 4*16], 011h
vpxor       xmm3, xmm3, xmm5
vpshufd     xmm5, xmm0, 78
vpxor       xmm5, xmm5, xmm0
vpclmulqdq  xmm5, xmm5, [rcx + 8*16 + 4*16], 0h
vpxor       xmm4, xmm4, xmm5
vpxor       xmm1, xmm1, xmm6
vmovdqu xmm0, oword [rdx + 16*2]
vpshufb xmm0, xmm0, [Lbswap_mask]
vpclmulqdq  xmm5, xmm0, [rcx + 5*16], 0h
vpxor       xmm2, xmm2, xmm5
vpclmulqdq  xmm5, xmm0, [rcx + 5*16], 011h
vpxor       xmm3, xmm3, xmm5
vpshufd     xmm5, xmm0, 78
vpxor       xmm5, xmm5, xmm0
vpclmulqdq  xmm5, xmm5, [rcx + 8*16 + 5*16], 0h
vpxor       xmm4, xmm4, xmm5
vpxor   xmm1, xmm1, xmm7
vmovdqu xmm0, oword [rdx + 16*1]
vpshufb xmm0, xmm0, [Lbswap_mask]
vpclmulqdq  xmm5, xmm0, [rcx + 6*16], 0h
vpxor       xmm2, xmm2, xmm5
vpclmulqdq  xmm5, xmm0, [rcx + 6*16], 011h
vpxor       xmm3, xmm3, xmm5
vpshufd     xmm5, xmm0, 78
vpxor       xmm5, xmm5, xmm0
vpclmulqdq  xmm5, xmm5, [rcx + 8*16 + 6*16], 0h
vpxor       xmm4, xmm4, xmm5
vmovdqu xmm0, oword [rdx + 16*0]
vpshufb xmm0, xmm0, [Lbswap_mask]
vpxor   xmm0, xmm0, xmm1
vpclmulqdq  xmm5, xmm0, [rcx + 7*16], 0h
vpxor       xmm2, xmm2, xmm5
vpclmulqdq  xmm5, xmm0, [rcx + 7*16], 011h
vpxor       xmm3, xmm3, xmm5
vpshufd     xmm5, xmm0, 78
vpxor       xmm5, xmm5, xmm0
vpclmulqdq  xmm5, xmm5, [rcx + 8*16 + 7*16], 0h
vpxor       xmm4, xmm4, xmm5
vpxor   xmm4, xmm4, xmm2
vpxor   xmm4, xmm4, xmm3
vpsrldq xmm5, xmm4, 8
vpslldq xmm4, xmm4, 8
vpxor   xmm7, xmm3, xmm5
vpxor   xmm1, xmm2, xmm4
lea rdx, [rdx + 16*8]
jmp Lmod_loop
Ldone:
vpclmulqdq  xmm6, xmm1, [Lpoly], 010h
vpalignr    xmm1, xmm1, xmm1, 8
vpxor       xmm1, xmm1, xmm6
vpclmulqdq  xmm6, xmm1, [Lpoly], 010h
vpalignr    xmm1, xmm1, xmm1, 8
vpxor       xmm1, xmm1, xmm6
vpxor       xmm1, xmm1, xmm7
vmovdqu     oword [r9], xmm1
vzeroupper
vmovdqu xmm6, oword [rsp + 0*16]
vmovdqu xmm7, oword [rsp + 1*16]
add rsp, 16*2
ret
ALIGN 16
intel_aes_gcmENC:
test  r9, r9
jnz   LbeginENC
ret
LbeginENC:
vzeroupper
push    r11
push    r12
push    r13
push    rbp
sub rsp, 10*16
vmovdqu oword [rsp + 0*16], xmm6
vmovdqu oword [rsp + 1*16], xmm7
vmovdqu oword [rsp + 2*16], xmm8
vmovdqu oword [rsp + 3*16], xmm9
vmovdqu oword [rsp + 4*16], xmm10
vmovdqu oword [rsp + 5*16], xmm11
vmovdqu oword [rsp + 6*16], xmm12
vmovdqu oword [rsp + 7*16], xmm13
vmovdqu oword [rsp + 8*16], xmm14
vmovdqu oword [rsp + 9*16], xmm15
mov rbp, rsp
sub rsp, 16*16
and rsp, -16
vmovdqu xmm0, oword [16*16 + 1*16 + r8]
vmovdqu xmm7, oword [16*16 + 2*16 + r8]
vmovdqu xmm15, oword [Lbswap_mask]
mov     r10, [16*16 + 3*16 + r8]
mov     eax, [244 + r10]
lea     r10, [r10]
vpshufb xmm7, xmm7, xmm15
mov r11d, [16*16 + 2*16 + 3*4 + r8]
mov r12d, [3*4 + r10]
bswap   r11d
bswap   r12d
vmovdqu xmm1, oword [0*16 + r10]
vpxor   xmm1, xmm1, oword [16*16 + 2*16 + r8]
vmovdqu oword [8*16 + 0*16 + rsp], xmm1
cmp r9, 128
jb  LEncDataSingles
vmovdqu oword [8*16 + 1*16 + rsp], xmm1
vmovdqu oword [8*16 + 2*16 + rsp], xmm1
vmovdqu oword [8*16 + 3*16 + rsp], xmm1
vmovdqu oword [8*16 + 4*16 + rsp], xmm1
vmovdqu oword [8*16 + 5*16 + rsp], xmm1
vmovdqu oword [8*16 + 6*16 + rsp], xmm1
vmovdqu oword [8*16 + 7*16 + rsp], xmm1
sub r9, 128
vpaddd  xmm8, xmm7, oword [Lone]
vpaddd  xmm9, xmm7, oword [Ltwo]
vpaddd  xmm10, xmm9, oword [Lone]
vpaddd  xmm11, xmm9, oword [Ltwo]
vpaddd  xmm12, xmm11, oword [Lone]
vpaddd  xmm13, xmm11, oword [Ltwo]
vpaddd  xmm14, xmm13, oword [Lone]
vpshufb xmm7, xmm7, xmm15
vpshufb xmm8, xmm8, xmm15
vpshufb xmm9, xmm9, xmm15
vpshufb xmm10, xmm10, xmm15
vpshufb xmm11, xmm11, xmm15
vpshufb xmm12, xmm12, xmm15
vpshufb xmm13, xmm13, xmm15
vpshufb xmm14, xmm14, xmm15
vmovdqu xmm4, oword [0*16 + r10]
vpxor   xmm7, xmm7, xmm4
vpxor   xmm8, xmm8, xmm4
vpxor   xmm9, xmm9, xmm4
vpxor   xmm10, xmm10, xmm4
vpxor   xmm11, xmm11, xmm4
vpxor   xmm12, xmm12, xmm4
vpxor   xmm13, xmm13, xmm4
vpxor   xmm14, xmm14, xmm4
vmovdqu xmm4, oword [1*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
add r11d, 8
mov r13d, r11d
xor r13d, r12d
bswap   r13d
mov [8*16 + 0*16 + 3*4 + rsp], r13d
vmovdqu xmm4, oword [2*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
add r11d, 1
mov r13d, r11d
xor r13d, r12d
bswap   r13d
mov [3*4 + 1*16 + rsp], r13d
vmovdqu xmm4, oword [3*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
add r11d, 1
mov r13d, r11d
xor r13d, r12d
bswap   r13d
mov [3*4 + 2*16 + rsp], r13d
vmovdqu xmm4, oword [4*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
add r11d, 1
mov r13d, r11d
xor r13d, r12d
bswap   r13d
mov [3*4 + 3*16 + rsp], r13d
vmovdqu xmm4, oword [5*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
add r11d, 1
mov r13d, r11d
xor r13d, r12d
bswap   r13d
mov [3*4 + 4*16 + rsp], r13d
vmovdqu xmm4, oword [6*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
add r11d, 1
mov r13d, r11d
xor r13d, r12d
bswap   r13d
mov [3*4 + 5*16 + rsp], r13d
vmovdqu xmm4, oword [7*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
add r11d, 1
mov r13d, r11d
xor r13d, r12d
bswap   r13d
mov [3*4 + 6*16 + rsp], r13d
vmovdqu xmm4, oword [8*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
add r11d, 1
mov r13d, r11d
xor r13d, r12d
bswap   r13d
mov [3*4 + 7*16 + rsp], r13d
vmovdqu xmm4, oword [9*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
vmovdqu xmm6, oword [10*16 + r10]
cmp     eax, 10
je      .Lmasm_anon_0
vmovdqu xmm4, oword [10*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
vmovdqu xmm4, oword [11*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
vmovdqu xmm6, oword [12*16 + r10]
cmp     eax, 12
je      .Lmasm_anon_0
vmovdqu xmm4, oword [12*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
vmovdqu xmm4, oword [13*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
vmovdqu xmm6, oword [14*16 + r10]
.Lmasm_anon_0:
vpxor   xmm4, xmm6, oword [0*16 + rcx]
vaesenclast xmm7, xmm7, xmm4
vpxor   xmm4, xmm6, oword [1*16 + rcx]
vaesenclast xmm8, xmm8, xmm4
vpxor   xmm4, xmm6, oword [2*16 + rcx]
vaesenclast xmm9, xmm9, xmm4
vpxor   xmm4, xmm6, oword [3*16 + rcx]
vaesenclast xmm10, xmm10, xmm4
vpxor   xmm4, xmm6, oword [4*16 + rcx]
vaesenclast xmm11, xmm11, xmm4
vpxor   xmm4, xmm6, oword [5*16 + rcx]
vaesenclast xmm12, xmm12, xmm4
vpxor   xmm4, xmm6, oword [6*16 + rcx]
vaesenclast xmm13, xmm13, xmm4
vpxor   xmm4, xmm6, oword [7*16 + rcx]
vaesenclast xmm14, xmm14, xmm4
vmovdqu oword [0*16 + rdx], xmm7
vpshufb xmm7, xmm7, xmm15
vmovdqu oword [1*16 + rdx], xmm8
vpshufb xmm8, xmm8, xmm15
vmovdqu oword [2*16 + rdx], xmm9
vpshufb xmm9, xmm9, xmm15
vmovdqu oword [3*16 + rdx], xmm10
vpshufb xmm10, xmm10, xmm15
vmovdqu oword [4*16 + rdx], xmm11
vpshufb xmm11, xmm11, xmm15
vmovdqu oword [5*16 + rdx], xmm12
vpshufb xmm12, xmm12, xmm15
vmovdqu oword [6*16 + rdx], xmm13
vpshufb xmm13, xmm13, xmm15
vmovdqu oword [7*16 + rdx], xmm14
vpshufb xmm6, xmm14, xmm15
vmovdqa oword [1*16 + rsp], xmm13
vmovdqa oword [2*16 + rsp], xmm12
vmovdqa oword [3*16 + rsp], xmm11
vmovdqa oword [4*16 + rsp], xmm10
vmovdqa oword [5*16 + rsp], xmm9
vmovdqa oword [6*16 + rsp], xmm8
vmovdqa oword [7*16 + rsp], xmm7
lea rdx, [8*16 + rdx]
lea rcx, [8*16 + rcx]
jmp LEncDataOctets
LEncDataOctets:
cmp r9, 128
jb  LEndEncOctets
sub r9, 128
vmovdqa xmm7, oword [8*16 + 0*16 + rsp]
vmovdqa xmm8, oword [8*16 + 1*16 + rsp]
vmovdqa xmm9, oword [8*16 + 2*16 + rsp]
vmovdqa xmm10, oword [8*16 + 3*16 + rsp]
vmovdqa xmm11, oword [8*16 + 4*16 + rsp]
vmovdqa xmm12, oword [8*16 + 5*16 + rsp]
vmovdqa xmm13, oword [8*16 + 6*16 + rsp]
vmovdqa xmm14, oword [8*16 + 7*16 + rsp]
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vpclmulqdq  xmm1, xmm5, oword [0*16 + 8*16 + r8], 000h
vmovdqu     xmm5, oword [0*16 + r8]
vpclmulqdq  xmm2, xmm6, xmm5, 011h
vpclmulqdq  xmm3, xmm6, xmm5, 000h
vmovdqu xmm6, oword [1*16 + rsp]
vmovdqu xmm4, oword [1*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
vpclmulqdq  xmm4, xmm5, oword [1*16 + 8*16 + r8], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [1*16 + r8]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
add r11d, 1
mov r13d, r11d
xor r13d, r12d
bswap   r13d
mov [3*4 + 0*16 + rsp], r13d
vmovdqu xmm6, oword [2*16 + rsp]
vmovdqu xmm4, oword [2*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
vpclmulqdq  xmm4, xmm5, oword [2*16 + 8*16 + r8], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [2*16 + r8]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
add r11d, 1
mov r13d, r11d
xor r13d, r12d
bswap   r13d
mov [3*4 + 1*16 + rsp], r13d
vmovdqu xmm6, oword [3*16 + rsp]
vmovdqu xmm4, oword [3*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
vpclmulqdq  xmm4, xmm5, oword [3*16 + 8*16 + r8], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [3*16 + r8]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
add r11d, 1
mov r13d, r11d
xor r13d, r12d
bswap   r13d
mov [3*4 + 2*16 + rsp], r13d
vmovdqu xmm6, oword [4*16 + rsp]
vmovdqu xmm4, oword [4*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
vpclmulqdq  xmm4, xmm5, oword [4*16 + 8*16 + r8], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [4*16 + r8]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
add r11d, 1
mov r13d, r11d
xor r13d, r12d
bswap   r13d
mov [3*4 + 3*16 + rsp], r13d
vmovdqu xmm6, oword [5*16 + rsp]
vmovdqu xmm4, oword [5*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
vpclmulqdq  xmm4, xmm5, oword [5*16 + 8*16 + r8], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [5*16 + r8]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
add r11d, 1
mov r13d, r11d
xor r13d, r12d
bswap   r13d
mov [3*4 + 4*16 + rsp], r13d
vmovdqu xmm6, oword [6*16 + rsp]
vmovdqu xmm4, oword [6*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
vpclmulqdq  xmm4, xmm5, oword [6*16 + 8*16 + r8], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [6*16 + r8]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
add r11d, 1
mov r13d, r11d
xor r13d, r12d
bswap   r13d
mov [3*4 + 5*16 + rsp], r13d
vpxor   xmm6, xmm0, oword [7*16 + rsp]
vmovdqu xmm4, oword [7*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
vpclmulqdq  xmm4, xmm5, oword [7*16 + 8*16 + r8], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [7*16 + r8]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
add r11d, 1
mov r13d, r11d
xor r13d, r12d
bswap   r13d
mov [3*4 + 6*16 + rsp], r13d
vmovdqu xmm4, oword [8*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
add r11d, 1
mov r13d, r11d
xor r13d, r12d
bswap   r13d
mov [3*4 + 7*16 + rsp], r13d
vpxor   xmm1, xmm1, xmm2
vpxor   xmm1, xmm1, xmm3
vpsrldq xmm4, xmm1, 8
vpxor   xmm5, xmm2, xmm4
vpslldq xmm4, xmm1, 8
vpxor   xmm0, xmm3, xmm4
vpclmulqdq  xmm2, xmm0, oword [Lpoly], 010h
vpalignr    xmm0,xmm0,xmm0,8
vpxor       xmm0, xmm0, xmm2
vmovdqu xmm4, oword [9*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
vpclmulqdq  xmm2, xmm0, oword [Lpoly], 010h
vpalignr    xmm0,xmm0,xmm0,8
vpxor       xmm0, xmm0, xmm2
vmovdqu     xmm6, oword [10*16 + r10]
cmp         eax, 10
je          .Lmasm_anon_1
vmovdqu xmm4, oword [10*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
vmovdqu xmm4, oword [11*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
vmovdqu     xmm6, oword [12*16 + r10]
cmp         eax, 12
je          .Lmasm_anon_1
vmovdqu xmm4, oword [12*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
vmovdqu xmm4, oword [13*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
vmovdqu     xmm6, oword [14*16 + r10]
.Lmasm_anon_1:
vpxor   xmm4, xmm6, oword [0*16 + rcx]
vaesenclast xmm7, xmm7, xmm4
vpxor   xmm4, xmm6, oword [1*16 + rcx]
vaesenclast xmm8, xmm8, xmm4
vpxor   xmm4, xmm6, oword [2*16 + rcx]
vaesenclast xmm9, xmm9, xmm4
vpxor   xmm4, xmm6, oword [3*16 + rcx]
vaesenclast xmm10, xmm10, xmm4
vpxor   xmm4, xmm6, oword [4*16 + rcx]
vaesenclast xmm11, xmm11, xmm4
vpxor   xmm4, xmm6, oword [5*16 + rcx]
vaesenclast xmm12, xmm12, xmm4
vpxor   xmm4, xmm6, oword [6*16 + rcx]
vaesenclast xmm13, xmm13, xmm4
vpxor   xmm4, xmm6, oword [7*16 + rcx]
vaesenclast xmm14, xmm14, xmm4
vmovdqu oword [0*16 + rdx], xmm7
vpshufb xmm7, xmm7, xmm15
vmovdqu oword [1*16 + rdx], xmm8
vpshufb xmm8, xmm8, xmm15
vmovdqu oword [2*16 + rdx], xmm9
vpshufb xmm9, xmm9, xmm15
vmovdqu oword [3*16 + rdx], xmm10
vpshufb xmm10, xmm10, xmm15
vmovdqu oword [4*16 + rdx], xmm11
vpshufb xmm11, xmm11, xmm15
vmovdqu oword [5*16 + rdx], xmm12
vpshufb xmm12, xmm12, xmm15
vmovdqu oword [6*16 + rdx], xmm13
vpshufb xmm13, xmm13, xmm15
vmovdqu oword [7*16 + rdx], xmm14
vpshufb xmm6, xmm14, xmm15
vmovdqa oword [1*16 + rsp], xmm13
vmovdqa oword [2*16 + rsp], xmm12
vmovdqa oword [3*16 + rsp], xmm11
vmovdqa oword [4*16 + rsp], xmm10
vmovdqa oword [5*16 + rsp], xmm9
vmovdqa oword [6*16 + rsp], xmm8
vmovdqa oword [7*16 + rsp], xmm7
vpxor   xmm0, xmm0, xmm5
lea rdx, [8*16 + rdx]
lea rcx, [8*16 + rcx]
jmp LEncDataOctets
LEndEncOctets:
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vpclmulqdq  xmm1, xmm5, oword [0*16 + 8*16 + r8], 000h
vmovdqu     xmm5, oword [0*16 + r8]
vpclmulqdq  xmm2, xmm6, xmm5, 011h
vpclmulqdq  xmm3, xmm6, xmm5, 000h
vmovdqu xmm6, oword [1*16 + rsp]
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vpclmulqdq  xmm4, xmm5, oword [1*16 + 8*16 + r8], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [1*16 + r8]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
vmovdqu xmm6, oword [2*16 + rsp]
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vpclmulqdq  xmm4, xmm5, oword [2*16 + 8*16 + r8], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [2*16 + r8]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
vmovdqu xmm6, oword [3*16 + rsp]
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vpclmulqdq  xmm4, xmm5, oword [3*16 + 8*16 + r8], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [3*16 + r8]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
vmovdqu xmm6, oword [4*16 + rsp]
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vpclmulqdq  xmm4, xmm5, oword [4*16 + 8*16 + r8], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [4*16 + r8]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
vmovdqu xmm6, oword [5*16 + rsp]
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vpclmulqdq  xmm4, xmm5, oword [5*16 + 8*16 + r8], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [5*16 + r8]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
vmovdqu xmm6, oword [6*16 + rsp]
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vpclmulqdq  xmm4, xmm5, oword [6*16 + 8*16 + r8], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [6*16 + r8]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
vpxor   xmm6, xmm0, oword [7*16 + rsp]
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vpclmulqdq  xmm4, xmm5, oword [7*16 + 8*16 + r8], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [7*16 + r8]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
vpxor   xmm1, xmm1, xmm2
vpxor   xmm1, xmm1, xmm3
vpsrldq xmm4, xmm1, 8
vpxor   xmm5, xmm2, xmm4
vpslldq xmm4, xmm1, 8
vpxor   xmm0, xmm3, xmm4
vpclmulqdq  xmm2, xmm0, oword [Lpoly], 010h
vpalignr    xmm0,xmm0,xmm0,8
vpxor       xmm0, xmm0, xmm2
vpclmulqdq  xmm2, xmm0, oword [Lpoly], 010h
vpalignr    xmm0,xmm0,xmm0,8
vpxor       xmm0, xmm0, xmm2
vpxor       xmm0, xmm0, xmm5
sub r11d, 7
LEncDataSingles:
cmp r9, 16
jb  LEncDataTail
sub r9, 16
vmovdqa xmm2, oword [8*16 + 0*16 + rsp]
add r11d, 1
mov r13d, r11d
xor r13d, r12d
bswap   r13d
mov [3*4 + 0*16 + rsp], r13d
vaesenc xmm2, xmm2, oword [1*16 + r10]
vaesenc xmm2, xmm2, oword [2*16 + r10]
vaesenc xmm2, xmm2, oword [3*16 + r10]
vaesenc xmm2, xmm2, oword [4*16 + r10]
vaesenc xmm2, xmm2, oword [5*16 + r10]
vaesenc xmm2, xmm2, oword [6*16 + r10]
vaesenc xmm2, xmm2, oword [7*16 + r10]
vaesenc xmm2, xmm2, oword [8*16 + r10]
vaesenc xmm2, xmm2, oword [9*16 + r10]
vmovdqu xmm3, oword [10*16 + r10]
cmp eax, 10
je  .Lmasm_anon_2
vaesenc xmm2, xmm2, oword [10*16 + r10]
vaesenc xmm2, xmm2, oword [11*16 + r10]
vmovdqu xmm3, oword [12*16 + r10]
cmp eax, 12
je  .Lmasm_anon_2
vaesenc xmm2, xmm2, oword [12*16 + r10]
vaesenc xmm2, xmm2, oword [13*16 + r10]
vmovdqu xmm3, oword [14*16 + r10]
.Lmasm_anon_2:
vaesenclast xmm2, xmm2, xmm3
vpxor   xmm2, xmm2, oword [rcx]
vmovdqu oword [rdx], xmm2
lea rcx, [16+rcx]
lea rdx, [16+rdx]
vpshufb xmm2, xmm2, xmm15
vpxor   xmm0, xmm0, xmm2
vmovdqu xmm1, oword [r8]
vpclmulqdq  xmm2, xmm1, xmm0, 0h
vpclmulqdq  xmm5, xmm1, xmm0, 011h
vpshufd     xmm3, xmm1, 78
vpshufd     xmm4, xmm0, 78
vpxor       xmm3, xmm3, xmm1
vpxor       xmm4, xmm4, xmm0
vpclmulqdq  xmm3, xmm3, xmm4, 0h
vpxor       xmm3, xmm3, xmm2
vpxor       xmm3, xmm3, xmm5
vpslldq     xmm4, xmm3, 8
vpsrldq     xmm3, xmm3, 8
vpxor       xmm2, xmm2, xmm4
vpxor       xmm5, xmm5, xmm3
vpclmulqdq  xmm3, xmm2, [Lpoly], 010h
vpshufd     xmm4, xmm2, 78
vpxor       xmm2, xmm3, xmm4
vpclmulqdq  xmm3, xmm2, [Lpoly], 010h
vpshufd     xmm4, xmm2, 78
vpxor       xmm2, xmm3, xmm4
vpxor       xmm0, xmm2, xmm5
jmp LEncDataSingles
LEncDataTail:
test    r9, r9
jz  LEncDataEnd
vmovdqa xmm2, oword [8*16 + 0*16 + rsp]
vaesenc xmm2, xmm2, oword [1*16 + r10]
vaesenc xmm2, xmm2, oword [2*16 + r10]
vaesenc xmm2, xmm2, oword [3*16 + r10]
vaesenc xmm2, xmm2, oword [4*16 + r10]
vaesenc xmm2, xmm2, oword [5*16 + r10]
vaesenc xmm2, xmm2, oword [6*16 + r10]
vaesenc xmm2, xmm2, oword [7*16 + r10]
vaesenc xmm2, xmm2, oword [8*16 + r10]
vaesenc xmm2, xmm2, oword [9*16 + r10]
vmovdqu xmm3, oword [10*16 + r10]
cmp eax, 10
je  .Lmasm_anon_3
vaesenc xmm2, xmm2, oword [10*16 + r10]
vaesenc xmm2, xmm2, oword [11*16 + r10]
vmovdqu xmm3, oword [12*16 + r10]
cmp eax, 12
je  .Lmasm_anon_3
vaesenc xmm2, xmm2, oword [12*16 + r10]
vaesenc xmm2, xmm2, oword [13*16 + r10]
vmovdqu xmm3, oword [14*16 + r10]
.Lmasm_anon_3:
vaesenclast xmm2, xmm2, xmm3
vpxor   xmm3, xmm3, xmm3
vmovdqa oword [rsp], xmm3
xor r10, r10
.Lmasm_anon_4:
cmp r9, r10
je  .Lmasm_anon_5
mov al, [rcx + r10]
mov [rsp + r10], al
inc r10
jmp .Lmasm_anon_4
.Lmasm_anon_5:
vpxor   xmm2, xmm2, oword [rsp]
vmovdqa oword [rsp], xmm2
xor r10, r10
.Lmasm_anon_6:
cmp r9, r10
je  .Lmasm_anon_7
mov al, [rsp + r10]
mov [rdx + r10], al
inc r10
jmp .Lmasm_anon_6
.Lmasm_anon_7:
cmp r10, 16
je  .Lmasm_anon_8
mov byte [rsp + r10], 0
inc r10
jmp .Lmasm_anon_7
.Lmasm_anon_8:
BAIL:
vmovdqa xmm2, oword [rsp]
vpshufb xmm2, xmm2, xmm15
vpxor   xmm0, xmm0, xmm2
vmovdqu xmm1, oword [r8]
vpclmulqdq  xmm2, xmm1, xmm0, 0h
vpclmulqdq  xmm5, xmm1, xmm0, 011h
vpshufd     xmm3, xmm1, 78
vpshufd     xmm4, xmm0, 78
vpxor       xmm3, xmm3, xmm1
vpxor       xmm4, xmm4, xmm0
vpclmulqdq  xmm3, xmm3, xmm4, 0h
vpxor       xmm3, xmm3, xmm2
vpxor       xmm3, xmm3, xmm5
vpslldq     xmm4, xmm3, 8
vpsrldq     xmm3, xmm3, 8
vpxor       xmm2, xmm2, xmm4
vpxor       xmm5, xmm5, xmm3
vpclmulqdq  xmm3, xmm2, [Lpoly], 010h
vpshufd     xmm4, xmm2, 78
vpxor       xmm2, xmm3, xmm4
vpclmulqdq  xmm3, xmm2, [Lpoly], 010h
vpshufd     xmm4, xmm2, 78
vpxor       xmm2, xmm3, xmm4
vpxor       xmm0, xmm2, xmm5
LEncDataEnd:
vmovdqu oword [16*16 + 1*16 + r8], xmm0
bswap   r11d
mov     [16*16 + 2*16 + 3*4 + r8], r11d
mov rsp, rbp
vmovdqu xmm6, oword [rsp + 0*16]
vmovdqu xmm7, oword [rsp + 1*16]
vmovdqu xmm8, oword [rsp + 2*16]
vmovdqu xmm9, oword [rsp + 3*16]
vmovdqu xmm10, oword [rsp + 4*16]
vmovdqu xmm11, oword [rsp + 5*16]
vmovdqu xmm12, oword [rsp + 6*16]
vmovdqu xmm13, oword [rsp + 7*16]
vmovdqu xmm14, oword [rsp + 8*16]
vmovdqu xmm15, oword [rsp + 9*16]
add rsp, 10*16
pop rbp
pop r13
pop r12
pop r11
vzeroupper
ret
ALIGN 16
intel_aes_gcmDEC:
test  r9, r9
jnz   LbeginDEC
ret
LbeginDEC:
vzeroupper
push    r11
push    r12
push    r13
push    rbp
sub rsp, 10*16
vmovdqu oword [rsp + 0*16], xmm6
vmovdqu oword [rsp + 1*16], xmm7
vmovdqu oword [rsp + 2*16], xmm8
vmovdqu oword [rsp + 3*16], xmm9
vmovdqu oword [rsp + 4*16], xmm10
vmovdqu oword [rsp + 5*16], xmm11
vmovdqu oword [rsp + 6*16], xmm12
vmovdqu oword [rsp + 7*16], xmm13
vmovdqu oword [rsp + 8*16], xmm14
vmovdqu oword [rsp + 9*16], xmm15
mov rbp, rsp
sub rsp, 8*16
and rsp, -16
vmovdqu xmm0, oword [16*16 + 1*16 + r8]
vmovdqu xmm7, oword [16*16 + 2*16 + r8]
vmovdqu xmm15, oword [Lbswap_mask]
mov     r10, [16*16 + 3*16 + r8]
mov     eax, [244 + r10]
vpshufb xmm7, xmm7, xmm15
mov r11d, [16*16 + 2*16 + 3*4 + r8]
mov r12d, [3*4 + r10]
bswap   r11d
bswap   r12d
vmovdqu xmm1, oword [0*16 + r10]
vpxor   xmm1, xmm1, oword [16*16 + 2*16 + r8]
vmovdqu oword [0*16 + rsp], xmm1
cmp r9, 128
jb  LDecDataSingles
vmovdqu oword [1*16 + rsp], xmm1
vmovdqu oword [2*16 + rsp], xmm1
vmovdqu oword [3*16 + rsp], xmm1
vmovdqu oword [4*16 + rsp], xmm1
vmovdqu oword [5*16 + rsp], xmm1
vmovdqu oword [6*16 + rsp], xmm1
vmovdqu oword [7*16 + rsp], xmm1
add r11d, 1
mov r13d, r11d
xor r13d, r12d
bswap   r13d
mov [3*4 + 1*16 + rsp], r13d
add r11d, 1
mov r13d, r11d
xor r13d, r12d
bswap   r13d
mov [3*4 + 2*16 + rsp], r13d
add r11d, 1
mov r13d, r11d
xor r13d, r12d
bswap   r13d
mov [3*4 + 3*16 + rsp], r13d
add r11d, 1
mov r13d, r11d
xor r13d, r12d
bswap   r13d
mov [3*4 + 4*16 + rsp], r13d
add r11d, 1
mov r13d, r11d
xor r13d, r12d
bswap   r13d
mov [3*4 + 5*16 + rsp], r13d
add r11d, 1
mov r13d, r11d
xor r13d, r12d
bswap   r13d
mov [3*4 + 6*16 + rsp], r13d
add r11d, 1
mov r13d, r11d
xor r13d, r12d
bswap   r13d
mov [3*4 + 7*16 + rsp], r13d
LDecDataOctets:
cmp r9, 128
jb  LEndDecOctets
sub r9, 128
vmovdqa xmm7, oword [0*16 + rsp]
vmovdqa xmm8, oword [1*16 + rsp]
vmovdqa xmm9, oword [2*16 + rsp]
vmovdqa xmm10, oword [3*16 + rsp]
vmovdqa xmm11, oword [4*16 + rsp]
vmovdqa xmm12, oword [5*16 + rsp]
vmovdqa xmm13, oword [6*16 + rsp]
vmovdqa xmm14, oword [7*16 + rsp]
vmovdqu xmm6, oword [7*16 + rcx]
vpshufb xmm6, xmm6, xmm15
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vpclmulqdq  xmm1, xmm5, oword [0*16 + 8*16 + r8], 000h
vmovdqu     xmm5, oword [0*16 + r8]
vpclmulqdq  xmm2, xmm6, xmm5, 011h
vpclmulqdq  xmm3, xmm6, xmm5, 000h
vmovdqu xmm6, oword [6*16 + rcx]
vpshufb xmm6, xmm6, xmm15
vmovdqu xmm4, oword [1*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
vpclmulqdq  xmm4, xmm5, oword [1*16 + 8*16 + r8], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [1*16 + r8]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
add r11d, 1
mov r13d, r11d
xor r13d, r12d
bswap   r13d
mov [3*4 + 0*16 + rsp], r13d
vmovdqu xmm6, oword [5*16 + rcx]
vpshufb xmm6, xmm6, xmm15
vmovdqu xmm4, oword [2*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
vpclmulqdq  xmm4, xmm5, oword [2*16 + 8*16 + r8], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [2*16 + r8]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
add r11d, 1
mov r13d, r11d
xor r13d, r12d
bswap   r13d
mov [3*4 + 1*16 + rsp], r13d
vmovdqu xmm6, oword [4*16 + rcx]
vpshufb xmm6, xmm6, xmm15
vmovdqu xmm4, oword [3*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
vpclmulqdq  xmm4, xmm5, oword [3*16 + 8*16 + r8], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [3*16 + r8]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
add r11d, 1
mov r13d, r11d
xor r13d, r12d
bswap   r13d
mov [3*4 + 2*16 + rsp], r13d
vmovdqu xmm6, oword [3*16 + rcx]
vpshufb xmm6, xmm6, xmm15
vmovdqu xmm4, oword [4*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
vpclmulqdq  xmm4, xmm5, oword [4*16 + 8*16 + r8], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [4*16 + r8]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
add r11d, 1
mov r13d, r11d
xor r13d, r12d
bswap   r13d
mov [3*4 + 3*16 + rsp], r13d
vmovdqu xmm6, oword [2*16 + rcx]
vpshufb xmm6, xmm6, xmm15
vmovdqu xmm4, oword [5*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
vpclmulqdq  xmm4, xmm5, oword [5*16 + 8*16 + r8], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [5*16 + r8]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
add r11d, 1
mov r13d, r11d
xor r13d, r12d
bswap   r13d
mov [3*4 + 4*16 + rsp], r13d
vmovdqu xmm6, oword [1*16 + rcx]
vpshufb xmm6, xmm6, xmm15
vmovdqu xmm4, oword [6*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
vpclmulqdq  xmm4, xmm5, oword [6*16 + 8*16 + r8], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [6*16 + r8]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
add r11d, 1
mov r13d, r11d
xor r13d, r12d
bswap   r13d
mov [3*4 + 5*16 + rsp], r13d
vmovdqu xmm6, oword [0*16 + rcx]
vpshufb xmm6, xmm6, xmm15
vpxor   xmm6, xmm6, xmm0
vmovdqu xmm4, oword [7*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
vpclmulqdq  xmm4, xmm5, oword [7*16 + 8*16 + r8], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [7*16 + r8]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
add r11d, 1
mov r13d, r11d
xor r13d, r12d
bswap   r13d
mov [3*4 + 6*16 + rsp], r13d
vmovdqu xmm4, oword [8*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
add r11d, 1
mov r13d, r11d
xor r13d, r12d
bswap   r13d
mov [3*4 + 7*16 + rsp], r13d
vpxor   xmm1, xmm1, xmm2
vpxor   xmm1, xmm1, xmm3
vpsrldq xmm4, xmm1, 8
vpxor   xmm5, xmm2, xmm4
vpslldq xmm4, xmm1, 8
vpxor   xmm0, xmm3, xmm4
vpclmulqdq  xmm2, xmm0, oword [Lpoly], 010h
vpalignr    xmm0,xmm0,xmm0,8
vpxor       xmm0, xmm0, xmm2
vmovdqu xmm4, oword [9*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
vpclmulqdq  xmm2, xmm0, oword [Lpoly], 010h
vpalignr    xmm0,xmm0,xmm0,8
vpxor       xmm0, xmm0, xmm2
vmovdqu     xmm6, oword [10*16 + r10]
cmp         eax, 10
je          .Lmasm_anon_9
vmovdqu xmm4, oword [10*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
vmovdqu xmm4, oword [11*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
vmovdqu     xmm6, oword [12*16 + r10]
cmp         eax, 12
je          .Lmasm_anon_9
vmovdqu xmm4, oword [12*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
vmovdqu xmm4, oword [13*16 + r10]
vaesenc xmm7, xmm7, xmm4
vaesenc xmm8, xmm8, xmm4
vaesenc xmm9, xmm9, xmm4
vaesenc xmm10, xmm10, xmm4
vaesenc xmm11, xmm11, xmm4
vaesenc xmm12, xmm12, xmm4
vaesenc xmm13, xmm13, xmm4
vaesenc xmm14, xmm14, xmm4
vmovdqu     xmm6, oword [14*16 + r10]
.Lmasm_anon_9:
vpxor   xmm4, xmm6, oword [0*16 + rcx]
vaesenclast xmm7, xmm7, xmm4
vpxor   xmm4, xmm6, oword [1*16 + rcx]
vaesenclast xmm8, xmm8, xmm4
vpxor   xmm4, xmm6, oword [2*16 + rcx]
vaesenclast xmm9, xmm9, xmm4
vpxor   xmm4, xmm6, oword [3*16 + rcx]
vaesenclast xmm10, xmm10, xmm4
vpxor   xmm4, xmm6, oword [4*16 + rcx]
vaesenclast xmm11, xmm11, xmm4
vpxor   xmm4, xmm6, oword [5*16 + rcx]
vaesenclast xmm12, xmm12, xmm4
vpxor   xmm4, xmm6, oword [6*16 + rcx]
vaesenclast xmm13, xmm13, xmm4
vpxor   xmm4, xmm6, oword [7*16 + rcx]
vaesenclast xmm14, xmm14, xmm4
vmovdqu oword [0*16 + rdx], xmm7
vmovdqu oword [1*16 + rdx], xmm8
vmovdqu oword [2*16 + rdx], xmm9
vmovdqu oword [3*16 + rdx], xmm10
vmovdqu oword [4*16 + rdx], xmm11
vmovdqu oword [5*16 + rdx], xmm12
vmovdqu oword [6*16 + rdx], xmm13
vmovdqu oword [7*16 + rdx], xmm14
vpxor   xmm0, xmm0, xmm5
lea rcx, [8*16 + rcx]
lea rdx, [8*16 + rdx]
jmp LDecDataOctets
LEndDecOctets:
sub r11d, 7
LDecDataSingles:
cmp r9, 16
jb  LDecDataTail
sub r9, 16
vmovdqa xmm2, oword [0*16 + rsp]
add r11d, 1
mov r13d, r11d
xor r13d, r12d
bswap   r13d
mov [3*4 + 0*16 + rsp], r13d
vaesenc xmm2, xmm2, oword [1*16 + r10]
vaesenc xmm2, xmm2, oword [2*16 + r10]
vaesenc xmm2, xmm2, oword [3*16 + r10]
vaesenc xmm2, xmm2, oword [4*16 + r10]
vaesenc xmm2, xmm2, oword [5*16 + r10]
vaesenc xmm2, xmm2, oword [6*16 + r10]
vaesenc xmm2, xmm2, oword [7*16 + r10]
vaesenc xmm2, xmm2, oword [8*16 + r10]
vaesenc xmm2, xmm2, oword [9*16 + r10]
vmovdqu xmm3, oword [10*16 + r10]
cmp eax, 10
je  .Lmasm_anon_10
vaesenc xmm2, xmm2, oword [10*16 + r10]
vaesenc xmm2, xmm2, oword [11*16 + r10]
vmovdqu xmm3, oword [12*16 + r10]
cmp eax, 12
je  .Lmasm_anon_10
vaesenc xmm2, xmm2, oword [12*16 + r10]
vaesenc xmm2, xmm2, oword [13*16 + r10]
vmovdqu xmm3, oword [14*16 + r10]
.Lmasm_anon_10:
vaesenclast xmm2, xmm2, xmm3
vmovdqu xmm3, oword [rcx]
vpxor   xmm2, xmm2, xmm3
vmovdqu oword [rdx], xmm2
lea rdx, [16+rdx]
lea rcx, [16+rcx]
vpshufb xmm3, xmm3, xmm15
vpxor   xmm0, xmm0, xmm3
vmovdqu xmm1, oword [r8]
vpclmulqdq  xmm2, xmm1, xmm0, 0h
vpclmulqdq  xmm5, xmm1, xmm0, 011h
vpshufd     xmm3, xmm1, 78
vpshufd     xmm4, xmm0, 78
vpxor       xmm3, xmm3, xmm1
vpxor       xmm4, xmm4, xmm0
vpclmulqdq  xmm3, xmm3, xmm4, 0h
vpxor       xmm3, xmm3, xmm2
vpxor       xmm3, xmm3, xmm5
vpslldq     xmm4, xmm3, 8
vpsrldq     xmm3, xmm3, 8
vpxor       xmm2, xmm2, xmm4
vpxor       xmm5, xmm5, xmm3
vpclmulqdq  xmm3, xmm2, [Lpoly], 010h
vpshufd     xmm4, xmm2, 78
vpxor       xmm2, xmm3, xmm4
vpclmulqdq  xmm3, xmm2, [Lpoly], 010h
vpshufd     xmm4, xmm2, 78
vpxor       xmm2, xmm3, xmm4
vpxor       xmm0, xmm2, xmm5
jmp LDecDataSingles
LDecDataTail:
test    r9, r9
jz      LDecDataEnd
vmovdqa xmm2, oword [0*16 + rsp]
inc r11d
vaesenc xmm2, xmm2, oword [1*16 + r10]
vaesenc xmm2, xmm2, oword [2*16 + r10]
vaesenc xmm2, xmm2, oword [3*16 + r10]
vaesenc xmm2, xmm2, oword [4*16 + r10]
vaesenc xmm2, xmm2, oword [5*16 + r10]
vaesenc xmm2, xmm2, oword [6*16 + r10]
vaesenc xmm2, xmm2, oword [7*16 + r10]
vaesenc xmm2, xmm2, oword [8*16 + r10]
vaesenc xmm2, xmm2, oword [9*16 + r10]
vmovdqu xmm3, oword [10*16 + r10]
cmp eax, 10
je  .Lmasm_anon_11
vaesenc xmm2, xmm2, oword [10*16 + r10]
vaesenc xmm2, xmm2, oword [11*16 + r10]
vmovdqu xmm3, oword [12*16 + r10]
cmp eax, 12
je  .Lmasm_anon_11
vaesenc xmm2, xmm2, oword [12*16 + r10]
vaesenc xmm2, xmm2, oword [13*16 + r10]
vmovdqu xmm3, oword [14*16 + r10]
.Lmasm_anon_11:
vaesenclast xmm2, xmm2, xmm3
xor r10, r10
.Lmasm_anon_12:
cmp r9, r10
je  .Lmasm_anon_13
mov al, [rcx + r10]
mov [rsp + r10], al
inc r10
jmp .Lmasm_anon_12
.Lmasm_anon_13:
cmp r10, 16
je  .Lmasm_anon_14
mov byte [rsp + r10], 0
inc r10
jmp .Lmasm_anon_13
.Lmasm_anon_14:
vmovdqa xmm3, oword [rsp]
vpshufb xmm3, xmm3, xmm15
vpxor   xmm0, xmm0, xmm3
vmovdqu xmm1, oword [r8]
vpclmulqdq  xmm6, xmm1, xmm0, 0h
vpclmulqdq  xmm5, xmm1, xmm0, 011h
vpshufd     xmm3, xmm1, 78
vpshufd     xmm4, xmm0, 78
vpxor       xmm3, xmm3, xmm1
vpxor       xmm4, xmm4, xmm0
vpclmulqdq  xmm3, xmm3, xmm4, 0h
vpxor       xmm3, xmm3, xmm6
vpxor       xmm3, xmm3, xmm5
vpslldq     xmm4, xmm3, 8
vpsrldq     xmm3, xmm3, 8
vpxor       xmm6, xmm6, xmm4
vpxor       xmm5, xmm5, xmm3
vpclmulqdq  xmm3, xmm6, [Lpoly], 010h
vpshufd     xmm4, xmm6, 78
vpxor       xmm6, xmm3, xmm4
vpclmulqdq  xmm3, xmm6, [Lpoly], 010h
vpshufd     xmm4, xmm6, 78
vpxor       xmm6, xmm3, xmm4
vpxor       xmm0, xmm6, xmm5
vpxor   xmm2, xmm2, oword [rsp]
vmovdqa oword [rsp], xmm2
xor r10, r10
.Lmasm_anon_15:
cmp r9, r10
je  .Lmasm_anon_16
mov al, [rsp + r10]
mov [rdx + r10], al
inc r10
jmp .Lmasm_anon_15
.Lmasm_anon_16:
LDecDataEnd:
vmovdqu oword [16*16 + 1*16 + r8], xmm0
bswap   r11d
mov     [16*16 + 2*16 + 3*4 + r8], r11d
mov rsp, rbp
vmovdqu xmm6, oword [rsp + 0*16]
vmovdqu xmm7, oword [rsp + 1*16]
vmovdqu xmm8, oword [rsp + 2*16]
vmovdqu xmm9, oword [rsp + 3*16]
vmovdqu xmm10, oword [rsp + 4*16]
vmovdqu xmm11, oword [rsp + 5*16]
vmovdqu xmm12, oword [rsp + 6*16]
vmovdqu xmm13, oword [rsp + 7*16]
vmovdqu xmm14, oword [rsp + 8*16]
vmovdqu xmm15, oword [rsp + 9*16]
add rsp, 10*16
pop rbp
pop r13
pop r12
pop r11
vzeroupper
ret
ret
