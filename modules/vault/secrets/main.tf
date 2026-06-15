terraform {
  required_providers {
    vault = {
      source  = "hashicorp/vault"
      version = ">= 3.20.0"
    }
  }
  required_version = ">= 1.6.0"
}

resource "vault_mount" "kv" {
  count       = var.create_kv_mount ? 1 : 0
  path        = var.kv_mount_path
  type        = "kv-v2"
  description = "KV v2 secret engine — managed by OpenTofu"
}

resource "vault_kv_secret_v2" "this" {
  for_each            = var.secrets
  mount               = var.create_kv_mount ? vault_mount.kv[0].path : var.kv_mount_path
  name                = each.key
  delete_all_versions = false

  data_json = jsonencode(each.value)
}

resource "vault_policy" "read" {
  count = var.create_read_policy ? 1 : 0
  name  = "${var.policy_name_prefix}-read"
  policy = templatefile("${path.module}/templates/read_policy.hcl.tpl", {
    mount = var.kv_mount_path
    path  = var.policy_secret_path
  })
}

resource "vault_policy" "write" {
  count = var.create_write_policy ? 1 : 0
  name  = "${var.policy_name_prefix}-write"
  policy = templatefile("${path.module}/templates/write_policy.hcl.tpl", {
    mount = var.kv_mount_path
    path  = var.policy_secret_path
  })
}
