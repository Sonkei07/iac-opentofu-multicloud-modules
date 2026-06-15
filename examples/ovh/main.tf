module "vrack" {
  source = "../../modules/ovh/vrack"

  create_vrack     = false
  existing_vrack_id = var.vrack_id
  cloud_project_id  = var.cloud_project_id

  private_networks = [
    {
      name    = "myproject-prod-net-backend"
      vlan_id = 100
      regions = ["GRA9"]
      subnet = {
        cidr       = "192.168.100.0/24"
        start      = "192.168.100.10"
        end        = "192.168.100.200"
        dhcp       = true
        no_gateway = false
      }
    }
  ]
}

module "compute" {
  source = "../../modules/ovh/compute"

  cloud_project_id = var.cloud_project_id
  region           = "GRA9"
  ssh_key_name     = var.ssh_key_name

  instances = [
    {
      name        = "myproject-prod-vm-worker01"
      flavor      = "b2-7"
      image       = "Ubuntu 22.04"
      network_ids = [module.vrack.private_network_ids["myproject-prod-net-backend"]]
    },
    {
      name        = "myproject-prod-vm-worker02"
      flavor      = "b2-7"
      image       = "Ubuntu 22.04"
      network_ids = [module.vrack.private_network_ids["myproject-prod-net-backend"]]
    }
  ]
}

variable "vrack_id"        { type = string }
variable "cloud_project_id" { type = string }
variable "ssh_key_name"    { type = string }
