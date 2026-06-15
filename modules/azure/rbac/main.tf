terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 3.80.0"
    }
  }
  required_version = ">= 1.6.0"
}

resource "azurerm_role_assignment" "this" {
  for_each             = { for r in var.role_assignments : "${r.principal_id}-${r.role}-${r.scope}" => r }
  scope                = each.value.scope
  role_definition_name = each.value.role
  principal_id         = each.value.principal_id
  description          = each.value.description
}

resource "azurerm_role_definition" "custom" {
  for_each    = { for r in var.custom_roles : r.name => r }
  name        = each.value.name
  scope       = each.value.scope
  description = each.value.description

  permissions {
    actions          = each.value.actions
    not_actions      = each.value.not_actions
    data_actions     = each.value.data_actions
    not_data_actions = each.value.not_data_actions
  }

  assignable_scopes = each.value.assignable_scopes
}
