terraform {
  required_providers {
    vault = {
      source  = "hashicorp/vault"
      version = ">= 3.20.0"
    }
  }
  required_version = ">= 1.6.0"
}

resource "vault_auth_backend" "approle" {
  count = var.enable_approle_backend ? 1 : 0
  type  = "approle"
  path  = var.approle_mount_path
}

resource "vault_approle_auth_backend_role" "this" {
  for_each          = { for r in var.approles : r.name => r }
  backend           = var.approle_mount_path
  role_name         = each.value.name
  token_policies    = each.value.policies
  token_ttl         = each.value.token_ttl
  token_max_ttl     = each.value.token_max_ttl
  secret_id_ttl     = each.value.secret_id_ttl
  token_bound_cidrs = each.value.bound_cidrs
  bind_secret_id    = true

  depends_on = [vault_auth_backend.approle]
}

resource "vault_approle_auth_backend_role_secret_id" "this" {
  for_each  = { for r in var.approles : r.name => r if r.generate_secret_id }
  backend   = var.approle_mount_path
  role_name = vault_approle_auth_backend_role.this[each.key].role_name

  depends_on = [vault_approle_auth_backend_role.this]
}
