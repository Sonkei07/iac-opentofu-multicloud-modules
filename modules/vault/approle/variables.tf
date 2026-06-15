variable "approle_mount_path" {
  description = "Mount path for the AppRole auth backend"
  type        = string
  default     = "approle"
}

variable "enable_approle_backend" {
  description = "Whether to enable the AppRole backend (false if already mounted)"
  type        = bool
  default     = true
}

variable "approles" {
  description = "List of AppRole roles to create"
  type = list(object({
    name               = string
    policies           = list(string)
    token_ttl          = optional(number, 3600)
    token_max_ttl      = optional(number, 86400)
    secret_id_ttl      = optional(number, 0)
    bound_cidrs        = optional(list(string), [])
    generate_secret_id = optional(bool, false)
  }))
  default = []
}
