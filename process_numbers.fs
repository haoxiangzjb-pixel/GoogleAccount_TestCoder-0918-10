// Программа на F# для обработки списка чисел и сохранения в файл со случайным именем

open System
open System.IO

// Функция для генерации случайного имени файла
let generateRandomFileName () =
    let random = new Random()
    let randomString = random.Next(10000, 99999).ToString()
    sprintf "numbers_%s.txt" randomString

// Функция для обработки списка чисел
let processNumbers (numbers: int list) =
    printfn "Исходный список: %A" numbers
    
    // Различные операции обработки
    let sum = List.sum numbers
    let average = float (List.sum numbers) / float (List.length numbers)
    let minVal = List.min numbers
    let maxVal = List.max numbers
    let sorted = List.sort numbers
    let doubled = List.map (fun x -> x * 2) numbers
    let evenNumbers = List.filter (fun x -> x % 2 = 0) numbers
    
    // Формирование результата
    let result = sprintf """Результаты обработки:
Исходный список: %A
Сумма: %d
Среднее значение: %.2f
Минимум: %d
Максимум: %d
Отсортированный список: %A
Удвоенные значения: %A
Четные числа: %A
""" numbers sum average minVal maxVal sorted doubled evenNumbers
    
    result

// Основная функция программы
[<EntryPoint>]
let main argv =
    // Исходный список чисел
    let numbers = [42; 17; 8; 93; 56; 23; 71; 14; 88; 35]
    
    // Обработка чисел
    let result = processNumbers numbers
    
    // Вывод результата в консоль
    printfn "%s" result
    
    // Генерация случайного имени файла
    let fileName = generateRandomFileName ()
    
    // Сохранение результата в файл
    File.WriteAllText(fileName, result)
    printfn "Результаты сохранены в файл: %s" fileName
    
    // Ожидание ввода перед завершением (опционально)
    printfn "\nНажмите Enter для завершения..."
    Console.ReadLine() |> ignore
    
    0
