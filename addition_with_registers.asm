; x86汇编程序：使用寄存器计算和
section .data
    msg db 'Calculation completed', 0xA
    msg_len equ $ - msg

section .bss

section .text
    global _start

_start:
    ; 使用不同的寄存器进行加法运算
    mov eax, 15         ; 将第一个数放入EAX寄存器
    mov ebx, 25         ; 将第二个数放入EBX寄存器
    add eax, ebx        ; 将EBX的值加到EAX中 (EAX = EAX + EBX)
    
    ; 结果现在存储在EAX寄存器中
    mov ecx, eax        ; 将结果复制到ECX寄存器
    
    ; 可选：将结果存储到内存中
    push eax            ; 将结果压入栈中保存
    
    ; 程序正常退出
    mov eax, 1          ; sys_exit系统调用号
    xor ebx, ebx        ; 退出状态码为0
    int 0x80            ; 调用内核