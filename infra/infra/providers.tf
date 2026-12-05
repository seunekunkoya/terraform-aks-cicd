# terraform {
#   required_version = ">= 1.10.0"

#   required_providers {
#     azurerm = {
#       source  = "hashicorp/azurerm"
#       version = "~> 4.0"
#     }
#   }

#   backend "azurerm" {
#     resource_group_name  = "rg-terraform-state"
#     storage_account_name = "tfstateaks12345"
#     container_name       = "tfstate"
#     key                  = "aks-dev.tfstate"

#     use_azuread_auth = true
#     use_cli          = true
#   }
# }

# provider "azurerm" {
#   features {}

#   use_cli = true
# }