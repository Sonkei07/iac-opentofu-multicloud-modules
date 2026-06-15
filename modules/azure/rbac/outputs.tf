output "role_assignment_ids" {
  description = "Map of role assignment key => resource ID"
  value       = { for k, v in azurerm_role_assignment.this : k => v.id }
}

output "custom_role_ids" {
  description = "Map of custom role name => role definition ID"
  value       = { for k, v in azurerm_role_definition.custom : k => v.role_definition_resource_id }
}
