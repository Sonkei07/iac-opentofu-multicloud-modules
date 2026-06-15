variable "compartment_id" {
  description = "OCID of the compartment where the instance will be created"
  type        = string
}

variable "availability_domain" {
  description = "Availability domain name (e.g. ABcd:EU-PARIS-1-AD-1)"
  type        = string
}

variable "display_name" {
  description = "Display name for the instance. Convention: <project>-<env>-<type>-<name>"
  type        = string
}

variable "shape" {
  description = "OCI compute shape"
  type        = string
  default     = "VM.Standard.E4.Flex"
}

variable "ocpus" {
  description = "Number of OCPUs (Flex shapes only)"
  type        = number
  default     = 2
}

variable "memory_in_gbs" {
  description = "Memory in GB (Flex shapes only)"
  type        = number
  default     = 16
}

variable "image_id" {
  description = "OCID of the OS image"
  type        = string
}

variable "subnet_id" {
  description = "OCID of the subnet to attach the VNIC to"
  type        = string
}

variable "ssh_public_key" {
  description = "SSH public key for instance access"
  type        = string
  sensitive   = true
}

variable "hostname_label" {
  description = "Hostname label for the VNIC (must be unique within the subnet)"
  type        = string
  default     = null
}

variable "nsg_ids" {
  description = "List of NSG OCIDs to attach to the VNIC"
  type        = list(string)
  default     = []
}

variable "boot_volume_size_gb" {
  description = "Boot volume size in GB"
  type        = number
  default     = 50
}

variable "data_volume_size_gb" {
  description = "Size of optional data volume in GB. Set to 0 to skip."
  type        = number
  default     = 0
}

variable "kms_key_id" {
  description = "KMS key OCID for data volume encryption (required if data_volume_size_gb > 0)"
  type        = string
  default     = null
}

variable "user_data" {
  description = "Cloud-init user data script (plain text, will be base64-encoded)"
  type        = string
  default     = null
}

variable "freeform_tags" {
  description = "Freeform tags. Must include: environment, owner, project"
  type        = map(string)
  default     = {}
  validation {
    condition     = contains(keys(var.freeform_tags), "environment") && contains(keys(var.freeform_tags), "owner") && contains(keys(var.freeform_tags), "project")
    error_message = "freeform_tags must contain at least: environment, owner, project."
  }
}
