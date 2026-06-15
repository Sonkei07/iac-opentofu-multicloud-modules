path "${mount}/data/${path}/*" {
  capabilities = ["read", "list"]
}
path "${mount}/metadata/${path}/*" {
  capabilities = ["list"]
}
