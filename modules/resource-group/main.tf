resource "azurerm_resource_group" "main" {
  for_each = var.resource_groups

  name     = each.key
  location = each.value.location

  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}