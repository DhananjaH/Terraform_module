
terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.35.0"
    }
  }
}

provider "azurerm" {
  # Configuration options
  subscription_id = "007b6c5d-f78b-4f1e-9e29-62e35491b0e9"
  client_id       = "28306c82-3fe0-49b3-acce-54fc19d9ad75"
  client_secret   = "VGU8Q~UGkTZswIJvmKueedB.BDQhsp.adapb9dbg"
  tenant_id       = "d906250c-b1ba-49ce-8ff5-f8a8cd61723d"
  features {}
}

