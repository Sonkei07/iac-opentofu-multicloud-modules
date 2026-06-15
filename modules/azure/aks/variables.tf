variable "cluster_name" {
  description = "Name of the AKS cluster. Convention: <project>-<env>-aks-<name>"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "dns_prefix" {
  description = "DNS prefix for the cluster API server"
  type        = string
}

variable "kubernetes_version" {
  description = "Kubernetes version"
  type        = string
  default     = "1.28"
}

variable "sku_tier" {
  description = "AKS SKU tier: Free or Standard"
  type        = string
  default     = "Standard"
}

variable "subnet_id" {
  description = "Resource ID of the subnet for node pools"
  type        = string
}

variable "system_node_count" {
  description = "Number of nodes in the system node pool"
  type        = number
  default     = 2
}

variable "system_node_vm_size" {
  description = "VM size for system nodes"
  type        = string
  default     = "Standard_D2s_v3"
}

variable "os_disk_size_gb" {
  description = "OS disk size in GB for node pools"
  type        = number
  default     = 128
}

variable "enable_auto_scaling" {
  description = "Enable cluster autoscaler for the system node pool"
  type        = bool
  default     = true
}

variable "min_node_count" {
  description = "Minimum node count (autoscaling)"
  type        = number
  default     = 2
}

variable "max_node_count" {
  description = "Maximum node count (autoscaling)"
  type        = number
  default     = 5
}

variable "service_cidr" {
  description = "CIDR for Kubernetes services (must not overlap with VNet)"
  type        = string
  default     = "172.16.0.0/16"
}

variable "dns_service_ip" {
  description = "IP address for the Kubernetes DNS service (must be within service_cidr)"
  type        = string
  default     = "172.16.0.10"
}

variable "user_node_pools" {
  description = "Additional user node pools"
  type = list(object({
    name                = string
    vm_size             = string
    node_count          = number
    enable_auto_scaling = optional(bool, false)
    min_count           = optional(number, 1)
    max_count           = optional(number, 3)
    node_labels         = optional(map(string), {})
    node_taints         = optional(list(string), [])
  }))
  default = []
}

variable "tags" {
  description = "Tags to apply. Must include: environment, owner, project"
  type        = map(string)
  default     = {}
  validation {
    condition     = contains(keys(var.tags), "environment") && contains(keys(var.tags), "owner") && contains(keys(var.tags), "project")
    error_message = "tags must contain: environment, owner, project."
  }
}
