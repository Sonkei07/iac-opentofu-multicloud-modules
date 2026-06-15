output "instance_id" {
  description = "OCID of the created instance"
  value       = oci_core_instance.this.id
}

output "private_ip" {
  description = "Private IP address of the instance"
  value       = oci_core_instance.this.private_ip
}

output "display_name" {
  description = "Display name of the instance"
  value       = oci_core_instance.this.display_name
}

output "data_volume_id" {
  description = "OCID of the data volume (null if not created)"
  value       = length(oci_core_volume.data) > 0 ? oci_core_volume.data[0].id : null
}
