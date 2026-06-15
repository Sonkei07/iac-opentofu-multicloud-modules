output "kv_mount_path" {
  description = "Path of the KV v2 mount"
  value       = var.kv_mount_path
}

output "secret_paths" {
  description = "List of created secret paths"
  value       = keys(vault_kv_secret_v2.this)
}

output "read_policy_name" {
  description = "Name of the read policy (null if not created)"
  value       = var.create_read_policy ? vault_policy.read[0].name : null
}

output "write_policy_name" {
  description = "Name of the write policy (null if not created)"
  value       = var.create_write_policy ? vault_policy.write[0].name : null
}
