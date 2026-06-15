terraform {
  required_providers {
    oci = {
      source  = "oracle/oci"
      version = ">= 5.0.0"
    }
  }
  required_version = ">= 1.6.0"
}

resource "oci_identity_compartment" "this" {
  count          = var.create_compartment ? 1 : 0
  compartment_id = var.parent_compartment_id
  name           = var.compartment_name
  description    = var.compartment_description
  freeform_tags  = var.freeform_tags
}

resource "oci_identity_group" "this" {
  for_each      = { for g in var.groups : g.name => g }
  compartment_id = var.tenancy_id
  name          = each.value.name
  description   = each.value.description
  freeform_tags = var.freeform_tags
}

resource "oci_identity_policy" "this" {
  for_each       = { for p in var.policies : p.name => p }
  compartment_id = var.create_compartment ? oci_identity_compartment.this[0].id : var.parent_compartment_id
  name           = each.value.name
  description    = each.value.description
  statements     = each.value.statements
  freeform_tags  = var.freeform_tags
}

resource "oci_identity_dynamic_group" "this" {
  for_each       = { for d in var.dynamic_groups : d.name => d }
  compartment_id = var.tenancy_id
  name           = each.value.name
  description    = each.value.description
  matching_rule  = each.value.matching_rule
  freeform_tags  = var.freeform_tags
}
