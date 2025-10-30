# Arquivo de variáveis do Terraform para entrada de usuário

variable "instance_name" {
  description = "Nome da instância"
  type        = string
  default     = "minha-instancia"
}

variable "instance_type" {
  description = "Tipo da instância (ex: t2.micro, t3.small)"
  type        = string
  default     = "t2.micro"
}

variable "region" {
  description = "Região da AWS"
  type        = string
  default     = "us-east-1"
}

variable "availability_zone" {
  description = "Zona de disponibilidade"
  type        = string
  default     = "us-east-1a"
}

variable "key_name" {
  description = "Nome da chave SSH para acesso à instância"
  type        = string
}