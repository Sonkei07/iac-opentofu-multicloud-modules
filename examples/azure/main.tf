module "vnet" {
  source = "../../modules/azure/vnet"

  vnet_name           = "myproject-prod-vnet-main"
  location            = var.location
  resource_group_name = var.resource_group_name
  address_space       = ["10.1.0.0/16"]

  subnets = [
    { name = "myproject-prod-subnet-aks",    cidr = "10.1.1.0/24", create_nsg = true },
    { name = "myproject-prod-subnet-infra",  cidr = "10.1.2.0/24", create_nsg = true },
  ]

  tags = local.common_tags
}

module "aks" {
  source = "../../modules/azure/aks"

  cluster_name        = "myproject-prod-aks-main"
  location            = var.location
  resource_group_name = var.resource_group_name
  dns_prefix          = "myprojectprod"
  kubernetes_version  = "1.28"
  subnet_id           = module.vnet.subnet_ids["myproject-prod-subnet-aks"]

  system_node_count   = 2
  system_node_vm_size = "Standard_D2s_v3"
  enable_auto_scaling = true
  min_node_count      = 2
  max_node_count      = 5

  user_node_pools = [
    {
      name                = "apps"
      vm_size             = "Standard_D4s_v3"
      node_count          = 2
      enable_auto_scaling = true
      min_count           = 2
      max_count           = 10
      node_labels         = { role = "apps" }
    }
  ]

  tags = local.common_tags
}

module "rbac" {
  source = "../../modules/azure/rbac"

  role_assignments = [
    {
      scope        = module.aks.cluster_id
      role         = "Azure Kubernetes Service RBAC Admin"
      principal_id = var.admin_group_object_id
      description  = "AKS admin access for ops team"
    }
  ]
}

locals {
  common_tags = {
    environment = "prod"
    owner       = "amine.moueqqit"
    project     = "myproject"
  }
}

variable "location"              { type = string; default = "westeurope" }
variable "resource_group_name"   { type = string }
variable "admin_group_object_id" { type = string }
