path "${mount}/data/${path}/*" {
  capabilities = ["create", "read", "update", "delete", "list"]
}
path "${mount}/metadata/${path}/*" {
  capabilities = ["read", "delete", "list"]
}
