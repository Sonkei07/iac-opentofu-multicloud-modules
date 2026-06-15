terraform {
  required_providers {
    oci = {
      source  = "oracle/oci"
      version = ">= 5.0.0"
    }
  }
  required_version = ">= 1.6.0"
}

resource "oci_core_instance" "this" {
  compartment_id      = var.compartment_id
  availability_domain = var.availability_domain
  display_name        = var.display_name
  shape               = var.shape

  shape_config {
    ocpus         = var.ocpus
    memory_in_gbs = var.memory_in_gbs
  }

  source_details {
    source_type             = "image"
    source_id               = var.image_id
    boot_volume_size_in_gbs = var.boot_volume_size_gb
  }

  create_vnic_details {
    subnet_id              = var.subnet_id
    assign_public_ip       = false
    display_name           = "${var.display_name}-vnic"
    hostname_label         = var.hostname_label
    nsg_ids                = var.nsg_ids
  }

  metadata = {
    ssh_authorized_keys = var.ssh_public_key
    user_data           = var.user_data != null ? base64encode(var.user_data) : null
  }

  freeform_tags = merge(var.freeform_tags, {
    managed_by = "opentofu"
  })

  lifecycle {
    ignore_changes = [metadata["user_data"]]
  }
}

resource "oci_core_volume" "data" {
  count               = var.data_volume_size_gb > 0 ? 1 : 0
  compartment_id      = var.compartment_id
  availability_domain = var.availability_domain
  display_name        = "${var.display_name}-data"
  size_in_gbs         = var.data_volume_size_gb
  kms_key_id          = var.kms_key_id
  freeform_tags       = var.freeform_tags
}

resource "oci_core_volume_attachment" "data" {
  count           = var.data_volume_size_gb > 0 ? 1 : 0
  attachment_type = "paravirtualized"
  instance_id     = oci_core_instance.this.id
  volume_id       = oci_core_volume.data[0].id
  display_name    = "${var.display_name}-data-attachment"
}
