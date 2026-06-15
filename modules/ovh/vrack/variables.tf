variable "create_vrack" {
  description = "Whether to create a new vRack (false to reuse existing)"
  type        = bool
  default     = false
}

variable "existing_vrack_id" {
  description = "ID of an existing vRack to attach to (used when create_vrack=false)"
  type        = string
  default     = null
}

variable "vrack_name" {
  description = "Name of the vRack to create"
  type        = string
  default     = null
}

variable "vrack_description" {
  description = "Description of the vRack"
  type        = string
  default     = "Managed by OpenTofu"
}

variable "cloud_project_id" {
  description = "OVH Cloud project ID (service_name)"
  type        = string
}

variable "private_networks" {
  description = "Private networks to create and attach to the vRack"
  type = list(object({
    name    = string
    vlan_id = number
    regions = list(string)
    subnet = optional(object({
      cidr       = string
      start      = string
      end        = string
      dhcp       = optional(bool, true)
      no_gateway = optional(bool, false)
    }))
  }))
  default = []
}
