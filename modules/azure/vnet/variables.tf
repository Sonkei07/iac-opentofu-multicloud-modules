variable "vnet_name" {
  description = "Name of the Virtual Network. Convention: <project>-<env>-vnet-<name>"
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

variable "address_space" {
  description = "Address space for the VNet"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "dns_servers" {
  description = "Custom DNS servers (leave empty for Azure default)"
  type        = list(string)
  default     = []
}

variable "subnets" {
  description = "Subnets to create within the VNet"
  type = list(object({
    name       = string
    cidr       = string
    create_nsg = optional(bool, true)
    delegation = optional(object({
      name    = string
      service = string
      actions = list(string)
    }))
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
