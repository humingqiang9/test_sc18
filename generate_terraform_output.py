import random
import string
import os

# Simular la IP pública desde la configuración de Terraform
public_ip = "203.0.113.1"  # Esta es la IP definida en nuestro archivo main.tf

# Generar un nombre de archivo aleatorio
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.txt'
filepath = os.path.join('/workspace', random_filename)

# Guardar la IP en el archivo
with open(filepath, 'w') as f:
    f.write(public_ip)

print(f"La IP pública {public_ip} ha sido guardada en el archivo {random_filename}")
print(f"Archivo generado: {random_filename}")