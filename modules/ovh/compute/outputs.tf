output "instance_ids" {
  description = "Map of instance name => ID"
  value       = { for k, v in ovh_cloud_project_instance.this : k => v.id }
}

output "instance_ips" {
  description = "Map of instance name => IP addresses"
  value       = { for k, v in ovh_cloud_project_instance.this : k => v.addresses }
}
