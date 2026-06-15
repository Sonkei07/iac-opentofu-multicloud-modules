module "networking" {
  source = "../../modules/oci/networking"

  compartment_id          = var.compartment_id
  vcn_name                = "cnaf-prod-vcn-main"
  cidr_blocks             = ["10.0.0.0/16"]
  dns_label               = "cnafprod"
  create_nat_gateway      = true
  create_service_gateway  = true
  create_internet_gateway = false

  private_subnets = [
    { name = "cnaf-prod-subnet-app", cidr = "10.0.1.0/24", dns_label = "app" },
    { name = "cnaf-prod-subnet-db",  cidr = "10.0.2.0/24", dns_label = "db"  },
  ]

  private_ingress_rules = [
    { protocol = "6", source = "10.0.0.0/16", port = 22 },
    { protocol = "6", source = "10.0.0.0/16", port = 443 },
  ]

  freeform_tags = local.common_tags
}

module "compute" {
  source = "../../modules/oci/compute"

  compartment_id      = var.compartment_id
  availability_domain = var.availability_domain
  display_name        = "cnaf-prod-instance-web"
  shape               = "VM.Standard.E4.Flex"
  ocpus               = 4
  memory_in_gbs       = 32
  image_id            = var.image_id
  subnet_id           = module.networking.private_subnet_ids["cnaf-prod-subnet-app"]
  ssh_public_key      = var.ssh_public_key
  hostname_label      = "web01"
  boot_volume_size_gb = 50
  data_volume_size_gb = 100
  kms_key_id          = var.kms_key_id
  freeform_tags       = local.common_tags
}

module "identity" {
  source = "../../modules/oci/identity"

  tenancy_id            = var.tenancy_id
  parent_compartment_id = var.compartment_id
  create_compartment    = false

  dynamic_groups = [
    {
      name          = "cnaf-prod-dg-instances"
      description   = "Dynamic group for compute instances"
      matching_rule = "Any {instance.compartment.id = '${var.compartment_id}'}"
    }
  ]

  policies = [
    {
      name        = "cnaf-prod-policy-vault"
      description = "Allow instances to read Vault secrets"
      statements  = [
        "Allow dynamic-group cnaf-prod-dg-instances to read secret-family in compartment id ${var.compartment_id}"
      ]
    }
  ]

  freeform_tags = local.common_tags
}

locals {
  common_tags = {
    environment = "prod"
    owner       = "amine.moueqqit"
    project     = "cnaf"
  }
}

variable "compartment_id"     { type = string }
variable "tenancy_id"         { type = string }
variable "availability_domain" { type = string }
variable "image_id"           { type = string }
variable "ssh_public_key"     { type = string; sensitive = true }
variable "kms_key_id"         { type = string; default = null }
