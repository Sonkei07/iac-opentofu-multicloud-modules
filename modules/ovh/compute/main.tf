terraform {
  required_providers {
    ovh = {
      source  = "ovh/ovh"
      version = ">= 0.36.0"
    }
  }
  required_version = ">= 1.6.0"
}

resource "ovh_cloud_project_instance" "this" {
  for_each     = { for i in var.instances : i.name => i }
  service_name = var.cloud_project_id
  region       = var.region
  name         = each.value.name
  flavor_name  = each.value.flavor
  image_name   = each.value.image

  ssh_key_name = var.ssh_key_name

  dynamic "network" {
    for_each = each.value.network_ids
    content {
      network_id = network.value
    }
  }

  user_data = each.value.user_data
}
