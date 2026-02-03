terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
    }

    azapi = {
      source  = "azure/azapi"
    }
  }
}


provider "azurerm" {
  subscription_id = "0be627c9-0dcb-440d-aaf7-6313eac13b7c"
  features {
  }
}

provider "azapi" {
  subscription_id = "0be627c9-0dcb-440d-aaf7-6313eac13b7c"
}