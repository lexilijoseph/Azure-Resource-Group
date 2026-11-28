output "resource_group_details" {
  description = "Created resource group details"

  value = {
    for name, rg in azurerm_resource_group.main :
    name => {
      id       = rg.id
      name     = rg.name
      location = rg.location
    }
  }
}