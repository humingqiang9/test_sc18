# Script de exemplo para demonstrar a função de histograma

# Carrega o arquivo com a função
source("histogram_function.R")

# Exemplo 1: Usando dados padrão (distribuição normal)
cat("Exemplo 1: Gerando histograma com dados normais aleatórios\n")
file1 <- generate_and_save_histogram()

# Exemplo 2: Usando dados exponenciais com diferentes parâmetros
cat("Exemplo 2: Gerando histograma com dados exponenciais\n")
file2 <- generate_and_save_histogram(data = rexp(200), bins = 25)

# Exemplo 3: Usando dados personalizados
cat("Exemplo 3: Gerando histograma com dados uniformes\n")
meus_dados <- runif(150, min = 0, max = 100)
file3 <- generate_and_save_histogram(data = meus_dados, bins = 40)

cat("Arquivos gerados:\n")
cat("- ", file1, "\n")
cat("- ", file2, "\n")
cat("- ", file3, "\n")