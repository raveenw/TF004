terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
}

# This is the part you are missing!
provider "azurerm" {
  features {} 
}

resource "azurerm_resource_group" "lab" {
  name     = "tf-exam-prep-rg"
  location = var.location # Points to the variable
}

resource "azurerm_virtual_network" "vnet" {
  name                = "sre-vnet"
  location            = azurerm_resource_group.lab.location
  resource_group_name = azurerm_resource_group.lab.name
  address_space       = var.vnet_address_space # Points to the list variable
}

resource "azurerm_subnet" "internal" {
  name                 = "internal-subnet"
  resource_group_name  = azurerm_resource_group.lab.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = ["10.0.2.0/24"]
}