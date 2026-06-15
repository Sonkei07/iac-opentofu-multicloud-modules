# iac-opentofu-multicloud-modules

> Production-grade OpenTofu/Terraform modules for OCI, Azure, OVH, and HashiCorp Vault — versioned, documented, and registry-ready.

![OpenTofu](https://img.shields.io/badge/OpenTofu-1.6+-FFDA44?style=flat-square&logo=opentofu&logoColor=black)
![Terraform](https://img.shields.io/badge/Terraform-Compatible-844FBA?style=flat-square&logo=terraform&logoColor=white)
![OCI](https://img.shields.io/badge/OCI-F80000?style=flat-square&logo=oracle&logoColor=white)
![Azure](https://img.shields.io/badge/Azure-0078D4?style=flat-square&logo=microsoftazure&logoColor=white)
![Vault](https://img.shields.io/badge/Vault-000000?style=flat-square&logo=vault&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green?style=flat-square)

---

## Module Catalog

### ☁️ OCI

| Module | Description |
|---|---|
| [`modules/oci/compute`](modules/oci/compute) | Flex-shape compute instance with optional data volume, NSG attachment, and cloud-init support |
| [`modules/oci/networking`](modules/oci/networking) | VCN, public/private subnets, Internet/NAT/Service gateways, security lists |
| [`modules/oci/identity`](modules/oci/identity) | Compartments, IAM groups, dynamic groups, and policies |

### 🔷 Azure

| Module | Description |
|---|---|
| [`modules/azure/vnet`](modules/azure/vnet) | Virtual Network, subnets, NSGs with automatic association |
| [`modules/azure/aks`](modules/azure/aks) | AKS cluster with system + user node pools, autoscaling, Azure RBAC, and maintenance windows |
| [`modules/azure/rbac`](modules/azure/rbac) | Role assignments and custom role definitions |

### 🌐 OVH

| Module | Description |
|---|---|
| [`modules/ovh/vrack`](modules/ovh/vrack) | vRack attachment, private networks, and subnets |
| [`modules/ovh/compute`](modules/ovh/compute) | Public Cloud instances with vRack network attachment |

### 🔐 Vault

| Module | Description |
|---|---|
| [`modules/vault/secrets`](modules/vault/secrets) | KV v2 mount, secrets, and read/write policies |
| [`modules/vault/approle`](modules/vault/approle) | AppRole auth backend, roles with CIDR restrictions and policy binding |

---

## Repository Structure

```
iac-opentofu-multicloud-modules/
├── modules/
│   ├── oci/
│   │   ├── compute/         # main.tf · variables.tf · outputs.tf
│   │   ├── networking/
│   │   └── identity/
│   ├── azure/
│   │   ├── vnet/
│   │   ├── aks/
│   │   └── rbac/
│   ├── ovh/
│   │   ├── vrack/
│   │   └── compute/
│   └── vault/
│       ├── secrets/
│       └── approle/
└── examples/
    ├── oci/                 # Full OCI stack: VCN + compute + identity
    ├── azure/               # Full Azure stack: VNet + AKS + RBAC
    ├── ovh/                 # OVH: vRack + compute instances
    └── vault/               # Vault: KV secrets + AppRole
```

---

## Usage

All modules follow the same pattern:

```hcl
module "compute" {
  source = "github.com/Sonkei07/iac-opentofu-multicloud-modules//modules/oci/compute"

  compartment_id      = var.compartment_id
  availability_domain = var.availability_domain
  display_name        = "myproject-prod-instance-web"
  shape               = "VM.Standard.E4.Flex"
  ocpus               = 2
  memory_in_gbs       = 16
  image_id            = var.image_id
  subnet_id           = var.subnet_id
  ssh_public_key      = var.ssh_public_key

  freeform_tags = {
    environment = "prod"
    owner       = "amine.moueqqit"
    project     = "myproject"
  }
}
```

Or pin to a specific version tag:

```hcl
source = "github.com/Sonkei07/iac-opentofu-multicloud-modules//modules/oci/compute?ref=v1.0.0"
```

---

## Design Principles

**Tag enforcement at the module level** — all modules validate that `environment`, `owner`, and `project` tags/freeform_tags are provided. Plans fail early if tags are missing.

**No public IPs by default** — OCI instances set `assign_public_ip = false`. Azure NICs don't expose public IPs unless explicitly configured.

**Sensitive outputs marked** — `kube_config_raw`, `role_ids`, `secret_ids`, and SSH keys are marked `sensitive = true`.

**Flex shape support** — OCI modules use `shape_config` blocks, supporting all Flex shapes (E4.Flex, A1.Flex, Standard3.Flex).

**OpenTofu 1.6+ compatible** — uses `optional()` in object types, which requires OpenTofu 1.6+ or Terraform 1.3+.

---

## Examples

See the [`examples/`](examples/) directory for complete, runnable configurations:

- [OCI full stack](examples/oci/main.tf) — VCN + private subnets + compute + identity/dynamic groups
- [Azure full stack](examples/azure/main.tf) — VNet + AKS + RBAC assignments
- [OVH stack](examples/ovh/main.tf) — vRack + private network + compute instances
- [Vault stack](examples/vault/main.tf) — KV v2 secrets + AppRole with CIDR restrictions

---

## Requirements

| Provider | Version |
|---|---|
| `oracle/oci` | `>= 5.0.0` |
| `hashicorp/azurerm` | `>= 3.80.0` |
| `ovh/ovh` | `>= 0.36.0` |
| `hashicorp/vault` | `>= 3.20.0` |
| OpenTofu / Terraform | `>= 1.6.0` |

---

## Author

**Amine Moueqqit** — Cloud Platform Engineer  
[LinkedIn](https://linkedin.com/in/amine-moueqqit) · [GitHub](https://github.com/Sonkei07)

---

## License

MIT
