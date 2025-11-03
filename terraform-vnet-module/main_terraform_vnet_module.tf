# Main Terraform configuration to use the VNet module

terraform {
  required_version = ">= 1.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
}

provider "azurerm" {
  features {}
}

# Example usage of the VNet module
module "virtual_network" {
  source              = "./"  # Since we're in the same directory for this example
  vnet_name           = "example-vnet"
  address_space       = ["10.0.0.0/16"]
  resource_group_name = "example-rg"
  location            = "East US"

  subnets = [
    {
      name           = "subnet1"
      address_prefix = "10.0.1.0/24"
    },
    {
      name           = "subnet2"
      address_prefix = "10.0.2.0/24"
    }
  ]

  tags = {
    Environment = "dev"
    Project     = "example"
  }
}

# Data source to get the created VNet
data "azurerm_virtual_network" "example" {
  name                = module.virtual_network.vnet_name
  resource_group_name = "example-rg"
}