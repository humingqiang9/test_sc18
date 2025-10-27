# 编译和清理目标的Makefile

# 定义变量
CC = gcc
CFLAGS = -Wall -g
SRCDIR = src
OBJDIR = obj
BINDIR = bin

# 查找所有C源文件
SOURCES = $(wildcard $(SRCDIR)/*.c)
# 生成对应的目标文件
OBJECTS = $(SOURCES:$(SRCDIR)/%.c=$(OBJDIR)/%.o)
# 生成可执行文件名（基于源文件名）
TARGETS = $(SOURCES:$(SRCDIR)/%.c=$(BINDIR)/%)

# 默认目标：编译所有程序
all: $(TARGETS)

# 创建必要的目录
$(OBJDIR) $(BINDIR):
	mkdir -p $@

# 编译可执行文件
$(BINDIR)/%: $(OBJDIR)/%.o | $(OBJDIR) $(BINDIR)
	$(CC) $(CFLAGS) $< -o $@

# 编译目标文件
$(OBJDIR)/%.o: $(SRCDIR)/%.c | $(OBJDIR)
	$(CC) $(CFLAGS) -c $< -o $@

# 清理编译生成的文件
clean:
	rm -rf $(OBJDIR) $(BINDIR)

# 重新编译
rebuild: clean all

# 显示帮助信息
help:
	@echo "可用目标:"
	@echo "  all     - 编译所有程序 (默认)"
	@echo "  clean   - 清理编译生成的文件"
	@echo "  rebuild - 重新编译所有程序"
	@echo "  help    - 显示此帮助信息"

.PHONY: all clean rebuild help