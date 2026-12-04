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
global ?Stub97@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub97@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 97
    jmp SharedStub
global ?Stub98@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub98@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 98
    jmp SharedStub
global ?Stub99@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub99@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 99
    jmp SharedStub
global ?Stub100@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub100@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 100
    jmp SharedStub
global ?Stub101@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub101@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 101
    jmp SharedStub
global ?Stub102@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub102@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 102
    jmp SharedStub
global ?Stub103@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub103@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 103
    jmp SharedStub
global ?Stub104@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub104@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 104
    jmp SharedStub
global ?Stub105@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub105@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 105
    jmp SharedStub
global ?Stub106@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub106@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 106
    jmp SharedStub
global ?Stub107@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub107@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 107
    jmp SharedStub
global ?Stub108@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub108@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 108
    jmp SharedStub
global ?Stub109@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub109@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 109
    jmp SharedStub
global ?Stub110@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub110@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 110
    jmp SharedStub
global ?Stub111@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub111@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 111
    jmp SharedStub
global ?Stub112@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub112@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 112
    jmp SharedStub
global ?Stub113@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub113@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 113
    jmp SharedStub
global ?Stub114@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub114@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 114
    jmp SharedStub
global ?Stub115@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub115@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 115
    jmp SharedStub
global ?Stub116@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub116@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 116
    jmp SharedStub
global ?Stub117@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub117@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 117
    jmp SharedStub
global ?Stub118@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub118@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 118
    jmp SharedStub
global ?Stub119@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub119@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 119
    jmp SharedStub
global ?Stub120@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub120@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 120
    jmp SharedStub
global ?Stub121@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub121@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 121
    jmp SharedStub
global ?Stub122@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub122@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 122
    jmp SharedStub
global ?Stub123@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub123@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 123
    jmp SharedStub
global ?Stub124@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub124@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 124
    jmp SharedStub
global ?Stub125@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub125@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 125
    jmp SharedStub
global ?Stub126@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub126@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 126
    jmp SharedStub
global ?Stub127@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub127@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 127
    jmp SharedStub
global ?Stub128@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub128@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 128
    jmp SharedStub
global ?Stub129@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub129@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 129
    jmp SharedStub
global ?Stub130@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub130@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 130
    jmp SharedStub
global ?Stub131@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub131@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 131
    jmp SharedStub
global ?Stub132@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub132@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 132
    jmp SharedStub
global ?Stub133@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub133@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 133
    jmp SharedStub
global ?Stub134@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub134@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 134
    jmp SharedStub
global ?Stub135@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub135@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 135
    jmp SharedStub
global ?Stub136@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub136@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 136
    jmp SharedStub
global ?Stub137@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub137@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 137
    jmp SharedStub
global ?Stub138@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub138@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 138
    jmp SharedStub
global ?Stub139@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub139@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 139
    jmp SharedStub
global ?Stub140@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub140@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 140
    jmp SharedStub
global ?Stub141@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub141@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 141
    jmp SharedStub
global ?Stub142@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub142@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 142
    jmp SharedStub
global ?Stub143@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub143@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 143
    jmp SharedStub
global ?Stub144@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub144@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 144
    jmp SharedStub
global ?Stub145@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub145@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 145
    jmp SharedStub
global ?Stub146@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub146@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 146
    jmp SharedStub
global ?Stub147@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub147@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 147
    jmp SharedStub
global ?Stub148@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub148@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 148
    jmp SharedStub
global ?Stub149@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub149@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 149
    jmp SharedStub
global ?Stub150@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub150@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 150
    jmp SharedStub
global ?Stub151@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub151@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 151
    jmp SharedStub
global ?Stub152@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub152@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 152
    jmp SharedStub
global ?Stub153@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub153@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 153
    jmp SharedStub
global ?Stub154@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub154@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 154
    jmp SharedStub
global ?Stub155@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub155@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 155
    jmp SharedStub
global ?Stub156@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub156@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 156
    jmp SharedStub
global ?Stub157@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub157@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 157
    jmp SharedStub
global ?Stub158@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub158@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 158
    jmp SharedStub
global ?Stub159@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub159@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 159
    jmp SharedStub
global ?Stub160@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub160@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 160
    jmp SharedStub
global ?Stub161@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub161@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 161
    jmp SharedStub
global ?Stub162@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub162@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 162
    jmp SharedStub
global ?Stub163@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub163@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 163
    jmp SharedStub
global ?Stub164@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub164@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 164
    jmp SharedStub
global ?Stub165@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub165@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 165
    jmp SharedStub
global ?Stub166@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub166@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 166
    jmp SharedStub
global ?Stub167@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub167@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 167
    jmp SharedStub
global ?Stub168@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub168@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 168
    jmp SharedStub
global ?Stub169@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub169@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 169
    jmp SharedStub
global ?Stub170@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub170@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 170
    jmp SharedStub
global ?Stub171@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub171@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 171
    jmp SharedStub
global ?Stub172@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub172@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 172
    jmp SharedStub
global ?Stub173@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub173@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 173
    jmp SharedStub
global ?Stub174@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub174@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 174
    jmp SharedStub
global ?Stub175@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub175@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 175
    jmp SharedStub
global ?Stub176@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub176@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 176
    jmp SharedStub
global ?Stub177@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub177@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 177
    jmp SharedStub
global ?Stub178@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub178@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 178
    jmp SharedStub
global ?Stub179@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub179@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 179
    jmp SharedStub
global ?Stub180@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub180@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 180
    jmp SharedStub
global ?Stub181@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub181@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 181
    jmp SharedStub
global ?Stub182@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub182@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 182
    jmp SharedStub
global ?Stub183@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub183@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 183
    jmp SharedStub
global ?Stub184@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub184@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 184
    jmp SharedStub
global ?Stub185@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub185@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 185
    jmp SharedStub
global ?Stub186@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub186@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 186
    jmp SharedStub
global ?Stub187@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub187@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 187
    jmp SharedStub
global ?Stub188@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub188@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 188
    jmp SharedStub
global ?Stub189@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub189@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 189
    jmp SharedStub
global ?Stub190@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub190@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 190
    jmp SharedStub
global ?Stub191@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub191@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 191
    jmp SharedStub
global ?Stub192@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub192@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 192
    jmp SharedStub
global ?Stub193@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub193@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 193
    jmp SharedStub
global ?Stub194@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub194@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 194
    jmp SharedStub
global ?Stub195@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub195@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 195
    jmp SharedStub
global ?Stub196@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub196@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 196
    jmp SharedStub
global ?Stub197@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub197@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 197
    jmp SharedStub
global ?Stub198@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub198@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 198
    jmp SharedStub
global ?Stub199@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub199@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 199
    jmp SharedStub
global ?Stub200@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub200@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 200
    jmp SharedStub
global ?Stub201@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub201@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 201
    jmp SharedStub
global ?Stub202@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub202@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 202
    jmp SharedStub
global ?Stub203@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub203@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 203
    jmp SharedStub
global ?Stub204@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub204@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 204
    jmp SharedStub
global ?Stub205@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub205@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 205
    jmp SharedStub
global ?Stub206@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub206@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 206
    jmp SharedStub
global ?Stub207@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub207@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 207
    jmp SharedStub
global ?Stub208@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub208@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 208
    jmp SharedStub
global ?Stub209@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub209@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 209
    jmp SharedStub
global ?Stub210@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub210@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 210
    jmp SharedStub
global ?Stub211@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub211@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 211
    jmp SharedStub
global ?Stub212@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub212@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 212
    jmp SharedStub
global ?Stub213@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub213@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 213
    jmp SharedStub
global ?Stub214@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub214@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 214
    jmp SharedStub
global ?Stub215@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub215@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 215
    jmp SharedStub
global ?Stub216@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub216@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 216
    jmp SharedStub
global ?Stub217@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub217@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 217
    jmp SharedStub
global ?Stub218@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub218@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 218
    jmp SharedStub
global ?Stub219@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub219@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 219
    jmp SharedStub
global ?Stub220@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub220@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 220
    jmp SharedStub
global ?Stub221@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub221@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 221
    jmp SharedStub
global ?Stub222@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub222@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 222
    jmp SharedStub
global ?Stub223@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub223@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 223
    jmp SharedStub
global ?Stub224@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub224@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 224
    jmp SharedStub
global ?Stub225@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub225@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 225
    jmp SharedStub
global ?Stub226@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub226@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 226
    jmp SharedStub
global ?Stub227@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub227@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 227
    jmp SharedStub
global ?Stub228@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub228@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 228
    jmp SharedStub
global ?Stub229@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub229@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 229
    jmp SharedStub
global ?Stub230@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub230@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 230
    jmp SharedStub
global ?Stub231@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub231@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 231
    jmp SharedStub
global ?Stub232@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub232@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 232
    jmp SharedStub
global ?Stub233@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub233@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 233
    jmp SharedStub
global ?Stub234@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub234@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 234
    jmp SharedStub
global ?Stub235@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub235@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 235
    jmp SharedStub
global ?Stub236@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub236@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 236
    jmp SharedStub
global ?Stub237@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub237@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 237
    jmp SharedStub
global ?Stub238@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub238@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 238
    jmp SharedStub
global ?Stub239@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub239@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 239
    jmp SharedStub
global ?Stub240@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub240@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 240
    jmp SharedStub
global ?Stub241@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub241@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 241
    jmp SharedStub
global ?Stub242@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub242@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 242
    jmp SharedStub
global ?Stub243@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub243@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 243
    jmp SharedStub
global ?Stub244@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub244@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 244
    jmp SharedStub
global ?Stub245@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub245@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 245
    jmp SharedStub
global ?Stub246@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub246@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 246
    jmp SharedStub
global ?Stub247@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub247@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 247
    jmp SharedStub
global ?Stub248@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub248@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 248
    jmp SharedStub
global ?Stub249@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ
?Stub249@nsXPTCStubBase@@UEAA?AW4nsresult@@XZ:
    mov r11, 249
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
