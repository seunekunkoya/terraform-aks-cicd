locals {
  # ACR names must be globally unique, lowercase and alphanumeric
  acr_name = "${var.prefix}acr${substr(md5(var.subscription_id), 0, 6)}"
}

resource "azurerm_resource_group" "aks" {
  name     = "rg-${var.prefix}"
  location = var.location
}

resource "azurerm_container_registry" "acr" {
  name                = local.acr_name
  resource_group_name = azurerm_resource_group.aks.name
  location            = azurerm_resource_group.aks.location
  sku                 = "Basic"
  admin_enabled       = false
}

# resource "azurerm_virtual_network" "aks" {
#   name                = "vnet-aks-dev"
#   location            = azurerm_resource_group.aks.location
#   resource_group_name = azurerm_resource_group.aks.name

#   address_space = ["10.0.0.0/16"]

#   tags = {
#     Environment = var.environment
#   }
# }

# resource "azurerm_subnet" "aks" {
#   name                 = "snet-aks"
#   resource_group_name  = azurerm_resource_group.aks.name
#   virtual_network_name = azurerm_virtual_network.aks.name

#   address_prefixes = ["10.0.1.0/24"]
# }

# ACR names must be globally unique, lowercase and alphanumeric


resource "azurerm_kubernetes_cluster" "aks" {
  name                = "aks-${var.prefix}"
  location            = azurerm_resource_group.aks.location
  resource_group_name = azurerm_resource_group.aks.name
  dns_prefix          = var.prefix

  oidc_issuer_enabled       = true
  workload_identity_enabled = true
  automatic_upgrade_channel = "patch"

  node_provisioning_profile {
    mode = "Manual"
  }

  default_node_pool {
    name                 = "system"
    vm_size              = "Standard_D2s_v5"
    auto_scaling_enabled = true
    min_count            = var.node_count_min
    max_count            = var.node_count_max
    os_disk_size_gb      = 64
  }

  identity {
    type = "SystemAssigned"
  }

  network_profile {
    network_plugin    = "azure"
    load_balancer_sku = "standard"
  }
}

# Let the cluster's kubelet pull images from ACR without any credentials
resource "azurerm_role_assignment" "aks_acr_pull" {
  scope                            = azurerm_container_registry.acr.id
  role_definition_name             = "AcrPull"
  principal_id                     = azurerm_kubernetes_cluster.aks.kubelet_identity[0].object_id
  skip_service_principal_aad_check = true
}