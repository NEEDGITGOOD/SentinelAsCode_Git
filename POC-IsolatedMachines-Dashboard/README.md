# Isolated Machines Dashboard - Proof of Concept

## Overview
This POC provides a dashboard solution for the helpdesk team to monitor and track isolated machines in real-time. The dashboard integrates with Microsoft Defender for Endpoint and Azure Sentinel to display devices that have been isolated as part of security incident response.

## Purpose
When a device is compromised or suspected of being compromised, security teams can isolate it from the network to prevent lateral movement. This dashboard helps the helpdesk team:
- See which machines are currently isolated
- Understand why they were isolated
- Track isolation duration
- Identify machines that need attention

## Architecture
The solution consists of:
1. **KQL Queries** - Kusto Query Language queries to extract isolated machine data
2. **Azure Workbook** - Interactive dashboard visualizing the data
3. **Terraform Configuration** - Infrastructure as Code to deploy the workbook

## Data Sources
The dashboard queries data from:
- **DeviceInfo** table - Device inventory and status from Microsoft Defender for Endpoint
- **DeviceEvents** table - Device isolation events
- **SecurityAlert** table - Related security alerts

## Prerequisites
- Azure Sentinel workspace configured
- Microsoft Defender for Endpoint integrated with Sentinel
- Log Analytics workspace with appropriate data connectors:
  - Microsoft Defender for Endpoint connector
  - Microsoft 365 Defender connector

## Quick Start

### Option 1: Manual Deployment (Azure Portal)
1. Navigate to your Azure Sentinel workspace
2. Go to **Workbooks** > **Add workbook**
3. Click **Advanced Editor** (code button)
4. Copy the contents of `workbook/isolated-machines-workbook.json`
5. Paste into the editor and click **Apply**
6. Save the workbook with a name like "Isolated Machines Dashboard"

### Option 2: Terraform Deployment
1. Navigate to the `terraform` folder
2. Update the `terraform.tfvars` file with your workspace details
3. Run:
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```

## Testing the Queries
You can test the KQL queries independently in Log Analytics:
1. Navigate to your Log Analytics workspace
2. Go to **Logs**
3. Copy queries from the `queries` folder
4. Run them to verify data is being collected

## Dashboard Features

### Current Isolated Machines View
- List of all currently isolated devices
- Device name, IP address, and operating system
- Isolation timestamp
- Duration of isolation
- Related alerts

### Isolation Timeline
- Historical view of isolation events
- Trends over time
- Identification of frequently isolated machines

### Alert Context
- Security alerts that triggered isolation
- Severity levels
- Recommended actions

### Quick Actions
The dashboard provides quick reference information for:
- Contacting security team
- Standard isolation procedures
- De-isolation approval process

## Customization
You can customize the dashboard by:
- Modifying the KQL queries in the `queries` folder
- Adjusting the workbook JSON to change visualizations
- Adding additional parameters or filters
- Integrating with ticketing systems

## Security Considerations
- Access to this dashboard should be restricted to authorized helpdesk personnel
- Data shown is sensitive and should be treated accordingly
- Follow your organization's data handling policies

## Support and Maintenance
- Regular review of the dashboard to ensure data accuracy
- Update queries as Microsoft schema changes
- Monitor for any data connector issues

## Known Limitations
- Data is dependent on Microsoft Defender for Endpoint being properly configured
- There may be a 5-10 minute delay in data appearing in the dashboard
- Historical data is limited to the Log Analytics retention period

## References
- [Microsoft Defender for Endpoint Device Isolation](https://docs.microsoft.com/en-us/microsoft-365/security/defender-endpoint/respond-machine-alerts)
- [Azure Sentinel Workbooks](https://docs.microsoft.com/en-us/azure/sentinel/tutorial-monitor-your-data)
- [KQL Quick Reference](https://docs.microsoft.com/en-us/azure/data-explorer/kql-quick-reference)

## Version History
- v1.0 - Initial POC release
