variable "storage_accounts" {
  description = "Storage accounts to create"

  type = map(object({
    resource_group_key = string
    account_tier       = string
    replication_type   = string
  }))
}

variable "resource_groups" {
  description = "Resource group details"

  type = map(object({
    name     = string
    location = string
  }))
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}