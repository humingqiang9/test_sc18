# Recurso de instancia EC2 (ejemplo)
# NOTA: Esto es solo para ilustración. Necesitarás credenciales válidas y un VPC/clave/subred configurados.
resource "aws_instance" "web_server" {
  ami           = "ami-0c55b159cbfafe1d0"  # Amazon Linux 2 AMI (us-east-1)
  instance_type = "t2.micro"

  # Asegúrate de tener una clave SSH válida y un grupo de seguridad configurado
  # key_name = "tu_clave_ssh"
  # vpc_security_group_ids = [aws_security_group.web_server_sg.id]

  tags = {
    Name = "WebServer"
  }
}

# Grupo de seguridad (ejemplo)
resource "aws_security_group" "web_server_sg" {
  name        = "web_server_sg"
  description = "Grupo de seguridad para el servidor web"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]  # Advertencia: permite SSH desde cualquier lugar
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}