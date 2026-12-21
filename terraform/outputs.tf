
output "resource_group_name" {
  description = "Created Azure resource group name"
  value       = azurerm_resource_group.assignment5.name
}

output "resource_group_location" {
  description = "Azure resource group location"
  value       = azurerm_resource_group.assignment5.location
}
