# Configuración de ejemplo para definir una salida de IP pública en Terraform

# Definir una variable local para simular una IP pública
locals {
  public_ip = "203.0.113.1"  # Esta es una IP de ejemplo según RFC 5737
}

# Definir la salida para la IP pública
output "public_ip_address" {
  value = local.public_ip
  description = "Dirección IP pública del recurso"
}