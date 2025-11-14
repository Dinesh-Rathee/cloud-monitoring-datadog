terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }

  required_version = ">= 1.8.0"
}

provider "azurerm" {
  features {}
  # explicit subscription and tenant - pass these at plan/apply time
  subscription_id = var.subscription_id
  tenant_id       = var.tenant_id
}
