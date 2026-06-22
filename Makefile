# 目标镜像文件
IMG := linux.img
# 汇编源文件
SRC := bootsect.S
# 中间目标文件
OBJ := bootsect.o

# 默认执行：生成镜像并启动qemu
all: $(IMG) run

# 汇编生成.o文件
$(OBJ): $(SRC)
	as $< -o $@

# 链接输出纯二进制镜像
$(IMG): $(OBJ)
	ld -m elf_x86_64 -Ttext 0x0 -s --oformat binary -o $@ $<

# 运行qemu模拟器
run: $(IMG)
	qemu-system-i386 -fda $(IMG)

# 清理编译产物
clean:
	rm -f $(OBJ) $(IMG)