import std/[strutils, random, os]

proc formatName(first: string, middle: string, last: string): string =
  ## Formatea un nombre completo con la primera letra de cada parte en mayúscula
  var parts = @[]
  
  if first.len > 0:
    parts.add(first[0].toUpperAscii() & first[1..^1])
  
  if middle.len > 0:
    parts.add(middle[0].toUpperAscii() & middle[1..^1])
  
  if last.len > 0:
    parts.add(last[0].toUpperAscii() & last[1..^1])
  
  return parts.join(" ")

proc generateRandomFilename(): string =
  ## Genera un nombre de archivo aleatorio con extensión .txt
  let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
  var filename = ""
  
  for i in 1..10:
    filename.add(chars[rand(chars.len - 1)])
  
  return filename & ".txt"

proc main() =
  echo "=== Formateador de Nombres ==="
  
  # Solicitar entrada del usuario
  echo "Ingresa el nombre:"
  let firstName = readLine(stdin)
  
  echo "Ingresa el apellido paterno:"
  let lastName = readLine(stdin)
  
  echo "Ingresa el apellido materno (opcional):"
  let middleName = readLine(stdin)
  
  # Formatear el nombre completo
  let formattedName = formatName(firstName, middleName, lastName)
  echo "\nNombre formateado: $1" % [formattedName]
  
  # Generar nombre de archivo aleatorio
  let filename = generateRandomFilename()
  echo "Guardando en archivo: $1" % [filename]
  
  # Guardar en archivo
  try:
    writeFile(filename, formattedName)
    echo "✓ Archivo guardado exitosamente!"
    
    # Verificar contenido
    let content = readFile(filename)
    echo "Contenido del archivo: $1" % [content]
    
  except IOError as e:
    echo "✗ Error al guardar archivo: $1" % [$e.msg]

# Ejecutar el programa
main()