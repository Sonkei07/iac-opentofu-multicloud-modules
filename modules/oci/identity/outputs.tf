output "compartment_id" {
  description = "OCID of the compartment (created or existing)"
  value       = var.create_compartment ? oci_identity_compartment.this[0].id : var.parent_compartment_id
}

output "group_ids" {
  description = "Map of group name => OCID"
  value       = { for k, v in oci_identity_group.this : k => v.id }
}

output "dynamic_group_ids" {
  description = "Map of dynamic group name => OCID"
  value       = { for k, v in oci_identity_dynamic_group.this : k => v.id }
}
