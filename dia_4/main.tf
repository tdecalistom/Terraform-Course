terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "~> 4.8.0"
    }
  }
  backend "azurerm" {                             ##Esto se trabajo hoy. Se guarda el tfstate file como respaldo en una Storage Account
      resource_group_name  = "tfstate-day04"      ##Se debe ocupar esta nomenclatura e integrar dentro de la funcion terraform
      storage_account_name = "day0414025"
      container_name       = "tfstate"
      key                  = "demo.terraform.tfstate"
  }
  required_version = ">= 1.9.0"
}

provider "azurerm" {
  features {
      } 
}

resource "azurerm_resource_group" "example" {
  name     = "rg-tf"
  location = "East US 2"
}

resource "azurerm_storage_account" "example" {
  name                     = "techtutorial2026"
  resource_group_name      = azurerm_resource_group.example.name
  location                 = azurerm_resource_group.example.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = {
    environment = "staging"
  }
}