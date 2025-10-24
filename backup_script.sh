#!/bin/bash

# Проверяем, передан ли аргумент
if [ $# -ne 1 ]; then
    echo "Использование: $0 <имя_файла_для_резервного_копирования>"
    exit 1
fi

# Получаем имя файла из аргумента
original_file="$1"

# Проверяем, существует ли файл
if [ ! -f "$original_file" ]; then
    echo "Ошибка: файл $original_file не существует"
    exit 1
fi

# Генерируем случайное имя файла для резервной копии
random_name=$(mktemp --dry-run)

# Создаем резервную копию
cp "$original_file" "$random_name"

echo "Резервная копия файла $original_file создана как $random_name"