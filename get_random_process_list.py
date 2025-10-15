import psutil
import csv
import random
import string

# Генерируем случайное имя файла
# Используем случайные буквы и цифры для имени файла
random_filename = "process_list_" + ''.join(random.choices(string.ascii_letters + string.digits, k=8)) + ".csv"

# Открываем файл для записи
with open(random_filename, 'w', newline='', encoding='utf-8') as csvfile:
    # Создаем объект writer
    fieldnames = ['pid', 'name', 'username']
    writer = csv.DictWriter(csvfile, fieldnames=fieldnames)

    # Записываем заголовки
    writer.writeheader()
    # Проходим по всем процессам и записываем их в файл
    for proc in psutil.process_iter(['pid', 'name', 'username']):
        try:
            # Получаем информацию о процессе
            proc_info = proc.info
            # Записываем строку в CSV
            writer.writerow(proc_info)
        except (psutil.NoSuchProcess, psutil.AccessDenied, psutil.ZombieProcess):
            # Игнорируем процессы, к которым нет доступа или которые уже завершены
            pass

print(f"Список процессов сохранен в файл: {random_filename}")