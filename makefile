up:
	rojo serve

build:
	@read -p "Введите имя билда (без расширения): " name; \
	rojo build -o $$name.rbxl
