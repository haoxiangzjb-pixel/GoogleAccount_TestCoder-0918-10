import java.io.File
import java.util.UUID

/**
 * Фильтрует список строк по заданному предикату и сохраняет результат в файл со случайным именем.
 *
 * @param strings Список строк для фильтрации
 * @param predicate Предикат для фильтрации строк
 * @param directory Директория для сохранения файла (по умолчанию текущая)
 * @return Путь к созданному файлу
 */
fun filterStringsAndSaveToFile(
    strings: List<String>,
    predicate: (String) -> Boolean,
    directory: String = "."
): String {
    // Фильтруем список строк
    val filteredList = strings.filter(predicate)
    
    // Генерируем случайное имя файла с использованием UUID
    val randomFileName = "filtered_${UUID.randomUUID()}.txt"
    val filePath = File(directory, randomFileName).absolutePath
    
    // Записываем отфильтрованные строки в файл
    File(filePath).writeText(filteredList.joinToString("\n"))
    
    println("Файл сохранен: $filePath")
    println("Отфильтровано строк: ${filteredList.size}")
    
    return filePath
}

fun main() {
    // Пример использования
    val sampleStrings = listOf(
        "яблоко",
        "груша",
        "апельсин",
        "банан",
        "виноград",
        "арбуз",
        "дыня"
    )
    
    // Фильтруем строки, содержащие букву "а"
    val resultFile = filterStringsAndSaveToFile(
        strings = sampleStrings,
        predicate = { it.contains('а', ignoreCase = true) }
    )
    
    println("\nСодержимое файла:")
    File(resultFile).readLines().forEach { println(it) }
}
