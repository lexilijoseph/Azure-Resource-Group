variable "azure_subscription_id" {
  description = "Azure subscription ID"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}

variable "resource_groups" {
  description = "Resource groups configuration"

  type = map(object({
    location = string
  }))
}

variable "storage_accounts" {
  description = "Storage accounts configuration"

  type = map(object({
    resource_group_key = string
    account_tier       = string
    replication_type   = string
  }))
}