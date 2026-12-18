output "resource_group_id" {
  value       = azurerm_resource_group.this.id
  description = "Resource ID of the created resource group."
}

output "resource_group_name" {
  value       = azurerm_resource_group.this.name
  description = "Name of the created resource group."
}

output "location" {
  value       = azurerm_resource_group.this.location
  description = "Azure region of the resource group."
}

output "lock_enabled" {
  value       = local.effective_lock_enabled
  description = "Whether a management lock is active on this resource group."
}

output "common_tags" {
  value       = local.common_tags
  description = "Standardized baseline tag map applied to the resource group for optional reuse downstream."
}