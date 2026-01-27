# Función para calcular la desviación estándar y guardarla en un archivo con nombre aleatorio
calcular_y_guardar_sd <- function(datos) {
  # Calcular la desviación estándar
  sd_valor <- sd(datos)
  
  # Generar un nombre de archivo aleatorio (usando Sys.time para asegurar unicidad)
  nombre_archivo <- paste0("sd_result_", as.numeric(Sys.time()), ".txt")
  
  # Guardar el resultado en un archivo
  writeLines(paste("Desviación estándar:", sd_valor), con = nombre_archivo)
  
  # Devolver el valor de la desviación estándar y el nombre del archivo
  list(desviacion_estandar = sd_valor, archivo_guardado = nombre_archivo)
}

# Ejemplo de uso:
# datos <- c(2, 4, 6, 8, 10)
# resultado <- calcular_y_guardar_sd(datos)
# print(resultado)
