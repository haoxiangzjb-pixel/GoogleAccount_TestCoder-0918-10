# Função para gerar um histograma e salvar em um arquivo com nome aleatório
generate_histogram <- function(data = NULL, n = 100, filename_prefix = "histogram", output_dir = ".") {
  # Se não for fornecido um conjunto de dados, gera um aleatório
  if (is.null(data)) {
    data <- rnorm(n)
  }
  
  # Gera um nome de arquivo aleatório
  random_suffix <- paste(sample(c(letters, LETTERS, 0:9), 10, replace = TRUE), collapse = "")
  filename <- paste0(filename_prefix, "_", random_suffix, ".png")
  filepath <- file.path(output_dir, filename)
  
  # Salva o histograma em um arquivo PNG
  png(filepath, width = 800, height = 600)
  hist(data, main = "Histograma", xlab = "Valores", ylab = "Frequência", col = "lightblue", border = "black")
  dev.off()
  
  # Retorna o nome do arquivo gerado
  return(filepath)
}