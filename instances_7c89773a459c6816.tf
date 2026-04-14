# Lista de instancias en HCL
locals {
  instances = [
    {
      name        = "web-server-1"
      instance_type = "t3.micro"
      ami         = "ami-0c55b159cbfafe1f0"
      subnet_id   = "subnet-12345678"
    },
    {
      name        = "web-server-2"
      instance_type = "t3.small"
      ami         = "ami-0c55b159cbfafe1f0"
      subnet_id   = "subnet-87654321"
    },
    {
      name        = "db-server-1"
      instance_type = "t3.medium"
      ami         = "ami-0c55b159cbfafe1f0"
      subnet_id   = "subnet-abcdef12"
    }
  ]
}

# Ejemplo de uso con aws_instance
resource "aws_instance" "example" {
  for_each      = { for idx, inst in local.instances : inst.name => inst }
  ami           = each.value.ami
  instance_type = each.value.instance_type
  subnet_id     = each.value.subnet_id

  tags = {
    Name = each.value.name
  }
}
