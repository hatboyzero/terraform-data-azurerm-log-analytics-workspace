# =============================================================================
# Example: Retrieve Existing Log Analytics Workspace
# =============================================================================
#
# This example demonstrates how to use the data source module to retrieve
# metadata from an existing Azure Log Analytics Workspace.
#

module "log_analytics_workspace" {
  source = "../.."

  # Required: Existing workspace identification
  # NOTE: Update these values to match your existing workspace
  name                = "log-example-cu-dev-kmi-0"
  resource_group_name = "rg-example-cu-dev-kmi-0"

  # Required: terraform-namer inputs for context
  contact     = "example@company.com"
  environment = "dev"
  location    = "centralus"
  repository  = "terraform-data-azurerm-log-analytics-workspace"
  workload    = "example"
}

# =============================================================================
# Outputs: Display Retrieved Workspace Metadata
# =============================================================================

output "workspace_id" {
  value       = module.log_analytics_workspace.workspace_id
  description = "The Workspace (Customer) ID"
}

output "workspace_name" {
  value       = module.log_analytics_workspace.name
  description = "The workspace name"
}

output "workspace_location" {
  value       = module.log_analytics_workspace.location
  description = "The workspace location"
}

output "workspace_sku" {
  value       = module.log_analytics_workspace.sku
  description = "The workspace SKU"
}

output "workspace_retention_days" {
  value       = module.log_analytics_workspace.retention_in_days
  description = "Data retention in days"
}

# Note: Sensitive outputs (keys) are not displayed here
# Access them via: terraform output -json | jq '.primary_shared_key.value'
