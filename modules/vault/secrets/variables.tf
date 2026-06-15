variable "kv_mount_path" {
  description = "Path for the KV v2 secret engine (e.g. 'secret' or 'myapp')"
  type        = string
  default     = "secret"
}

variable "create_kv_mount" {
  description = "Whether to create the KV mount (false if it already exists)"
  type        = bool
  default     = true
}

variable "secrets" {
  description = "Map of secret path => map of key/value pairs"
  type        = map(map(string))
  default     = {}
  sensitive   = true
}

variable "create_read_policy" {
  description = "Create a read-only policy for this secret path"
  type        = bool
  default     = true
}

variable "create_write_policy" {
  description = "Create a read-write policy for this secret path"
  type        = bool
  default     = false
}

variable "policy_name_prefix" {
  description = "Prefix for policy names (e.g. 'myapp-prod')"
  type        = string
  default     = "app"
}

variable "policy_secret_path" {
  description = "Secret path pattern for policy rules (e.g. 'myapp/prod')"
  type        = string
  default     = "*"
}
