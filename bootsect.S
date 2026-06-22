# bootsect.S 16位实模式引导扇区
# 编译：as --32 bootsect.S -o bootsect.o && ld -m elf_i386 bootsect.o --oformat=binary -o boot.bin
BOOTSEG = 0x7C0

.code16
.section .text
.global _start

# 远跳转修正CS段寄存器至0x7C0
_start:
    jmpl    $BOOTSEG, $start2

start2:
    # 初始化所有数据段寄存器，对齐0x7C0段基址
    movw    $BOOTSEG, %ax
    movw    %ax, %ds
    movw    %ax, %es
    movw    %ax, %fs
    movw    %ax, %gs

    # BIOS中断0x10 0x1301：屏幕打印字符串
    movw    $msg, %bp       # ES:BP = 字符串首地址
    movw    $0x1301, %ax    # AH=0x13(打印字符串), AL=01(带属性、光标前进)
    movw    $0x0C, %bx      # BH=0页, BL=0C(红底亮白字)
    movw    $12, %cx        # 字符串长度 "Hello World!" 共12字符
    movb    $0, %dl         # DH=行0, DL=列0
    int     $0x10

# 死循环挂起CPU
loop_halt:
    jmp     loop_halt

# 待打印字符串
msg:
    .ascii  "Hello World!"

# 填充至510字节，引导标志0xAA55位于510/511偏移
.org    510
boot_flag:
    .word   0xAA55
