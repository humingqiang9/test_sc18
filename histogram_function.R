# Função em R que gera um histograma e salva em um arquivo com nome aleatório
generate_and_save_histogram <- function(data = NULL, n = 100, bins = 30, output_dir = ".") {
  # Carrega o pacote ggplot2 se estiver disponível, senão usa o histograma base do R
  if (!require(ggplot2)) {
    # Se ggplot2 não estiver disponível, usa o histograma base
    if (is.null(data)) {
      data <- rnorm(n)  # Gera dados normais aleatórios se não forem fornecidos
    }
    
    # Cria o histograma
    hist_plot <- hist(data, 
                      breaks = bins, 
                      main = "Histograma Gerado", 
                      xlab = "Valores", 
                      ylab = "Frequência", 
                      col = "lightblue", 
                      border = "black")
    
    # Gera um nome de arquivo aleatório
    random_name <- paste0("histogram_", sample(10000:99999, 1), ".png")
    file_path <- file.path(output_dir, random_name)
    
    # Salva o histograma em um arquivo PNG
    png(file_path, width = 800, height = 600)
    hist(data, 
         breaks = bins, 
         main = "Histograma Gerado", 
         xlab = "Valores", 
         ylab = "Frequência", 
         col = "lightblue", 
         border = "black")
    dev.off()
    
    cat("Histograma salvo em:", file_path, "\n")
    return(file_path)
  } else {
    # Se ggplot2 estiver disponível, usa ele para criar um histograma mais elegante
    if (is.null(data)) {
      data <- rnorm(n)  # Gera dados normais aleatórios se não forem fornecidos
    }
    
    # Cria um dataframe com os dados
    df <- data.frame(values = data)
    
    # Cria o histograma com ggplot2
    p <- ggplot(df, aes(x = values)) +
         geom_histogram(bins = bins, fill = "lightblue", color = "black", alpha = 0.7) +
         labs(title = "Histograma Gerado", 
              x = "Valores", 
              y = "Frequência") +
         theme_minimal()
    
    # Gera um nome de arquivo aleatório
    random_name <- paste0("histogram_", sample(10000:99999, 1), ".png")
    file_path <- file.path(output_dir, random_name)
    
    # Salva o histograma em um arquivo PNG
    ggsave(file_path, plot = p, width = 10, height = 7, dpi = 300)
    
    cat("Histograma salvo em:", file_path, "\n")
    return(file_path)
  }
}

# Exemplo de uso:
# generate_and_save_histogram()
# generate_and_save_histogram(data = rexp(200), bins = 25)