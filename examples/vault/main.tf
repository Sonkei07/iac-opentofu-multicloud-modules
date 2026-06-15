module "secrets" {
  source = "../../modules/vault/secrets"

  kv_mount_path       = "myapp"
  create_kv_mount     = true
  policy_name_prefix  = "myapp-prod"
  policy_secret_path  = "myapp/prod"
  create_read_policy  = true
  create_write_policy = false

  secrets = {
    "myapp/prod/db" = {
      username = "appuser"
      password = var.db_password
    }
    "myapp/prod/api" = {
      endpoint = "https://api.internal.example.com"
      token    = var.api_token
    }
  }
}

module "approle" {
  source = "../../modules/vault/approle"

  approle_mount_path     = "approle"
  enable_approle_backend = true

  approles = [
    {
      name               = "myapp-prod"
      policies           = [module.secrets.read_policy_name]
      token_ttl          = 3600
      token_max_ttl      = 86400
      bound_cidrs        = ["10.0.1.0/24"]
      generate_secret_id = false
    }
  ]
}

variable "db_password" { type = string; sensitive = true }
variable "api_token"   { type = string; sensitive = true }
