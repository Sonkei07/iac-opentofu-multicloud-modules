variable "tenancy_id" {
  description = "OCID of the tenancy (root compartment)"
  type        = string
}

variable "parent_compartment_id" {
  description = "OCID of the parent compartment"
  type        = string
}

variable "create_compartment" {
  description = "Whether to create a new compartment"
  type        = bool
  default     = true
}

variable "compartment_name" {
  description = "Name of the compartment to create"
  type        = string
  default     = null
}

variable "compartment_description" {
  description = "Description of the compartment"
  type        = string
  default     = "Managed by OpenTofu"
}

variable "groups" {
  description = "IAM groups to create"
  type = list(object({
    name        = string
    description = string
  }))
  default = []
}

variable "policies" {
  description = "IAM policies to create"
  type = list(object({
    name        = string
    description = string
    statements  = list(string)
  }))
  default = []
}

variable "dynamic_groups" {
  description = "Dynamic groups to create"
  type = list(object({
    name          = string
    description   = string
    matching_rule = string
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
