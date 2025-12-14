terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.47.0"
    }
  }
}

provider "azurerm" {
  features {
    
  }
  subscription_id = "64cbd747-7075-4ddc-9008-21115f7c7eaa"
}
