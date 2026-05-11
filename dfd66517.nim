# Процедура для вывода таблицы умножения на Nim

proc printMultiplicationTable*(max: int = 10) =
  ## Выводит таблицу умножения от 1 до max
  ## По умолчанию max = 10
  
  # Заголовок таблицы
  echo "Таблица умножения от 1 до ", max
  echo ""
  
  # Вывод таблицы
  for i in 1..max:
    for j in 1..max:
      stdout.write(i * j)
      if j < max:
        stdout.write("\t")
    echo ""

# Запуск процедуры при непосредственном выполнении файла
when isMainModule:
  printMultiplicationTable()
