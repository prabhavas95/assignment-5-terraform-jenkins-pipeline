
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  resource_provider_registrations = "none"
  features {}
  subscription_id = var.subscription_id
}

resource "azurerm_resource_group" "assignment5" {
  name     = var.resource_group_name
  location = var.location

  tags = {
    Project     = "Assignment5"
    Environment = "Training"
    ManagedBy   = "Terraform"
  }
}
