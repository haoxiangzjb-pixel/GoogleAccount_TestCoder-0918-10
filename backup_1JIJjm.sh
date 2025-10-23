#!/bin/bash

# Функция для создания резервной копии файла
create_backup() {
    if [ $# -lt 1 ] || [ $# -gt 2 ]; then
        echo "Использование: $0 <имя_файла> [путь_для_резервной_копии]"
        exit 1
    fi

    source_file="$1"
    backup_dir="${2:-.}"  # по умолчанию текущая директория

    # Проверяем, существует ли файл
    if [ ! -f "$source_file" ]; then
        echo "Ошибка: файл $source_file не существует"
        exit 1
    fi

    # Проверяем, существует ли директория для резервной копии
    if [ ! -d "$backup_dir" ]; then
        echo "Ошибка: директория $backup_dir не существует"
        exit 1
    fi

    # Получаем имя файла без пути
    filename=$(basename "$source_file")
    
    # Создаем имя для резервной копии с добавлением даты и времени
    backup_name="${backup_dir}/${filename}.backup.$(date +%Y%m%d_%H%M%S)"

    # Копируем файл
    cp "$source_file" "$backup_name"

    echo "Резервная копия файла создана: $backup_name"
}

# Вызов функции с переданными аргументами
create_backup "$@"