variable "resource_groups" {
  description = "Resource groups to create"

  type = map(object({
    location = string
  }))
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}