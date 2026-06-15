output "vrack_id" {
  description = "ID of the vRack (created or existing)"
  value       = var.create_vrack ? ovh_vrack.this[0].id : var.existing_vrack_id
}

output "private_network_ids" {
  description = "Map of network name => network ID"
  value       = { for k, v in ovh_cloud_project_network_private.this : k => v.id }
}

output "subnet_ids" {
  description = "Map of network name => subnet ID"
  value       = { for k, v in ovh_cloud_project_network_private_subnet.this : k => v.id }
}
