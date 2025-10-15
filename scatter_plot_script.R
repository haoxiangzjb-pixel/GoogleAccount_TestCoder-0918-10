# Генерация случайного имени файла
random_name <- paste0(sample(c(letters, 0:9), 10, replace = TRUE), collapse = "")
output_file <- paste0("/workspace/", random_name, ".png")

# Создание случайных данных
set.seed(42)  # Для воспроизводимости
x <- rnorm(50)
y <- rnorm(50)

# Построение диаграммы рассеяния
png(output_file, width = 800, height = 600)
plot(x, y, main = "Scatter Plot", xlab = "X values", ylab = "Y values", pch = 19, col = "blue")
dev.off()

cat("Scatter plot saved to:", output_file, "\n")