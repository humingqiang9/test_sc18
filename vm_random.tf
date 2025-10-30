# Terraform configuration for a virtual machine

terraform {
  required_providers {
    # Example provider - in real usage you would specify your cloud provider
    # like aws, azurerm, google, etc.
  }
}

# Virtual Machine resource block
resource "null_resource" "virtual_machine" {
  # This is a placeholder resource since we don't have a specific provider configured
  # In a real scenario, this would be something like:
  # resource "aws_instance" "vm" {
  #   ami           = "ami-0c55b159cbfafe1d0"  # Amazon Linux
  #   instance_type = "t2.micro"
  # 
  #   tags = {
  #     Name = "example-instance"
  #   }
  # }

  triggers = {
    # This ensures the resource is recreated each time
    creation_time = "${timestamp()}"
  }

  # Provisioner to simulate VM creation
  provisioner "local-exec" {
    command = "echo 'Creating virtual machine...'"
  }
}

# Output to display VM information
output "vm_status" {
  value = "Virtual machine resource created"
  description = "Status of the VM creation"
}