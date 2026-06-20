# Compilador e flags
CC = gcc
CFLAGS = -Wall -Wextra -I./helpers -I./src

# Diretórios
SRC_DIR = src
HELPERS_DIR = helpers
BUILD_DIR = build

# Nome do executável final
TARGET = $(BUILD_DIR)/slp

# Encontra todos os arquivos .c nas pastas src (incluindo subpastas) e helpers
SOURCES = $(shell find $(SRC_DIR) $(HELPERS_DIR) -name '*.c')

# Gera os caminhos dos arquivos objeto (.o) correspondentes dentro da pasta build
OBJECTS = $(SOURCES:%.c=$(BUILD_DIR)/%.o)

# Regra padrão (executada ao digitar apenas 'make')
all: build

# Regra 'build' explicitamente adicionada (executada ao digitar 'make build')
build: $(TARGET)

# Regra para linkar os objetos e gerar o executável
$(TARGET): $(OBJECTS)
	@mkdir -p $(dir $@)
	$(CC) $(OBJECTS) -o $@

# Regra para compilar cada arquivo .c em um arquivo .o
$(BUILD_DIR)/%.o: %.c
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) -c $< -o $@

# Regra para limpar os arquivos compilados (rode 'make clean')
clean:
	rm -rf $(BUILD_DIR)

# Declaração de targets falsos (não representam ficheiros físicos no disco)
.PHONY: all build clean
