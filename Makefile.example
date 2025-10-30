# Exemplo de Makefile com dependências entre alvos

# Variáveis
CC = gcc
CFLAGS = -Wall -g
TARGET = program
SOURCES = main.c utils.c
OBJECTS = $(SOURCES:.c=.o)

# Alvo principal depende dos objetos
$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $(TARGET)

# O arquivo main.o depende de main.c e utils.h
main.o: main.c utils.h
	$(CC) $(CFLAGS) -c main.c

# O arquivo utils.o depende de utils.c e utils.h
utils.o: utils.c utils.h
	$(CC) $(CFLAGS) -c utils.c

# Alvo para compilar tudo
all: $(TARGET)

# Alvo para limpar arquivos intermediários
clean:
	rm -f $(OBJECTS)

# Alvo para limpar tudo
distclean: clean
	rm -f $(TARGET)

# Declaração de alvos phony (não correspondem a arquivos)
.PHONY: all clean distclean