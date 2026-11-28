azure_subscription_id = "a8d34578-fbeb-4cb3-b3b1-fd0092bf136c"

environment = "dev"

resource_groups = {
  "rg-enterprise-dev2" = {
    location = "centralindia"
  }

  "rg-enterprise-test2" = {
    location = "southindia"
  }
}

storage_accounts = {
  "stenterpriselexdev2026" = {
    resource_group_key = "rg-enterprise-dev2"
    account_tier       = "Standard"
    replication_type   = "GRS"
  }

  "stenterprisetest002" = {
    resource_group_key = "rg-enterprise-test2"
    account_tier       = "Standard"
    replication_type   = "LRS"
  }
}