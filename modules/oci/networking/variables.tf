variable "compartment_id" {
  description = "OCID of the compartment"
  type        = string
}

variable "vcn_name" {
  description = "Display name of the VCN"
  type        = string
}

variable "cidr_blocks" {
  description = "List of CIDR blocks for the VCN"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "dns_label" {
  description = "DNS label for the VCN (lowercase, no hyphens)"
  type        = string
  default     = null
}

variable "create_internet_gateway" {
  description = "Whether to create an Internet Gateway"
  type        = bool
  default     = false
}

variable "create_nat_gateway" {
  description = "Whether to create a NAT Gateway (for private subnet egress)"
  type        = bool
  default     = true
}

variable "create_service_gateway" {
  description = "Whether to create a Service Gateway (for OCI services access)"
  type        = bool
  default     = true
}

variable "service_gateway_service_id" {
  description = "Service OCID for the Service Gateway (all-<region>-services-in-oracle-services-network)"
  type        = string
  default     = null
}

variable "public_subnets" {
  description = "List of public subnets to create"
  type = list(object({
    name      = string
    cidr      = string
    dns_label = optional(string)
  }))
  default = []
}

variable "private_subnets" {
  description = "List of private subnets to create"
  type = list(object({
    name      = string
    cidr      = string
    dns_label = optional(string)
  }))
  default = []
}

variable "private_ingress_rules" {
  description = "Ingress rules for private security list"
  type = list(object({
    protocol = string
    source   = string
    port     = optional(number)
  }))
  default = []
}

variable "freeform_tags" {
  description = "Freeform tags. Must include: environment, owner, project"
  type        = map(string)
  default     = {}
  validation {
    condition     = contains(keys(var.freeform_tags), "environment") && contains(keys(var.freeform_tags), "owner") && contains(keys(var.freeform_tags), "project")
    error_message = "freeform_tags must contain: environment, owner, project."
  }
}
