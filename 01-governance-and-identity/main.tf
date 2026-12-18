terraform {
  required_version = ">= 1.6.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.16"
    }
  }
}

locals {
  # Standardized naming: <resource-type>-<workload>-<env>-<region>-<instance>
  name_suffix = "${var.workload}-${var.environment}-${var.region_short}-${var.instance}"
  rg_name     = "rg-${local.name_suffix}"

  # T-shirt size defaults: locks on automatically for prod/medium/large unless overridden
  effective_lock_enabled = var.enable_resource_lock != null ? var.enable_resource_lock : contains(["prod"], var.environment) || contains(["medium", "large"], var.size)

  # Mandatory tagging baseline from docs/GUIDELINES.md
  common_tags = merge(
    {
      workload    = var.workload
      environment = var.environment
      instance    = var.instance
      managedBy   = "ai4ops-terraform"
      costCenter  = var.cost_center
      size        = var.size
    },
    var.extra_tags
  )
}

resource "azurerm_resource_group" "this" {
  name     = local.rg_name
  location = var.location
  tags     = local.common_tags
}

resource "azurerm_management_lock" "this" {
  count      = local.effective_lock_enabled ? 1 : 0
  name       = "lock-${local.name_suffix}"
  scope      = azurerm_resource_group.this.id
  lock_level = var.lock_level
  notes      = "Managed by AI4OpsToolkit (${var.size} tier). Prevent accidental deletion."
}

resource "azurerm_role_assignment" "this" {
  for_each = var.rbac_assignments

  scope                = azurerm_resource_group.this.id
  role_definition_name = each.value.role_definition_name
  principal_id         = each.value.principal_id
  description          = lookup(each.value, "description", "Managed by AI4OpsToolkit")
}