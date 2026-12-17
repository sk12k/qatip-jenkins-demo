terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.16.0"
    }
  }
}

# Subscription and service principal come from the ARM_* variables Jenkins sets
provider "azurerm" {
  features {}
}

terraform {
  backend "azurerm" {
    resource_group_name  = "jenkins-sa-sk"
    storage_account_name = "jenkinsstatesk1217"
    container_name       = "terraform-state"
    key                  = "terraform.tfstate"
  }
}

resource "azurerm_resource_group" "example" {
  name     = "rg-sk-test-1"
  location = "Denmark East"
}
