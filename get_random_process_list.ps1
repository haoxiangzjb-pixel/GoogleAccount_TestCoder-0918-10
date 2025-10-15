# Получаем список процессов
$processes = Get-Process

# Генерируем случайное имя файла
$randomFileName = "process_list_" + (Get-Random -Maximum 10000) + ".csv"

# Экспортируем список процессов в файл CSV
$processes | Export-Csv -Path $randomFileName -NoTypeInformation

Write-Output "Список процессов сохранен в файл: $randomFileName"