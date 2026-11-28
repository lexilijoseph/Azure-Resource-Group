module "resource_group" {
  source = "./modules/resource-group"

  resource_groups = var.resource_groups
  environment     = var.environment
}

module "storage_account" {
  source = "./modules/storage-account"

  storage_accounts = var.storage_accounts
  environment      = var.environment

  resource_groups = {
    for name, rg in module.resource_group.resource_group_details :
    name => {
      name     = rg.name
      location = rg.location
    }
  }
}