; This Source Code Form is subject to the terms of the Mozilla Public
; License, v. 2.0. If a copy of the MPL was not distributed with this
; file, You can obtain one at http://mozilla.org/MPL/2.0/.

; Windows x64 XPTC method stubs, in NASM syntax.

bits 64
default rel

extern PrepareAndDispatch

section .text
SharedStub:
    sub rsp, 104
    mov [rsp + 88], rcx

    movsd [rsp + 64], xmm1
    movsd [rsp + 72], xmm2
    movsd [rsp + 80], xmm3

    mov [rsp + 40], rdx
    mov [rsp + 48], r8
    mov [rsp + 56], r9

    lea r9, [rsp + 64]
    mov [rsp + 32], r9
    lea r9, [rsp + 40]
    lea r8, [rsp + 144]
    mov rdx, r11
    call PrepareAndDispatch

    mov rcx, [rsp + 88]
    add rsp, 104
    ret
SharedStub_end:

global ?Stub3@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub3@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 3
    jmp SharedStub
global ?Stub4@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub4@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 4
    jmp SharedStub
global ?Stub5@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub5@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 5
    jmp SharedStub
global ?Stub6@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub6@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 6
    jmp SharedStub
global ?Stub7@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub7@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 7
    jmp SharedStub
global ?Stub8@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub8@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 8
    jmp SharedStub
global ?Stub9@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub9@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 9
    jmp SharedStub
global ?Stub10@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub10@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 10
    jmp SharedStub
global ?Stub11@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub11@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 11
    jmp SharedStub
global ?Stub12@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub12@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 12
    jmp SharedStub
global ?Stub13@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub13@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 13
    jmp SharedStub
global ?Stub14@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub14@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 14
    jmp SharedStub
global ?Stub15@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub15@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 15
    jmp SharedStub
global ?Stub16@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub16@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 16
    jmp SharedStub
global ?Stub17@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub17@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 17
    jmp SharedStub
global ?Stub18@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub18@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 18
    jmp SharedStub
global ?Stub19@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub19@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 19
    jmp SharedStub
global ?Stub20@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub20@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 20
    jmp SharedStub
global ?Stub21@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub21@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 21
    jmp SharedStub
global ?Stub22@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub22@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 22
    jmp SharedStub
global ?Stub23@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub23@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 23
    jmp SharedStub
global ?Stub24@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub24@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 24
    jmp SharedStub
global ?Stub25@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub25@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 25
    jmp SharedStub
global ?Stub26@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub26@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 26
    jmp SharedStub
global ?Stub27@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub27@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 27
    jmp SharedStub
global ?Stub28@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub28@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 28
    jmp SharedStub
global ?Stub29@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub29@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 29
    jmp SharedStub
global ?Stub30@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub30@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 30
    jmp SharedStub
global ?Stub31@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub31@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 31
    jmp SharedStub
global ?Stub32@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub32@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 32
    jmp SharedStub
global ?Stub33@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub33@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 33
    jmp SharedStub
global ?Stub34@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub34@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 34
    jmp SharedStub
global ?Stub35@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub35@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 35
    jmp SharedStub
global ?Stub36@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub36@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 36
    jmp SharedStub
global ?Stub37@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub37@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 37
    jmp SharedStub
global ?Stub38@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub38@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 38
    jmp SharedStub
global ?Stub39@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub39@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 39
    jmp SharedStub
global ?Stub40@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub40@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 40
    jmp SharedStub
global ?Stub41@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub41@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 41
    jmp SharedStub
global ?Stub42@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub42@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 42
    jmp SharedStub
global ?Stub43@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub43@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 43
    jmp SharedStub
global ?Stub44@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub44@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 44
    jmp SharedStub
global ?Stub45@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub45@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 45
    jmp SharedStub
global ?Stub46@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub46@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 46
    jmp SharedStub
global ?Stub47@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub47@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 47
    jmp SharedStub
global ?Stub48@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub48@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 48
    jmp SharedStub
global ?Stub49@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub49@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 49
    jmp SharedStub
global ?Stub50@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub50@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 50
    jmp SharedStub
global ?Stub51@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub51@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 51
    jmp SharedStub
global ?Stub52@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub52@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 52
    jmp SharedStub
global ?Stub53@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub53@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 53
    jmp SharedStub
global ?Stub54@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub54@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 54
    jmp SharedStub
global ?Stub55@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub55@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 55
    jmp SharedStub
global ?Stub56@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub56@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 56
    jmp SharedStub
global ?Stub57@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub57@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 57
    jmp SharedStub
global ?Stub58@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub58@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 58
    jmp SharedStub
global ?Stub59@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub59@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 59
    jmp SharedStub
global ?Stub60@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub60@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 60
    jmp SharedStub
global ?Stub61@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub61@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 61
    jmp SharedStub
global ?Stub62@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub62@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 62
    jmp SharedStub
global ?Stub63@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub63@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 63
    jmp SharedStub
global ?Stub64@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub64@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 64
    jmp SharedStub
global ?Stub65@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub65@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 65
    jmp SharedStub
global ?Stub66@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub66@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 66
    jmp SharedStub
global ?Stub67@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub67@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 67
    jmp SharedStub
global ?Stub68@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub68@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 68
    jmp SharedStub
global ?Stub69@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub69@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 69
    jmp SharedStub
global ?Stub70@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub70@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 70
    jmp SharedStub
global ?Stub71@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub71@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 71
    jmp SharedStub
global ?Stub72@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub72@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 72
    jmp SharedStub
global ?Stub73@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub73@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 73
    jmp SharedStub
global ?Stub74@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub74@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 74
    jmp SharedStub
global ?Stub75@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub75@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 75
    jmp SharedStub
global ?Stub76@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub76@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 76
    jmp SharedStub
global ?Stub77@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub77@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 77
    jmp SharedStub
global ?Stub78@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub78@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 78
    jmp SharedStub
global ?Stub79@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub79@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 79
    jmp SharedStub
global ?Stub80@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub80@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 80
    jmp SharedStub
global ?Stub81@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub81@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 81
    jmp SharedStub
global ?Stub82@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub82@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 82
    jmp SharedStub
global ?Stub83@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub83@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 83
    jmp SharedStub
global ?Stub84@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub84@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 84
    jmp SharedStub
global ?Stub85@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub85@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 85
    jmp SharedStub
global ?Stub86@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub86@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 86
    jmp SharedStub
global ?Stub87@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub87@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 87
    jmp SharedStub
global ?Stub88@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub88@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 88
    jmp SharedStub
global ?Stub89@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub89@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 89
    jmp SharedStub
global ?Stub90@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub90@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 90
    jmp SharedStub
global ?Stub91@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub91@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 91
    jmp SharedStub
global ?Stub92@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub92@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 92
    jmp SharedStub
global ?Stub93@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub93@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 93
    jmp SharedStub
global ?Stub94@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub94@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 94
    jmp SharedStub
global ?Stub95@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub95@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 95
    jmp SharedStub
global ?Stub96@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub96@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 96
    jmp SharedStub

section .xdata rdata align=4
SharedStub_unwind:
    ; Version 1, 4-byte prologue, one UWOP_ALLOC_SMALL for 104 bytes.
    db 1, 4, 1, 0
    db 4, 0xC2
    dw 0

section .pdata rdata align=4
    dd SharedStub wrt ..imagebase
    dd SharedStub_end wrt ..imagebase
    dd SharedStub_unwind wrt ..imagebase
