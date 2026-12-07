# terraform {
#   required_version = ">= 1.9"

#   required_providers {
#     azurerm = {
#       source  = "hashicorp/azurerm"
#       version = "~> 4.0"
#     }
#   }

#   backend "azurerm" {} # values are passed at init time
# }

# provider "azurerm" {
#   features {}
#   subscription_id = var.subscription_id
#   use_oidc        = true
# }