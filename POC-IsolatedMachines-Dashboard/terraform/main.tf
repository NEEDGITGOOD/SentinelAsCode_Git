# Terraform configuration for deploying the Isolated Machines Dashboard Workbook
# This will deploy the Azure Workbook to your Sentinel/Log Analytics workspace

terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
}

# Data source to reference existing Log Analytics workspace
data "azurerm_log_analytics_workspace" "existing" {
  name                = var.log_analytics_workspace_name
  resource_group_name = var.resource_group_name
}

# Deploy the Isolated Machines Dashboard Workbook
resource "azurerm_application_insights_workbook" "isolated_machines_dashboard" {
  name                = var.workbook_name
  resource_group_name = var.resource_group_name
  location            = var.location
  display_name        = var.workbook_display_name

  data_json = file("${path.module}/../workbook/isolated-machines-workbook.json")

  tags = merge(
    var.tags,
    {
      Environment = var.environment
      Purpose     = "Isolated Machines Monitoring"
      ManagedBy   = "Terraform"
    }
  )
}

# Output the workbook ID for reference
output "workbook_id" {
  description = "The ID of the deployed workbook"
  value       = azurerm_application_insights_workbook.isolated_machines_dashboard.id
}

output "workbook_name" {
  description = "The name of the deployed workbook"
  value       = azurerm_application_insights_workbook.isolated_machines_dashboard.name
}

output "portal_url" {
  description = "Direct URL to view the workbook in Azure Portal"
  value       = "https://portal.azure.com/#@/resource${azurerm_application_insights_workbook.isolated_machines_dashboard.id}"
}
