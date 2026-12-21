
variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
  sensitive   = true
}

variable "resource_group_name" {
  description = "Name of the Azure resource group"
  type        = string
  default     = "rg-assignment5-terraform"
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "Central India"
}
