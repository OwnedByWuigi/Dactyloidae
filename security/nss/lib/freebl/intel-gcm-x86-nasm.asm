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
Lone            dq 1,0
Ltwo            dq 2,0
Lbswap_mask     db 15,14,13,12,11,10,9,8,7,6,5,4,3,2,1,0
Lshuff_mask     dq 0f0f0f0f0f0f0f0fh, 0f0f0f0f0f0f0f0fh
Lpoly           dq 01h, 0c200000000000000h
section .text
global _intel_aes_gcmTAG
global _intel_aes_gcmINIT
global _intel_aes_gcmAAD
global _intel_aes_gcmENC
global _intel_aes_gcmDEC

ALIGN 16
_intel_aes_gcmTAG:
intel_aes_gcmTAG:
push    ebx
mov     eax,   [esp + 2*4 + 0*4]
mov     ecx,     [esp + 2*4 + 1*4]
mov     edx,     [esp + 2*4 + 4*4]
mov     ebx,    [esp + 2*4 + 5*4]
vzeroupper
vmovdqu xmm0, oword [ecx]
vpxor   xmm1, xmm1, xmm1
vpinsrd xmm1, xmm1, dword [esp + 2*4 + 2*4], 0
vpinsrd xmm1, xmm1, dword [esp + 2*4 + 3*4], 2
vpsllq  xmm1, xmm1, 3
vpxor   xmm0, xmm0, xmm1
vmovdqu xmm1, oword [eax]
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
vpxor   xmm0, xmm0, [edx]
vmovdqu oword [ebx], xmm0
vzeroupper
pop ebx
ret
ALIGN 16
_intel_aes_gcmINIT:
intel_aes_gcmINIT:
mov     eax,   [esp + 4*1 + 0*4]
mov     ecx,     [esp + 4*1 + 1*4]
mov     edx,     [esp + 4*1 + 2*4]
vzeroupper
vmovdqu xmm0, oword [ecx]
lea ecx, [16 + ecx]
dec edx
Lenc_loop:
vaesenc xmm0, xmm0, [ecx]
lea ecx, [16 + ecx]
dec edx
jnz Lenc_loop
vaesenclast xmm0, xmm0, [ecx]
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
vmovdqu oword [eax + 0*16], xmm0
vpshufd xmm2, xmm0, 78
vpxor   xmm2, xmm2, xmm0
vmovdqu oword [eax + 8*16 + 0*16], xmm2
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
vmovdqu oword [eax + 1*16], xmm0
vpshufd xmm2, xmm0, 78
vpxor   xmm2, xmm2, xmm0
vmovdqu oword [eax + 8*16 + 1*16], xmm2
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
vmovdqu oword [eax + 2*16], xmm0
vpshufd xmm2, xmm0, 78
vpxor   xmm2, xmm2, xmm0
vmovdqu oword [eax + 8*16 + 2*16], xmm2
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
vmovdqu oword [eax + 3*16], xmm0
vpshufd xmm2, xmm0, 78
vpxor   xmm2, xmm2, xmm0
vmovdqu oword [eax + 8*16 + 3*16], xmm2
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
vmovdqu oword [eax + 4*16], xmm0
vpshufd xmm2, xmm0, 78
vpxor   xmm2, xmm2, xmm0
vmovdqu oword [eax + 8*16 + 4*16], xmm2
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
vmovdqu oword [eax + 5*16], xmm0
vpshufd xmm2, xmm0, 78
vpxor   xmm2, xmm2, xmm0
vmovdqu oword [eax + 8*16 + 5*16], xmm2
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
vmovdqu oword [eax + 6*16], xmm0
vpshufd xmm2, xmm0, 78
vpxor   xmm2, xmm2, xmm0
vmovdqu oword [eax + 8*16 + 6*16], xmm2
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
vmovdqu oword [eax + 7*16], xmm0
vpshufd xmm2, xmm0, 78
vpxor   xmm2, xmm2, xmm0
vmovdqu oword [eax + 8*16 + 7*16], xmm2
vzeroupper
ret
ALIGN 16
_intel_aes_gcmAAD:
intel_aes_gcmAAD:
cmp   dword [esp + 1*3 + 2*4], 0
jnz   LbeginAAD
ret
LbeginAAD:
push    ebx
push    esi
mov     eax,   [esp + 4*3 + 0*4]
mov     ecx,    [esp + 4*3 + 1*4]
mov     edx,    [esp + 4*3 + 2*4]
mov     ebx,     [esp + 4*3 + 3*4]
vzeroupper
vpxor   xmm7, xmm7, xmm7
vmovdqu xmm1, oword [ebx]
mov esi, edx
and esi, 128-1
jz  Lmod_loop
and edx, -128
sub esi, 16
vmovdqu xmm0, oword [ecx]
vpshufb xmm0, xmm0, [Lbswap_mask]
vpxor   xmm0, xmm0, xmm1
vpclmulqdq  xmm2, xmm0, oword [eax + esi], 0h
vpclmulqdq  xmm3, xmm0, oword [eax + esi], 011h
vpshufd     xmm5, xmm0, 78
vpxor       xmm5, xmm5, xmm0
vpclmulqdq  xmm4, xmm5, oword [eax + 8*16 + esi], 0h
lea     ecx, [ecx+16]
test    esi, esi
jnz     Lpre_loop
jmp     Lred1
Lpre_loop:
sub esi, 16
vmovdqu xmm0, oword [ecx]
vpshufb xmm0, xmm0, [Lbswap_mask]
vpclmulqdq  xmm5, xmm0, oword [eax + esi], 0h
vpxor       xmm2, xmm2, xmm5
vpclmulqdq  xmm5, xmm0, oword [eax + esi], 011h
vpxor       xmm3, xmm3, xmm5
vpshufd     xmm5, xmm0, 78
vpxor       xmm5, xmm5, xmm0
vpclmulqdq  xmm5, xmm5, oword [eax + 8*16 + esi], 0h
vpxor       xmm4, xmm4, xmm5
test    esi, esi
lea     ecx, [ecx+16]
jnz     Lpre_loop
Lred1:
vpxor       xmm4, xmm4, xmm2
vpxor       xmm4, xmm4, xmm3
vpsrldq     xmm5, xmm4, 8
vpslldq     xmm4, xmm4, 8
vpxor       xmm7, xmm3, xmm5
vpxor       xmm1, xmm2, xmm4
Lmod_loop:
sub edx, 16*8
jb  Ldone
vmovdqu xmm0, oword [ecx + 16*7]
vpshufb xmm0, xmm0, oword [Lbswap_mask]
vpclmulqdq  xmm2, xmm0, oword [eax + 0*16], 0h
vpclmulqdq  xmm3, xmm0, oword [eax + 0*16], 011h
vpshufd     xmm5, xmm0, 78
vpxor       xmm5, xmm5, xmm0
vpclmulqdq  xmm4, xmm5, oword [eax + 8*16 + 0*16], 0h
vmovdqu xmm0, oword [ecx + 16*6]
vpshufb xmm0, xmm0, [Lbswap_mask]
vpclmulqdq  xmm5, xmm0, [eax + 1*16], 0h
vpxor       xmm2, xmm2, xmm5
vpclmulqdq  xmm5, xmm0, [eax + 1*16], 011h
vpxor       xmm3, xmm3, xmm5
vpshufd     xmm5, xmm0, 78
vpxor       xmm5, xmm5, xmm0
vpclmulqdq  xmm5, xmm5, [eax + 8*16 + 1*16], 0h
vpxor       xmm4, xmm4, xmm5
vmovdqu xmm0, oword [ecx + 16*5]
vpshufb xmm0, xmm0, [Lbswap_mask]
vpclmulqdq  xmm6, xmm1, [Lpoly], 010h
vpalignr    xmm1, xmm1, xmm1, 8
vpclmulqdq  xmm5, xmm0, [eax + 2*16], 0h
vpxor       xmm2, xmm2, xmm5
vpclmulqdq  xmm5, xmm0, [eax + 2*16], 011h
vpxor       xmm3, xmm3, xmm5
vpshufd     xmm5, xmm0, 78
vpxor       xmm5, xmm5, xmm0
vpclmulqdq  xmm5, xmm5, [eax + 8*16 + 2*16], 0h
vpxor       xmm4, xmm4, xmm5
vpxor       xmm1, xmm1, xmm6
vmovdqu xmm0, oword [ecx + 16*4]
vpshufb xmm0, xmm0, [Lbswap_mask]
vpclmulqdq  xmm5, xmm0, [eax + 3*16], 0h
vpxor       xmm2, xmm2, xmm5
vpclmulqdq  xmm5, xmm0, [eax + 3*16], 011h
vpxor       xmm3, xmm3, xmm5
vpshufd     xmm5, xmm0, 78
vpxor       xmm5, xmm5, xmm0
vpclmulqdq  xmm5, xmm5, [eax + 8*16 + 3*16], 0h
vpxor       xmm4, xmm4, xmm5
vmovdqu xmm0, oword [ecx + 16*3]
vpshufb xmm0, xmm0, [Lbswap_mask]
vpclmulqdq  xmm6, xmm1, [Lpoly], 010h
vpalignr    xmm1, xmm1, xmm1, 8
vpclmulqdq  xmm5, xmm0, [eax + 4*16], 0h
vpxor       xmm2, xmm2, xmm5
vpclmulqdq  xmm5, xmm0, [eax + 4*16], 011h
vpxor       xmm3, xmm3, xmm5
vpshufd     xmm5, xmm0, 78
vpxor       xmm5, xmm5, xmm0
vpclmulqdq  xmm5, xmm5, [eax + 8*16 + 4*16], 0h
vpxor       xmm4, xmm4, xmm5
vpxor       xmm1, xmm1, xmm6
vmovdqu xmm0, oword [ecx + 16*2]
vpshufb xmm0, xmm0, [Lbswap_mask]
vpclmulqdq  xmm5, xmm0, [eax + 5*16], 0h
vpxor       xmm2, xmm2, xmm5
vpclmulqdq  xmm5, xmm0, [eax + 5*16], 011h
vpxor       xmm3, xmm3, xmm5
vpshufd     xmm5, xmm0, 78
vpxor       xmm5, xmm5, xmm0
vpclmulqdq  xmm5, xmm5, [eax + 8*16 + 5*16], 0h
vpxor       xmm4, xmm4, xmm5
vpxor   xmm1, xmm1, xmm7
vmovdqu xmm0, oword [ecx + 16*1]
vpshufb xmm0, xmm0, [Lbswap_mask]
vpclmulqdq  xmm5, xmm0, [eax + 6*16], 0h
vpxor       xmm2, xmm2, xmm5
vpclmulqdq  xmm5, xmm0, [eax + 6*16], 011h
vpxor       xmm3, xmm3, xmm5
vpshufd     xmm5, xmm0, 78
vpxor       xmm5, xmm5, xmm0
vpclmulqdq  xmm5, xmm5, [eax + 8*16 + 6*16], 0h
vpxor       xmm4, xmm4, xmm5
vmovdqu xmm0, oword [ecx + 16*0]
vpshufb xmm0, xmm0, [Lbswap_mask]
vpxor   xmm0, xmm0, xmm1
vpclmulqdq  xmm5, xmm0, [eax + 7*16], 0h
vpxor       xmm2, xmm2, xmm5
vpclmulqdq  xmm5, xmm0, [eax + 7*16], 011h
vpxor       xmm3, xmm3, xmm5
vpshufd     xmm5, xmm0, 78
vpxor       xmm5, xmm5, xmm0
vpclmulqdq  xmm5, xmm5, [eax + 8*16 + 7*16], 0h
vpxor       xmm4, xmm4, xmm5
vpxor   xmm4, xmm4, xmm2
vpxor   xmm4, xmm4, xmm3
vpsrldq xmm5, xmm4, 8
vpslldq xmm4, xmm4, 8
vpxor   xmm7, xmm3, xmm5
vpxor   xmm1, xmm2, xmm4
lea ecx, [ecx + 16*8]
jmp Lmod_loop
Ldone:
vpclmulqdq  xmm6, xmm1, [Lpoly], 010h
vpalignr    xmm1, xmm1, xmm1, 8
vpxor       xmm1, xmm1, xmm6
vpclmulqdq  xmm6, xmm1, [Lpoly], 010h
vpalignr    xmm1, xmm1, xmm1, 8
vpxor       xmm1, xmm1, xmm6
vpxor       xmm1, xmm1, xmm7
vmovdqu     oword [ebx], xmm1
vzeroupper
pop esi
pop ebx
ret
ALIGN 16
_intel_aes_gcmENC:
intel_aes_gcmENC:
cmp dword [1*4 + 3*4 + esp], 0
jne LbeginENC
ret
LbeginENC:
vzeroupper
push    ebp
push    ebx
push    esi
push    edi
mov ebp, esp
sub esp, 16*16
and esp, -16
mov eax, [ebp + 5*4 + 0*4]
mov ecx, [ebp + 5*4 + 1*4]
mov edx, [ebp + 5*4 + 2*4]
mov     esi, [16*16 + 3*16 + edx]
mov     ebx, [16*16 + 2*16 + 3*4 + edx]
bswap   ebx
vmovdqu xmm1, oword [0*16 + esi]
vpxor   xmm1, xmm1, oword [16*16 + 2*16 + edx]
vmovdqu oword [8*16 + 0*16 + esp], xmm1
cmp dword [ebp + 5*4 + 3*4], 16*7
jb  LEncDataSingles
vmovdqu oword [8*16 + 1*16 + esp], xmm1
vmovdqu oword [8*16 + 2*16 + esp], xmm1
vmovdqu oword [8*16 + 3*16 + esp], xmm1
vmovdqu oword [8*16 + 4*16 + esp], xmm1
vmovdqu oword [8*16 + 5*16 + esp], xmm1
vmovdqu oword [8*16 + 6*16 + esp], xmm1
vmovdqu xmm0, oword [16*16 + 2*16 + edx]
vpshufb xmm0, xmm0, oword [Lbswap_mask]
sub dword [ebp + 5*4 + 3*4], 16*7
vpaddd  xmm1, xmm0, oword [Lone]
vpaddd  xmm2, xmm0, oword [Ltwo]
vpaddd  xmm3, xmm2, oword [Lone]
vpaddd  xmm4, xmm2, oword [Ltwo]
vpaddd  xmm5, xmm4, oword [Lone]
vpaddd  xmm6, xmm4, oword [Ltwo]
vpshufb xmm0, xmm0, oword [Lbswap_mask]
vpshufb xmm1, xmm1, oword [Lbswap_mask]
vpshufb xmm2, xmm2, oword [Lbswap_mask]
vpshufb xmm3, xmm3, oword [Lbswap_mask]
vpshufb xmm4, xmm4, oword [Lbswap_mask]
vpshufb xmm5, xmm5, oword [Lbswap_mask]
vpshufb xmm6, xmm6, oword [Lbswap_mask]
vmovdqu xmm7, oword [0*16 + esi]
vpxor   xmm0, xmm0, xmm7
vpxor   xmm1, xmm1, xmm7
vpxor   xmm2, xmm2, xmm7
vpxor   xmm3, xmm3, xmm7
vpxor   xmm4, xmm4, xmm7
vpxor   xmm5, xmm5, xmm7
vpxor   xmm6, xmm6, xmm7
vmovdqu xmm7, oword [1*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
add ebx, 7
mov edi, ebx
bswap   edi
xor edi, [esi + 3*4]
mov [8*16 + 0*16 + 3*4 + esp], edi
vmovdqu xmm7, oword [2*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
add     ebx, 1
mov     edi, ebx
bswap   edi
xor     edi, [3*4 + esi]
mov     [3*4 + 1*16 + esp], edi
vmovdqu xmm7, oword [3*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
add     ebx, 1
mov     edi, ebx
bswap   edi
xor     edi, [3*4 + esi]
mov     [3*4 + 2*16 + esp], edi
vmovdqu xmm7, oword [4*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
add     ebx, 1
mov     edi, ebx
bswap   edi
xor     edi, [3*4 + esi]
mov     [3*4 + 3*16 + esp], edi
vmovdqu xmm7, oword [5*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
add     ebx, 1
mov     edi, ebx
bswap   edi
xor     edi, [3*4 + esi]
mov     [3*4 + 4*16 + esp], edi
vmovdqu xmm7, oword [6*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
add     ebx, 1
mov     edi, ebx
bswap   edi
xor     edi, [3*4 + esi]
mov     [3*4 + 5*16 + esp], edi
vmovdqu xmm7, oword [7*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
add     ebx, 1
mov     edi, ebx
bswap   edi
xor     edi, [3*4 + esi]
mov     [3*4 + 6*16 + esp], edi
vmovdqu xmm7, oword [8*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
vmovdqu xmm7, oword [9*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
vmovdqu xmm7, oword [10*16 + esi]
cmp     dword [244+esi], 10
je      .Lmasm_anon_0
vmovdqu xmm7, oword [10*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
vmovdqu xmm7, oword [11*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
vmovdqu xmm7, oword [12*16 + esi]
cmp     dword [244+esi], 12
je      .Lmasm_anon_0
vmovdqu xmm7, oword [12*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
vmovdqu xmm7, oword [13*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
vmovdqu xmm7, oword [14*16 + esi]
.Lmasm_anon_0:
vaesenclast xmm0, xmm0, xmm7
vaesenclast xmm1, xmm1, xmm7
vaesenclast xmm2, xmm2, xmm7
vaesenclast xmm3, xmm3, xmm7
vaesenclast xmm4, xmm4, xmm7
vaesenclast xmm5, xmm5, xmm7
vaesenclast xmm6, xmm6, xmm7
vpxor   xmm0, xmm0, oword [0*16 + eax]
vpxor   xmm1, xmm1, oword [1*16 + eax]
vpxor   xmm2, xmm2, oword [2*16 + eax]
vpxor   xmm3, xmm3, oword [3*16 + eax]
vpxor   xmm4, xmm4, oword [4*16 + eax]
vpxor   xmm5, xmm5, oword [5*16 + eax]
vpxor   xmm6, xmm6, oword [6*16 + eax]
vmovdqu oword [0*16 + ecx], xmm0
vmovdqu oword [1*16 + ecx], xmm1
vmovdqu oword [2*16 + ecx], xmm2
vmovdqu oword [3*16 + ecx], xmm3
vmovdqu oword [4*16 + ecx], xmm4
vmovdqu oword [5*16 + ecx], xmm5
vmovdqu oword [6*16 + ecx], xmm6
vpshufb xmm0, xmm0, oword [Lbswap_mask]
vpshufb xmm1, xmm1, oword [Lbswap_mask]
vpshufb xmm2, xmm2, oword [Lbswap_mask]
vpshufb xmm3, xmm3, oword [Lbswap_mask]
vpshufb xmm4, xmm4, oword [Lbswap_mask]
vpshufb xmm5, xmm5, oword [Lbswap_mask]
vpshufb xmm6, xmm6, oword [Lbswap_mask]
vmovdqa oword [1*16 + esp], xmm5
vmovdqa oword [2*16 + esp], xmm4
vmovdqa oword [3*16 + esp], xmm3
vmovdqa oword [4*16 + esp], xmm2
vmovdqa oword [5*16 + esp], xmm1
vmovdqa oword [6*16 + esp], xmm0
lea ecx, [7*16 + ecx]
lea eax, [7*16 + eax]
jmp LEncData7
LEncData7:
cmp dword [ebp + 5*4 + 3*4], 16*7
jb  LEndEnc7
sub dword [ebp + 5*4 + 3*4], 16*7
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vpclmulqdq  xmm1, xmm5, oword [0*16 + 8*16 + edx], 000h
vmovdqu     xmm5, oword [0*16 + edx]
vpclmulqdq  xmm2, xmm6, xmm5, 011h
vpclmulqdq  xmm3, xmm6, xmm5, 000h
vmovdqu xmm6, oword [1*16 + esp]
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vpclmulqdq  xmm4, xmm5, oword [1*16 + 8*16 + edx], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [1*16 + edx]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
vmovdqu xmm6, oword [2*16 + esp]
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vpclmulqdq  xmm4, xmm5, oword [2*16 + 8*16 + edx], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [2*16 + edx]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
vmovdqu xmm6, oword [3*16 + esp]
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vpclmulqdq  xmm4, xmm5, oword [3*16 + 8*16 + edx], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [3*16 + edx]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
vmovdqu xmm6, oword [4*16 + esp]
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vpclmulqdq  xmm4, xmm5, oword [4*16 + 8*16 + edx], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [4*16 + edx]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
vmovdqu xmm6, oword [5*16 + esp]
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vpclmulqdq  xmm4, xmm5, oword [5*16 + 8*16 + edx], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [5*16 + edx]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
vmovdqu xmm6, oword [6*16 + esp]
vpxor   xmm6, xmm6, oword [16*16 + 1*16 + edx]
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vpclmulqdq  xmm4, xmm5, oword [6*16 + 8*16 + edx], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [6*16 + edx]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
vpxor   xmm1, xmm1, xmm2
vpxor   xmm1, xmm1, xmm3
vpsrldq xmm4, xmm1, 8
vpxor   xmm5, xmm2, xmm4
vpslldq xmm4, xmm1, 8
vpxor   xmm6, xmm3, xmm4
vpclmulqdq  xmm2, xmm6, oword [Lpoly], 010h
vpalignr    xmm6,xmm6,xmm6,8
vpxor       xmm6, xmm6, xmm2
vpclmulqdq  xmm2, xmm6, oword [Lpoly], 010h
vpalignr    xmm6,xmm6,xmm6,8
vpxor       xmm6, xmm6, xmm2
vpxor       xmm6, xmm6, xmm5
vmovdqu     oword [16*16 + 1*16 + edx], xmm6
vmovdqa xmm0, oword [8*16 + 0*16 + esp]
vmovdqa xmm1, oword [8*16 + 1*16 + esp]
vmovdqa xmm2, oword [8*16 + 2*16 + esp]
vmovdqa xmm3, oword [8*16 + 3*16 + esp]
vmovdqa xmm4, oword [8*16 + 4*16 + esp]
vmovdqa xmm5, oword [8*16 + 5*16 + esp]
vmovdqa xmm6, oword [8*16 + 6*16 + esp]
vmovdqu xmm7, oword [1*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
add     ebx, 1
mov     edi, ebx
bswap   edi
xor     edi, [3*4 + esi]
mov     [3*4 + 0*16 + esp], edi
vmovdqu xmm7, oword [2*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
add     ebx, 1
mov     edi, ebx
bswap   edi
xor     edi, [3*4 + esi]
mov     [3*4 + 1*16 + esp], edi
vmovdqu xmm7, oword [3*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
add     ebx, 1
mov     edi, ebx
bswap   edi
xor     edi, [3*4 + esi]
mov     [3*4 + 2*16 + esp], edi
vmovdqu xmm7, oword [4*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
add     ebx, 1
mov     edi, ebx
bswap   edi
xor     edi, [3*4 + esi]
mov     [3*4 + 3*16 + esp], edi
vmovdqu xmm7, oword [5*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
add     ebx, 1
mov     edi, ebx
bswap   edi
xor     edi, [3*4 + esi]
mov     [3*4 + 4*16 + esp], edi
vmovdqu xmm7, oword [6*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
add     ebx, 1
mov     edi, ebx
bswap   edi
xor     edi, [3*4 + esi]
mov     [3*4 + 5*16 + esp], edi
vmovdqu xmm7, oword [7*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
add     ebx, 1
mov     edi, ebx
bswap   edi
xor     edi, [3*4 + esi]
mov     [3*4 + 6*16 + esp], edi
vmovdqu xmm7, oword [8*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
vmovdqu xmm7, oword [9*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
vmovdqu     xmm7, oword [10*16 + esi]
cmp         dword [244+esi], 10
je          .Lmasm_anon_1
vmovdqu xmm7, oword [10*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
vmovdqu xmm7, oword [11*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
vmovdqu     xmm7, oword [12*16 + esi]
cmp         dword [244+esi], 12
je          .Lmasm_anon_1
vmovdqu xmm7, oword [12*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
vmovdqu xmm7, oword [13*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
vmovdqu     xmm7, oword [14*16 + esi]
.Lmasm_anon_1:
vaesenclast xmm0, xmm0, xmm7
vaesenclast xmm1, xmm1, xmm7
vaesenclast xmm2, xmm2, xmm7
vaesenclast xmm3, xmm3, xmm7
vaesenclast xmm4, xmm4, xmm7
vaesenclast xmm5, xmm5, xmm7
vaesenclast xmm6, xmm6, xmm7
vpxor   xmm0, xmm0, oword [0*16 + eax]
vpxor   xmm1, xmm1, oword [1*16 + eax]
vpxor   xmm2, xmm2, oword [2*16 + eax]
vpxor   xmm3, xmm3, oword [3*16 + eax]
vpxor   xmm4, xmm4, oword [4*16 + eax]
vpxor   xmm5, xmm5, oword [5*16 + eax]
vpxor   xmm6, xmm6, oword [6*16 + eax]
vmovdqu oword [0*16 + ecx], xmm0
vmovdqu oword [1*16 + ecx], xmm1
vmovdqu oword [2*16 + ecx], xmm2
vmovdqu oword [3*16 + ecx], xmm3
vmovdqu oword [4*16 + ecx], xmm4
vmovdqu oword [5*16 + ecx], xmm5
vmovdqu oword [6*16 + ecx], xmm6
vpshufb xmm0, xmm0, oword [Lbswap_mask]
vpshufb xmm1, xmm1, oword [Lbswap_mask]
vpshufb xmm2, xmm2, oword [Lbswap_mask]
vpshufb xmm3, xmm3, oword [Lbswap_mask]
vpshufb xmm4, xmm4, oword [Lbswap_mask]
vpshufb xmm5, xmm5, oword [Lbswap_mask]
vpshufb xmm6, xmm6, oword [Lbswap_mask]
vmovdqa oword [1*16 + esp], xmm5
vmovdqa oword [2*16 + esp], xmm4
vmovdqa oword [3*16 + esp], xmm3
vmovdqa oword [4*16 + esp], xmm2
vmovdqa oword [5*16 + esp], xmm1
vmovdqa oword [6*16 + esp], xmm0
lea ecx, [7*16 + ecx]
lea eax, [7*16 + eax]
jmp LEncData7
LEndEnc7:
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vpclmulqdq  xmm1, xmm5, oword [0*16 + 8*16 + edx], 000h
vmovdqu     xmm5, oword [0*16 + edx]
vpclmulqdq  xmm2, xmm6, xmm5, 011h
vpclmulqdq  xmm3, xmm6, xmm5, 000h
vmovdqu xmm6, oword [1*16 + esp]
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vpclmulqdq  xmm4, xmm5, oword [1*16 + 8*16 + edx], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [1*16 + edx]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
vmovdqu xmm6, oword [2*16 + esp]
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vpclmulqdq  xmm4, xmm5, oword [2*16 + 8*16 + edx], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [2*16 + edx]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
vmovdqu xmm6, oword [3*16 + esp]
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vpclmulqdq  xmm4, xmm5, oword [3*16 + 8*16 + edx], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [3*16 + edx]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
vmovdqu xmm6, oword [4*16 + esp]
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vpclmulqdq  xmm4, xmm5, oword [4*16 + 8*16 + edx], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [4*16 + edx]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
vmovdqu xmm6, oword [5*16 + esp]
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vpclmulqdq  xmm4, xmm5, oword [5*16 + 8*16 + edx], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [5*16 + edx]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
vmovdqu xmm6, oword [6*16 + esp]
vpxor   xmm6, xmm6, oword [16*16 + 1*16 + edx]
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vpclmulqdq  xmm4, xmm5, oword [6*16 + 8*16 + edx], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [6*16 + edx]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
vpxor   xmm1, xmm1, xmm2
vpxor   xmm1, xmm1, xmm3
vpsrldq xmm4, xmm1, 8
vpxor   xmm5, xmm2, xmm4
vpslldq xmm4, xmm1, 8
vpxor   xmm6, xmm3, xmm4
vpclmulqdq  xmm2, xmm6, oword [Lpoly], 010h
vpalignr    xmm6,xmm6,xmm6,8
vpxor       xmm6, xmm6, xmm2
vpclmulqdq  xmm2, xmm6, oword [Lpoly], 010h
vpalignr    xmm6,xmm6,xmm6,8
vpxor       xmm6, xmm6, xmm2
vpxor       xmm6, xmm6, xmm5
vmovdqu     oword [16*16 + 1*16 + edx], xmm6
sub ebx, 6
LEncDataSingles:
cmp dword [ebp + 5*4 + 3*4], 16
jb  LEncDataTail
sub dword [ebp + 5*4 + 3*4], 16
vmovdqa xmm2, oword [8*16 + 0*16 + esp]
add     ebx, 1
mov     edi, ebx
bswap   edi
xor     edi, [3*4 + esi]
mov     [3*4 + 0*16 + esp], edi
vaesenc xmm2, xmm2, oword [1*16 + esi]
vaesenc xmm2, xmm2, oword [2*16 + esi]
vaesenc xmm2, xmm2, oword [3*16 + esi]
vaesenc xmm2, xmm2, oword [4*16 + esi]
vaesenc xmm2, xmm2, oword [5*16 + esi]
vaesenc xmm2, xmm2, oword [6*16 + esi]
vaesenc xmm2, xmm2, oword [7*16 + esi]
vaesenc xmm2, xmm2, oword [8*16 + esi]
vaesenc xmm2, xmm2, oword [9*16 + esi]
vmovdqu xmm3, oword [10*16 + esi]
cmp dword [244+esi], 10
je  .Lmasm_anon_2
vaesenc xmm2, xmm2, oword [10*16 + esi]
vaesenc xmm2, xmm2, oword [11*16 + esi]
vmovdqu xmm3, oword [12*16 + esi]
cmp dword [244+esi], 12
je  .Lmasm_anon_2
vaesenc xmm2, xmm2, oword [12*16 + esi]
vaesenc xmm2, xmm2, oword [13*16 + esi]
vmovdqu xmm3, oword [14*16 + esi]
.Lmasm_anon_2:
vaesenclast xmm2, xmm2, xmm3
vpxor   xmm2, xmm2, oword [eax]
vmovdqu oword [ecx], xmm2
lea eax, [16+eax]
lea ecx, [16+ecx]
vpshufb xmm2, xmm2, oword [Lbswap_mask]
vpxor   xmm2, xmm2, oword [16*16 + 1*16 + edx]
vmovdqu xmm1, oword [edx]
vpclmulqdq  xmm6, xmm1, xmm2, 0h
vpclmulqdq  xmm5, xmm1, xmm2, 011h
vpshufd     xmm3, xmm1, 78
vpshufd     xmm4, xmm2, 78
vpxor       xmm3, xmm3, xmm1
vpxor       xmm4, xmm4, xmm2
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
vpxor       xmm2, xmm6, xmm5
vmovdqu oword [16*16 + 1*16 + edx], xmm2
jmp LEncDataSingles
LEncDataTail:
cmp dword [ebp + 5*4 + 3*4], 0
je  LEncDataEnd
vmovdqa xmm2, oword [8*16 + 0*16 + esp]
vaesenc xmm2, xmm2, oword [1*16 + esi]
vaesenc xmm2, xmm2, oword [2*16 + esi]
vaesenc xmm2, xmm2, oword [3*16 + esi]
vaesenc xmm2, xmm2, oword [4*16 + esi]
vaesenc xmm2, xmm2, oword [5*16 + esi]
vaesenc xmm2, xmm2, oword [6*16 + esi]
vaesenc xmm2, xmm2, oword [7*16 + esi]
vaesenc xmm2, xmm2, oword [8*16 + esi]
vaesenc xmm2, xmm2, oword [9*16 + esi]
vmovdqu xmm3, oword [10*16 + esi]
cmp dword [244+esi], 10
je  .Lmasm_anon_3
vaesenc xmm2, xmm2, oword [10*16 + esi]
vaesenc xmm2, xmm2, oword [11*16 + esi]
vmovdqu xmm3, oword [12*16 + esi]
cmp dword [244+esi], 12
je  .Lmasm_anon_3
vaesenc xmm2, xmm2, oword [12*16 + esi]
vaesenc xmm2, xmm2, oword [13*16 + esi]
vmovdqu xmm3, oword [14*16 + esi]
.Lmasm_anon_3:
vaesenclast xmm2, xmm2, xmm3
vpxor   xmm3, xmm3, xmm3
vmovdqa oword [esp], xmm3
xor esi, esi
mov edi, edx
.Lmasm_anon_4:
cmp dword [ebp + 5*4 + 3*4], esi
je  .Lmasm_anon_5
mov dl, byte [eax + esi]
mov byte [esp + esi], dl
inc esi
jmp .Lmasm_anon_4
.Lmasm_anon_5:
vpxor   xmm2, xmm2, oword [esp]
vmovdqa oword [esp], xmm2
xor esi, esi
.Lmasm_anon_6:
cmp dword [ebp + 5*4 + 3*4], esi
je  .Lmasm_anon_7
mov dl, byte [esp + esi]
mov byte [ecx + esi], dl
inc esi
jmp .Lmasm_anon_6
.Lmasm_anon_7:
cmp esi, 16
je  .Lmasm_anon_8
mov byte [esp + esi], 0
inc esi
jmp .Lmasm_anon_7
.Lmasm_anon_8:
mov edx, edi
vmovdqa xmm2, oword [esp]
vpshufb xmm2, xmm2, oword [Lbswap_mask]
vpxor   xmm2, xmm2, oword [16*16 + 1*16 + edx]
vmovdqu xmm1, oword [edx]
vpclmulqdq  xmm6, xmm1, xmm2, 0h
vpclmulqdq  xmm5, xmm1, xmm2, 011h
vpshufd     xmm3, xmm1, 78
vpshufd     xmm4, xmm2, 78
vpxor       xmm3, xmm3, xmm1
vpxor       xmm4, xmm4, xmm2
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
vpxor       xmm2, xmm6, xmm5
vmovdqu oword [16*16 + 1*16 + edx], xmm2
LEncDataEnd:
inc     ebx
bswap   ebx
mov     [16*16 + 2*16 + 3*4 + edx], ebx
mov esp, ebp
pop edi
pop esi
pop ebx
pop ebp
vzeroupper
ret
_intel_aes_gcmDEC:
intel_aes_gcmDEC:
cmp dword [1*4 + 3*4 + esp], 0
jne LbeginDEC
ret
LbeginDEC:
vzeroupper
push    ebp
push    ebx
push    esi
push    edi
mov ebp, esp
sub esp, 8*16
and esp, -16
mov ecx, [ebp + 5*4 + 0*4]
mov eax, [ebp + 5*4 + 1*4]
mov edx, [ebp + 5*4 + 2*4]
mov     esi, [16*16 + 3*16 + edx]
mov     ebx, [16*16 + 2*16 + 3*4 + edx]
bswap   ebx
vmovdqu xmm1, oword [0*16 + esi]
vpxor   xmm1, xmm1, oword [16*16 + 2*16 + edx]
vmovdqu oword [0*16 + esp], xmm1
cmp dword [ebp + 5*4 + 3*4], 16*7
jb  LDecDataSingles
vmovdqu oword [1*16 + esp], xmm1
vmovdqu oword [2*16 + esp], xmm1
vmovdqu oword [3*16 + esp], xmm1
vmovdqu oword [4*16 + esp], xmm1
vmovdqu oword [5*16 + esp], xmm1
vmovdqu oword [6*16 + esp], xmm1
dec ebx
LDecData7:
cmp dword [ebp + 5*4 + 3*4], 16*7
jb  LDecData7End
sub dword [ebp + 5*4 + 3*4], 16*7
vmovdqu xmm6, oword [0*16 + ecx]
vpshufb xmm6, xmm6, oword [Lbswap_mask]
vpxor   xmm6, xmm6, oword [16*16 + 1*16 + edx]
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vpclmulqdq  xmm1, xmm5, oword [6*16 + 8*16 + edx], 000h
vmovdqu     xmm5, oword [6*16 + edx]
vpclmulqdq  xmm2, xmm6, xmm5, 011h
vpclmulqdq  xmm3, xmm6, xmm5, 000h
add     ebx, 1
mov     edi, ebx
bswap   edi
xor     edi, [3*4 + esi]
mov     [3*4 + 0*16 + esp], edi
vmovdqu xmm6, oword [1*16 + ecx]
vpshufb xmm6, xmm6, oword [Lbswap_mask]
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vpclmulqdq  xmm4, xmm5, oword [5*16 + 8*16 + edx], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [5*16 + edx]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
add     ebx, 1
mov     edi, ebx
bswap   edi
xor     edi, [3*4 + esi]
mov     [3*4 + 1*16 + esp], edi
vmovdqu xmm6, oword [2*16 + ecx]
vpshufb xmm6, xmm6, oword [Lbswap_mask]
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vpclmulqdq  xmm4, xmm5, oword [4*16 + 8*16 + edx], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [4*16 + edx]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
add     ebx, 1
mov     edi, ebx
bswap   edi
xor     edi, [3*4 + esi]
mov     [3*4 + 2*16 + esp], edi
vmovdqu xmm6, oword [3*16 + ecx]
vpshufb xmm6, xmm6, oword [Lbswap_mask]
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vpclmulqdq  xmm4, xmm5, oword [3*16 + 8*16 + edx], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [3*16 + edx]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
add     ebx, 1
mov     edi, ebx
bswap   edi
xor     edi, [3*4 + esi]
mov     [3*4 + 3*16 + esp], edi
vmovdqu xmm6, oword [4*16 + ecx]
vpshufb xmm6, xmm6, oword [Lbswap_mask]
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vpclmulqdq  xmm4, xmm5, oword [2*16 + 8*16 + edx], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [2*16 + edx]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
add     ebx, 1
mov     edi, ebx
bswap   edi
xor     edi, [3*4 + esi]
mov     [3*4 + 4*16 + esp], edi
vmovdqu xmm6, oword [5*16 + ecx]
vpshufb xmm6, xmm6, oword [Lbswap_mask]
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vpclmulqdq  xmm4, xmm5, oword [1*16 + 8*16 + edx], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [1*16 + edx]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
add     ebx, 1
mov     edi, ebx
bswap   edi
xor     edi, [3*4 + esi]
mov     [3*4 + 5*16 + esp], edi
vmovdqu xmm6, oword [6*16 + ecx]
vpshufb xmm6, xmm6, oword [Lbswap_mask]
vpshufd xmm5, xmm6, 78
vpxor   xmm5, xmm5, xmm6
vpclmulqdq  xmm4, xmm5, oword [0*16 + 8*16 + edx], 000h
vpxor       xmm1, xmm1, xmm4
vmovdqu     xmm5, oword [0*16 + edx]
vpclmulqdq  xmm4, xmm6, xmm5, 011h
vpxor       xmm2, xmm2, xmm4
vpclmulqdq  xmm4, xmm6, xmm5, 000h
vpxor       xmm3, xmm3, xmm4
add     ebx, 1
mov     edi, ebx
bswap   edi
xor     edi, [3*4 + esi]
mov     [3*4 + 6*16 + esp], edi
vpxor   xmm1, xmm1, xmm2
vpxor   xmm1, xmm1, xmm3
vpsrldq xmm4, xmm1, 8
vpxor   xmm5, xmm2, xmm4
vpslldq xmm4, xmm1, 8
vpxor   xmm6, xmm3, xmm4
vpclmulqdq  xmm2, xmm6, oword [Lpoly], 010h
vpalignr    xmm6,xmm6,xmm6,8
vpxor       xmm6, xmm6, xmm2
vpclmulqdq  xmm2, xmm6, oword [Lpoly], 010h
vpalignr    xmm6,xmm6,xmm6,8
vpxor       xmm6, xmm6, xmm2
vpxor       xmm6, xmm6, xmm5
vmovdqu     oword [16*16 + 1*16 + edx], xmm6
vmovdqa xmm0, oword [0*16 + esp]
vmovdqa xmm1, oword [1*16 + esp]
vmovdqa xmm2, oword [2*16 + esp]
vmovdqa xmm3, oword [3*16 + esp]
vmovdqa xmm4, oword [4*16 + esp]
vmovdqa xmm5, oword [5*16 + esp]
vmovdqa xmm6, oword [6*16 + esp]
vmovdqu xmm7, oword [1*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
vmovdqu xmm7, oword [2*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
vmovdqu xmm7, oword [3*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
vmovdqu xmm7, oword [4*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
vmovdqu xmm7, oword [5*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
vmovdqu xmm7, oword [6*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
vmovdqu xmm7, oword [7*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
vmovdqu xmm7, oword [8*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
vmovdqu xmm7, oword [9*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
vmovdqu xmm7, oword [10*16 + esi]
cmp     dword [244+esi], 10
je      .Lmasm_anon_9
vmovdqu xmm7, oword [10*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
vmovdqu xmm7, oword [11*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
vmovdqu xmm7, oword [12*16 + esi]
cmp     dword [244+esi], 12
je      .Lmasm_anon_9
vmovdqu xmm7, oword [12*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
vmovdqu xmm7, oword [13*16 + esi]
vaesenc xmm0, xmm0, xmm7
vaesenc xmm1, xmm1, xmm7
vaesenc xmm2, xmm2, xmm7
vaesenc xmm3, xmm3, xmm7
vaesenc xmm4, xmm4, xmm7
vaesenc xmm5, xmm5, xmm7
vaesenc xmm6, xmm6, xmm7
vmovdqu xmm7, oword [14*16 + esi]
.Lmasm_anon_9:
vaesenclast xmm0, xmm0, xmm7
vaesenclast xmm1, xmm1, xmm7
vaesenclast xmm2, xmm2, xmm7
vaesenclast xmm3, xmm3, xmm7
vaesenclast xmm4, xmm4, xmm7
vaesenclast xmm5, xmm5, xmm7
vaesenclast xmm6, xmm6, xmm7
vpxor   xmm0, xmm0, oword [0*16 + ecx]
vpxor   xmm1, xmm1, oword [1*16 + ecx]
vpxor   xmm2, xmm2, oword [2*16 + ecx]
vpxor   xmm3, xmm3, oword [3*16 + ecx]
vpxor   xmm4, xmm4, oword [4*16 + ecx]
vpxor   xmm5, xmm5, oword [5*16 + ecx]
vpxor   xmm6, xmm6, oword [6*16 + ecx]
vmovdqu oword [0*16 + eax], xmm0
vmovdqu oword [1*16 + eax], xmm1
vmovdqu oword [2*16 + eax], xmm2
vmovdqu oword [3*16 + eax], xmm3
vmovdqu oword [4*16 + eax], xmm4
vmovdqu oword [5*16 + eax], xmm5
vmovdqu oword [6*16 + eax], xmm6
lea ecx, [7*16 + ecx]
lea eax, [7*16 + eax]
jmp LDecData7
LDecData7End:
add     ebx, 1
mov     edi, ebx
bswap   edi
xor     edi, [3*4 + esi]
mov     [3*4 + 0*16 + esp], edi
LDecDataSingles:
cmp dword [ebp + 5*4 + 3*4], 16
jb  LDecDataTail
sub dword [ebp + 5*4 + 3*4], 16
vmovdqu xmm2, oword [ecx]
vpshufb xmm2, xmm2, oword [Lbswap_mask]
vpxor   xmm2, xmm2, oword [16*16 + 1*16 + edx]
vmovdqu xmm1, oword [edx]
vpclmulqdq  xmm6, xmm1, xmm2, 0h
vpclmulqdq  xmm5, xmm1, xmm2, 011h
vpshufd     xmm3, xmm1, 78
vpshufd     xmm4, xmm2, 78
vpxor       xmm3, xmm3, xmm1
vpxor       xmm4, xmm4, xmm2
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
vpxor       xmm2, xmm6, xmm5
vmovdqu oword [16*16 + 1*16 + edx], xmm2
vmovdqa xmm2, oword [0*16 + esp]
add     ebx, 1
mov     edi, ebx
bswap   edi
xor     edi, [3*4 + esi]
mov     [3*4 + 0*16 + esp], edi
vaesenc xmm2, xmm2, oword [1*16 + esi]
vaesenc xmm2, xmm2, oword [2*16 + esi]
vaesenc xmm2, xmm2, oword [3*16 + esi]
vaesenc xmm2, xmm2, oword [4*16 + esi]
vaesenc xmm2, xmm2, oword [5*16 + esi]
vaesenc xmm2, xmm2, oword [6*16 + esi]
vaesenc xmm2, xmm2, oword [7*16 + esi]
vaesenc xmm2, xmm2, oword [8*16 + esi]
vaesenc xmm2, xmm2, oword [9*16 + esi]
vmovdqu xmm3, oword [10*16 + esi]
cmp dword [244+esi], 10
je  .Lmasm_anon_10
vaesenc xmm2, xmm2, oword [10*16 + esi]
vaesenc xmm2, xmm2, oword [11*16 + esi]
vmovdqu xmm3, oword [12*16 + esi]
cmp dword [244+esi], 12
je  .Lmasm_anon_10
vaesenc xmm2, xmm2, oword [12*16 + esi]
vaesenc xmm2, xmm2, oword [13*16 + esi]
vmovdqu xmm3, oword [14*16 + esi]
.Lmasm_anon_10:
vaesenclast xmm2, xmm2, xmm3
vpxor   xmm2, xmm2, oword [ecx]
vmovdqu oword [eax], xmm2
lea eax, [16+eax]
lea ecx, [16+ecx]
jmp LDecDataSingles
LDecDataTail:
cmp dword [ebp + 5*4 + 3*4], 0
je  LDecDataEnd
vmovdqa xmm2, oword [0*16 + esp]
inc ebx
vaesenc xmm2, xmm2, oword [1*16 + esi]
vaesenc xmm2, xmm2, oword [2*16 + esi]
vaesenc xmm2, xmm2, oword [3*16 + esi]
vaesenc xmm2, xmm2, oword [4*16 + esi]
vaesenc xmm2, xmm2, oword [5*16 + esi]
vaesenc xmm2, xmm2, oword [6*16 + esi]
vaesenc xmm2, xmm2, oword [7*16 + esi]
vaesenc xmm2, xmm2, oword [8*16 + esi]
vaesenc xmm2, xmm2, oword [9*16 + esi]
vmovdqu xmm3, oword [10*16 + esi]
cmp dword [244+esi], 10
je  .Lmasm_anon_11
vaesenc xmm2, xmm2, oword [10*16 + esi]
vaesenc xmm2, xmm2, oword [11*16 + esi]
vmovdqu xmm3, oword [12*16 + esi]
cmp dword [244+esi], 12
je  .Lmasm_anon_11
vaesenc xmm2, xmm2, oword [12*16 + esi]
vaesenc xmm2, xmm2, oword [13*16 + esi]
vmovdqu xmm3, oword [14*16 + esi]
.Lmasm_anon_11:
vaesenclast xmm7, xmm2, xmm3
xor esi, esi
mov edi, edx
.Lmasm_anon_12:
cmp dword [ebp + 5*4 + 3*4], esi
je  .Lmasm_anon_13
mov dl, byte [ecx + esi]
mov byte [esp + esi], dl
inc esi
jmp .Lmasm_anon_12
.Lmasm_anon_13:
cmp esi, 16
je  .Lmasm_anon_14
mov byte [esp + esi], 0
inc esi
jmp .Lmasm_anon_13
.Lmasm_anon_14:
mov edx, edi
vmovdqa xmm2, oword [esp]
vpshufb xmm2, xmm2, oword [Lbswap_mask]
vpxor   xmm2, xmm2, oword [16*16 + 1*16 + edx]
vmovdqu xmm1, oword [edx]
vpclmulqdq  xmm6, xmm1, xmm2, 0h
vpclmulqdq  xmm5, xmm1, xmm2, 011h
vpshufd     xmm3, xmm1, 78
vpshufd     xmm4, xmm2, 78
vpxor       xmm3, xmm3, xmm1
vpxor       xmm4, xmm4, xmm2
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
vpxor       xmm2, xmm6, xmm5
vmovdqu oword [16*16 + 1*16 + edx], xmm2
vpxor   xmm7, xmm7, oword [esp]
vmovdqa oword [esp], xmm7
xor     esi, esi
mov edi, edx
.Lmasm_anon_15:
cmp dword [ebp + 5*4 + 3*4], esi
je  .Lmasm_anon_16
mov dl, byte [esp + esi]
mov byte [eax + esi], dl
inc esi
jmp .Lmasm_anon_15
.Lmasm_anon_16:
mov edx, edi
LDecDataEnd:
bswap   ebx
mov     [16*16 + 2*16 + 3*4 + edx], ebx
mov esp, ebp
pop edi
pop esi
pop ebx
pop ebp
vzeroupper
ret
