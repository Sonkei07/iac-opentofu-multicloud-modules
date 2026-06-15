output "role_ids" {
  description = "Map of AppRole name => Role ID"
  value       = { for k, v in vault_approle_auth_backend_role.this : k => v.role_id }
  sensitive   = true
}

output "secret_ids" {
  description = "Map of AppRole name => Secret ID (only for roles with generate_secret_id=true)"
  value       = { for k, v in vault_approle_auth_backend_role_secret_id.this : k => v.secret_id }
  sensitive   = true
}
