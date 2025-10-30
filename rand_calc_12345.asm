; x86汇编程序：使用寄存器计算多个数的和
section .data
    ; 定义一些要相加的数字
    val1 dd 5
    val2 dd 10
    val3 dd 15
    val4 dd 20

section .bss
    output resd 1       ; 用于存储结果

section .text
    global _start

_start:
    ; 初始化寄存器
    xor eax, eax        ; 清零EAX寄存器 (EAX = 0)
    
    ; 加载第一个值
    mov ebx, [val1]     ; 将val1的值加载到EBX
    add eax, ebx        ; 将EBX加到EAX (EAX = EAX + val1)
    
    ; 加载第二个值
    mov ebx, [val2]     ; 将val2的值加载到EBX
    add eax, ebx        ; 将EBX加到EAX (EAX = EAX + val2)
    
    ; 加载第三个值
    mov ebx, [val3]     ; 将val3的值加载到EBX
    add eax, ebx        ; 将EBX加到EAX (EAX = EAX + val3)
    
    ; 加载第四个值
    mov ebx, [val4]     ; 将val4的值加载到EBX
    add eax, ebx        ; 将EBX加到EAX (EAX = EAX + val4)
    
    ; 此时EAX寄存器包含所有四个值的和 (5+10+15+20=50)
    mov [output], eax   ; 将结果存储到内存中
    
    ; 程序退出
    mov eax, 1          ; sys_exit系统调用号
    xor ebx, ebx        ; 退出状态码
    int 0x80            ; 调用内核