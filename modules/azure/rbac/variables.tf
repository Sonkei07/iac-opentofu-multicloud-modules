variable "role_assignments" {
  description = "List of role assignments to create"
  type = list(object({
    scope        = string
    role         = string
    principal_id = string
    description  = optional(string, "")
  }))
  default = []
}

variable "custom_roles" {
  description = "Custom role definitions to create"
  type = list(object({
    name              = string
    scope             = string
    description       = string
    actions           = optional(list(string), [])
    not_actions       = optional(list(string), [])
    data_actions      = optional(list(string), [])
    not_data_actions  = optional(list(string), [])
    assignable_scopes = list(string)
  }))
  default = []
}
