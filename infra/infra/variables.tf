variable "subscription_id" {
  type = string
}

variable "location" {
  type    = string
  default = "switzerlandnorth"
  //default = "westeurope"
  //switzerlandnorth,germanywestcentral,norwayeast,westus3,jioindiawest,swedencentral
}

variable "prefix" {
  type        = string
  description = "Short name used as prefix for all resources"
  default     = "javaaks"
}

variable "node_count_min" {
  type    = number
  default = 1
}

variable "node_count_max" {
  type    = number
  default = 3
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "rg" {
  description = "resource group name"
  type        = string
  default     = "rg-tfstate"
}