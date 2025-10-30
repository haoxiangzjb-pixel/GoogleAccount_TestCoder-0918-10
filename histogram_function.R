# Função para gerar um histograma e salvar em um arquivo com nome aleatório
generate_histogram <- function(data, bins = 30, output_dir = ".") {
  # Carregar a biblioteca gráfica se necessário
  if (!require(ggplot2)) {
    install.packages("ggplot2")
    library(ggplot2)
  }
  
  # Gerar um nome de arquivo aleatório
  random_name <- paste0(sample(c(letters, 0:9), 10, replace = TRUE), collapse = "")
  output_file <- file.path(output_dir, paste0(random_name, ".png"))
  
  # Criar o histograma
  p <- ggplot(data.frame(x = data), aes(x = x)) +
    geom_histogram(bins = bins, fill = "lightblue", color = "black") +
    labs(title = "Histograma", x = "Valores", y = "Frequência") +
    theme_minimal()
  
  # Salvar o gráfico
  ggsave(output_file, plot = p, width = 8, height = 6)
  
  cat("Histograma salvo em:", output_file, "\n")
  return(output_file)
}

# Exemplo de uso:
# dados <- rnorm(1000)  # Gerar dados de exemplo
# generate_histogram(dados)