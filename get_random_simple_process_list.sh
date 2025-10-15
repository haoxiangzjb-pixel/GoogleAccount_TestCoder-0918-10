#!/bin/bash

# Генерируем случайное имя файла, используя RANDOM
random_filename="simple_process_list_${RANDOM}.txt"

# Получаем список процессов (PID и имя) и сохраняем в файл
ps -eo pid,comm --no-headers | awk '{print $1","$2}' > "$random_filename"

echo "Простой список процессов (PID, Имя) сохранен в файл: $random_filename"