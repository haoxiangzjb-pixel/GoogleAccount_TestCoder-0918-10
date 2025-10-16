# Создание случайных данных для диаграммы рассеяния
set.seed(42)  # Для воспроизводимости
x <- rnorm(100)
y <- rnorm(100)

# Создание случайного имени файла
random_name <- paste0(sample(c(letters, LETTERS, 0:9), 10, replace = TRUE), collapse = "")
plot_filename <- paste0("/workspace/", random_name, ".png")

# Создание диаграммы рассеяния
png(filename = plot_filename, width = 800, height = 600)
plot(x, y, main = "Scatter Plot", xlab = "X values", ylab = "Y values", pch = 19, col = "blue")
abline(lm(y ~ x), col = "red")  # Добавление линии регрессии
dev.off()

cat("Plot saved to:", plot_filename, "\n")