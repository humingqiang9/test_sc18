import strutils, random, os

# Inicializar el generador de números aleatorios
randomize()

# Definir el nombre completo
var fullName = "juan perez gomez"

# Formatear el nombre: primera letra mayúscula, resto minúsculas
var formattedName = ""
var parts = fullName.split(' ')
for i, part in parts:
  if i > 0:
    formattedName.add(" ")
  formattedName.add(toLowerAscii(part).capitalizeAscii())

# Generar un nombre de archivo aleatorio
var fileName = "nombre_" & ($rand(10000)) & ".txt"

# Guardar el nombre formateado en el archivo
writeFile(fileName, formattedName)

echo "Nombre formateado: ", formattedName
echo "Guardado en: ", fileName