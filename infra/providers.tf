terraform {
  required_version = ">= 1.7.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
    azapi = {
      source = "azure/azapi"
    }
  }

  # Al no declarar un bloque 'backend', Terraform asume por defecto el "local"
  backend "local" {
    path = "terraform.tfstate"
  }
}

provider "azapi" {}

provider "azurerm" {
  features {
    resource_group {
      # Esto permite borrar el RG aunque Azure haya creado alertas automáticas
      prevent_deletion_if_contains_resources = false
    }
  }
}
