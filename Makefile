MAIN := src/main.typ
SOLUTIONS := src/solutions.typ
OUT_DIR := dist
OUTPUT := $(OUT_DIR)/Математический анализ I семестр — Билеты и план подготовки.pdf
OUTPUT_SOLUTIONS := $(OUT_DIR)/Математический анализ I семестр — Решённые задачи.pdf

.PHONY: all build solutions watch clean

all: build solutions

build:
	@mkdir -p "$(OUT_DIR)"
	typst compile "$(MAIN)" "$(OUTPUT)"
	@echo "Собран файл: $(OUTPUT)"

solutions:
	@mkdir -p "$(OUT_DIR)"
	typst compile --root . "$(SOLUTIONS)" "$(OUTPUT_SOLUTIONS)"
	@echo "Собран файл: $(OUTPUT_SOLUTIONS)"

watch:
	@mkdir -p "$(OUT_DIR)"
	typst watch "$(MAIN)" "$(OUTPUT)"

clean:
	rm -rf "$(OUT_DIR)"
