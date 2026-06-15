terraform {
  required_providers {
    ovh = {
      source  = "ovh/ovh"
      version = ">= 0.36.0"
    }
  }
  required_version = ">= 1.6.0"
}

resource "ovh_vrack" "this" {
  count       = var.create_vrack ? 1 : 0
  description = var.vrack_description
  name        = var.vrack_name
}

resource "ovh_vrack_cloudproject" "this" {
  vrack_id   = var.create_vrack ? ovh_vrack.this[0].id : var.existing_vrack_id
  project_id = var.cloud_project_id
}

resource "ovh_cloud_project_network_private" "this" {
  for_each   = { for n in var.private_networks : n.name => n }
  service_name = var.cloud_project_id
  name         = each.value.name
  vlan_id      = each.value.vlan_id
  regions      = each.value.regions
}

resource "ovh_cloud_project_network_private_subnet" "this" {
  for_each     = { for n in var.private_networks : n.name => n if n.subnet != null }
  service_name = var.cloud_project_id
  network_id   = ovh_cloud_project_network_private.this[each.key].id
  region       = each.value.regions[0]
  start        = each.value.subnet.start
  end          = each.value.subnet.end
  network      = each.value.subnet.cidr
  dhcp         = each.value.subnet.dhcp
  no_gateway   = each.value.subnet.no_gateway
}
