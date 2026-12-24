variable "subscription_id" {
  description = "Azure subscription ID. Set it via TF_VAR_subscription_id or a local *.auto.tfvars file (ignored by Git)."
  type        = string
}

provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
}
