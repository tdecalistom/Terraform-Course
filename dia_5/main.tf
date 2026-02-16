terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "~> 4.8.0"
    }
  }
  backend "azurerm" {
      resource_group_name  = "tfstate-day04"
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

variable "environment" {  ##Esto se trabajo hoy. puede ser declarando variable = ... o el archivo terraform.tfvars (este tiene mayor prioridad)
  type = string           ## o con locals (este entrega una lista de variables con su valor y se debe declarar en donde se quiere usar)
  description = "the environment type"
  default = "staging"
}

locals {
  common_tags = {
    environment = "dev"
    lob = "banking"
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
    environment = var.environment  ## Aqui ocupamos las variables (como existe el arcgivo .tfvars, esa variable tomara prioridad)
  }                                ## si quiero cambiarla debo ocupar --var=environment=prod (por ejemplo)
}

output "storage_account_name" {
  value = azurerm_resource_group.example.name
}