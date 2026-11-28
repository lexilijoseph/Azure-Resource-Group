output "storage_account_details" {
  description = "Created storage account details"

  value = {
    for name, storage in azurerm_storage_account.main :
    name => {
      id   = storage.id
      name = storage.name
    }
  }
}