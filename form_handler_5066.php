<?php
// form_handler.php
// Этот скрипт обрабатывает данные из HTML-формы и сохраняет их в файл.

// Указываем имя файла для сохранения данных
$dataFile = 'form_data.txt';

// Проверяем, была ли форма отправлена методом POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Получаем и очищаем данные из формы
    $name = trim($_POST['name'] ?? '');
    $email = trim($_POST['email'] ?? '');

    // Простая валидация (проверяем, что поля не пустые)
    if (!empty($name) && !empty($email)) {
        // Открываем файл для дозаписи
        $handle = fopen($dataFile, 'a');
        if ($handle) {
            // Форматируем строку для записи: "Имя, Email - дата и время"
            $logEntry = date('Y-m-d H:i:s') . " - Имя: " . $name . ", Email: " . $email . "\n";
            fwrite($handle, $logEntry);
            fclose($handle);
            echo "Данные успешно сохранены!";
        } else {
            echo "Ошибка: Не удалось открыть файл '$dataFile' для записи.";
        }
    } else {
        echo "Ошибка: Пожалуйста, заполните все поля формы.";
    }
} else {
    // Если это не POST-запрос, выводим сообщение или перенаправляем
    echo "Доступ запрещен.";
}
?>