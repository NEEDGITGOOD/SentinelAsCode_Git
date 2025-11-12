# Terraform Deployment for Isolated Machines Dashboard

## Overview
This Terraform configuration deploys the Isolated Machines Dashboard workbook to your Azure Sentinel workspace.

## Prerequisites
- Terraform installed (version 1.0+)
- Azure CLI installed and authenticated
- Appropriate permissions to deploy workbooks in the target resource group
- Existing Log Analytics workspace with Sentinel enabled

## Quick Start

### 1. Initialize Terraform
```bash
terraform init
```

### 2. Configure Variables
Copy the example variables file and update with your values:
```bash
cp terraform.tfvars.example terraform.tfvars
```

Edit `terraform.tfvars` with your specific configuration.

### 3. Review the Plan
```bash
terraform plan
```

### 4. Deploy
```bash
terraform apply
```

When prompted, type `yes` to confirm the deployment.

### 5. Access the Dashboard
After deployment, Terraform will output the workbook ID and portal URL. You can access the dashboard by:
- Navigating to the output URL
- Going to Azure Portal > Sentinel > Workbooks > My Workbooks

## Configuration Variables

| Variable | Description | Default |
|----------|-------------|---------|
| subscription_id | Azure Subscription ID | (from terraform.tfvars) |
| resource_group_name | Resource group name | SentinelTest |
| location | Azure region | germanywestcentral |
| log_analytics_workspace_name | Log Analytics workspace name | Sentinel-LogAnalytics |
| workbook_name | Unique workbook identifier | isolated-machines-dashboard |
| workbook_display_name | Display name in portal | Isolated Machines Dashboard - POC |
| environment | Environment tag | POC |
| tags | Additional resource tags | (see variables.tf) |

## Updating the Dashboard

If you make changes to the workbook JSON file:

1. Update the `../workbook/isolated-machines-workbook.json` file
2. Run `terraform plan` to see the changes
3. Run `terraform apply` to update the deployed workbook

## Removing the Dashboard

To remove the dashboard:
```bash
terraform destroy
```

## Troubleshooting

### Authentication Issues
Ensure you're logged in to Azure CLI:
```bash
az login
az account set --subscription "00000000-0000-0000-0000-000000000000"
```

### Permission Errors
You need the following permissions:
- Microsoft.Insights/workbooks/write
- Microsoft.Insights/workbooks/read
- Reader access to the Log Analytics workspace

### Workbook Not Appearing
- Verify the Log Analytics workspace exists
- Check that Microsoft Defender for Endpoint is connected
- Ensure data is flowing into the workspace

## Additional Resources
- [Azure Workbooks Documentation](https://docs.microsoft.com/en-us/azure/azure-monitor/visualize/workbooks-overview)
- [Terraform azurerm Provider](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)
