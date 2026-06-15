variable "cloud_project_id" {
  description = "OVH Cloud project ID (service_name)"
  type        = string
}

variable "region" {
  description = "OVH region (e.g. GRA9, BHS5, WAW1)"
  type        = string
}

variable "ssh_key_name" {
  description = "Name of the SSH keypair to inject"
  type        = string
}

variable "instances" {
  description = "List of instances to create"
  type = list(object({
    name        = string
    flavor      = string
    image       = string
    network_ids = list(string)
    user_data   = optional(string, null)
  }))
  default = []
}
