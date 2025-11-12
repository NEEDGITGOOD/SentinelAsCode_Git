# Quick Start Guide - Isolated Machines Dashboard

## For Helpdesk Team

### Accessing the Dashboard

Once deployed, you can access the dashboard through:

1. **Azure Portal**
   - Navigate to [Azure Portal](https://portal.azure.com)
   - Go to your Sentinel workspace: "SentinelTest"
   - Click on "Workbooks" in the left menu
   - Under "My Workbooks" find "Isolated Machines Dashboard - POC"
   - Click to open

2. **Bookmark the Dashboard**
   - After opening the dashboard, bookmark the URL for quick access
   - Share the bookmark with your team members

### Understanding the Dashboard

#### Key Sections:

**1. Summary Tiles (Top)**
- **Currently Isolated Machines**: Real-time count of isolated devices
- **Isolation Events**: Number of new isolations in the selected time range
- **Release Events**: Number of devices released from isolation

**2. Currently Isolated Machines Table**
Shows all devices currently isolated with:
- Device Name
- Operating System
- Last Seen time
- How long it has been isolated
- Risk Score and Exposure Level

**3. Isolation Events Timeline**
Historical view of all isolation and release actions, including who initiated them

**4. Isolation Trend Chart**
Visual graph showing isolation patterns over time

**5. Associated Security Alerts**
Security alerts that may have triggered the isolation

### Common Questions

**Q: A user says their machine is isolated - how do I verify?**
A: Check the "Currently Isolated Machines" table. Search for their device name.

**Q: Why was a machine isolated?**
A: Check the "Associated Security Alerts" section at the bottom for related alerts.

**Q: How long will a machine stay isolated?**
A: This depends on the security investigation. Check the "IsolationDuration" column. Contact Security Operations for status updates.

**Q: Can I release a machine from isolation?**
A: No, only Security Operations personnel can release devices. Contact them directly.

**Q: The dashboard shows no data**
A: This could mean:
- No machines are currently isolated (good news!)
- Data connectors may need configuration (contact IT Security)
- Try adjusting the time range filter at the top

### Time Range Filter

Use the time range selector at the top to:
- **Last 1 hour**: See very recent events
- **Last 24 hours**: Default view, most common
- **Last 7 days**: Weekly overview
- **Last 30 days**: Monthly trends

### Auto-Refresh

The dashboard automatically refreshes every 5 minutes to show the latest data. You can also manually refresh by clicking the refresh button.

### What to Do When You See an Isolated Machine

1. **Document in Ticket**
   - Device name
   - User affected
   - Time of isolation
   - Associated alerts (if any)

2. **Notify the User**
   - Inform them their device is isolated for security reasons
   - Provide an alternative workstation if available
   - Set expectations on resolution time

3. **Contact Security Operations**
   - Use the contact information at the bottom of the dashboard
   - Provide the device name and ticket number
   - Request status update if user needs urgent access

4. **Follow Up**
   - Monitor the dashboard for when the device is released
   - Update ticket when resolved
   - Ensure user can access their device again

### Tips for Helpdesk

- Check this dashboard at the start of each shift
- Keep the dashboard open in a browser tab for quick reference
- If you see multiple machines from the same department, there might be an ongoing incident
- Devices isolated for more than 48 hours should be escalated

### Need Help?

- **Technical issues with the dashboard**: Contact IT Security Team
- **Questions about specific isolations**: Contact Security Operations Center
- **User escalations**: Follow your standard escalation procedures

---

## For IT Administrators

### Deployment Options

Choose one of the following deployment methods:

#### Option A: Manual Deployment (Fastest)
1. Open Azure Portal
2. Navigate to Sentinel workspace
3. Go to Workbooks > Add Workbook
4. Click Advanced Editor
5. Copy contents of `workbook/isolated-machines-workbook.json`
6. Paste and Save

**Time to deploy: 5 minutes**

#### Option B: Terraform Deployment (Recommended for IaC)
1. Navigate to `terraform` folder
2. Copy `terraform.tfvars.example` to `terraform.tfvars`
3. Run `terraform init`
4. Run `terraform apply`

**Time to deploy: 10 minutes**

### Post-Deployment Verification

1. Open the workbook in Azure Portal
2. Verify data is showing (or "No data" if no machines are isolated)
3. Test the time range filter
4. Ensure auto-refresh is working
5. Share the link with helpdesk team

### Data Source Requirements

Ensure these data connectors are configured:
- ✅ Microsoft Defender for Endpoint
- ✅ Microsoft 365 Defender
- ✅ Azure Active Directory (optional, for user context)

### Permissions

Users need at least **Microsoft Sentinel Reader** role to view the workbook.

To grant access:
```bash
az role assignment create \
  --role "Microsoft Sentinel Reader" \
  --assignee-object-id <user-or-group-object-id> \
  --scope /subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/SentinelTest
```

### Troubleshooting

**No data showing:**
- Verify Microsoft Defender for Endpoint is connected
- Check that devices are onboarded to Defender
- Wait 10-15 minutes after first deployment for data to populate

**Queries failing:**
- Ensure Log Analytics workspace has data retention enabled
- Verify table names (DeviceInfo, DeviceEvents) exist in your workspace
- Check Azure Sentinel solution is properly deployed

**Performance issues:**
- Adjust time ranges to shorter periods
- Consider adding more specific filters
- Review query performance in Log Analytics

### Customization

To customize the dashboard:
1. Edit `workbook/isolated-machines-workbook.json`
2. Modify KQL queries in the `queries` folder for testing
3. Update contact information in the helpdesk reference section
4. Redeploy using your chosen method

### Maintenance

- **Monthly**: Review and update contact information
- **Quarterly**: Verify data accuracy and connector health
- **As needed**: Update queries if Microsoft schema changes

---

*This is a Proof of Concept. For production use, consider adding additional features like automated alerting, integration with ticketing systems, and role-based access controls.*
