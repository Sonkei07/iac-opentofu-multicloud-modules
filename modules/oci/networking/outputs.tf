output "vcn_id" {
  description = "OCID of the VCN"
  value       = oci_core_vcn.this.id
}

output "public_subnet_ids" {
  description = "Map of public subnet name => OCID"
  value       = { for k, v in oci_core_subnet.public : k => v.id }
}

output "private_subnet_ids" {
  description = "Map of private subnet name => OCID"
  value       = { for k, v in oci_core_subnet.private : k => v.id }
}

output "nat_gateway_id" {
  description = "OCID of the NAT Gateway (null if not created)"
  value       = length(oci_core_nat_gateway.this) > 0 ? oci_core_nat_gateway.this[0].id : null
}

output "internet_gateway_id" {
  description = "OCID of the Internet Gateway (null if not created)"
  value       = length(oci_core_internet_gateway.this) > 0 ? oci_core_internet_gateway.this[0].id : null
}
