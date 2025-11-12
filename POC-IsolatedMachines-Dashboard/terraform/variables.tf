# Variables for Isolated Machines Dashboard deployment

variable "subscription_id" {
  description = "Azure Subscription ID"
  type        = string
  default     = "00000000-0000-0000-0000-000000000000"
}

variable "resource_group_name" {
  description = "Name of the resource group where the workbook will be deployed"
  type        = string
  default     = "SentinelTest"
}

variable "location" {
  description = "Azure region for the workbook"
  type        = string
  default     = "germanywestcentral"
}

variable "log_analytics_workspace_name" {
  description = "Name of the Log Analytics workspace"
  type        = string
  default     = "Sentinel-LogAnalytics"
}

variable "workbook_name" {
  description = "Unique name for the workbook resource (GUID format recommended)"
  type        = string
  default     = "isolated-machines-dashboard"
}

variable "workbook_display_name" {
  description = "Display name for the workbook as shown in Azure Portal"
  type        = string
  default     = "Isolated Machines Dashboard - POC"
}

variable "environment" {
  description = "Environment tag (e.g., Production, Development, POC)"
  type        = string
  default     = "POC"
}

variable "tags" {
  description = "Additional tags to apply to the workbook"
  type        = map(string)
  default = {
    Team        = "Security Operations"
    Owner       = "Helpdesk"
    CostCenter  = "IT-Security"
  }
}
