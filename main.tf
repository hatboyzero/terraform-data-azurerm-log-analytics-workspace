# =============================================================================
# Module: Azure Log Analytics Workspace Data Source
# =============================================================================
#
# Purpose:
#   This module retrieves metadata from an existing Azure Log Analytics Workspace.
#   It does not create or manage the workspace, only reads its configuration and
#   properties for use in other Terraform configurations.
#
# Features:
#   - Retrieve workspace metadata (ID, workspace ID, keys, retention, SKU)
#   - Access workspace configuration details
#   - Consistent naming and tagging context via terraform-namer integration
#   - Full output of all workspace properties
#   - Comprehensive input validation
#
# Resources Created:
#   - None (data source only - no resources created)
#
# Data Sources Used:
#   - azurerm_log_analytics_workspace
#
# Dependencies:
#   - terraform-terraform-namer (required for tagging context)
#   - Existing Azure Log Analytics Workspace
#
# Usage:
#   module "log_analytics" {
#     source = "path/to/terraform-data-azurerm-log-analytics-workspace"
#
#     # Required: Workspace identification
#     name                = "log-app-cu-dev-kmi-0"
#     resource_group_name = "rg-app-cu-dev-kmi-0"
#
#     # Required: terraform-namer inputs for context
#     contact     = "owner@company.com"
#     environment = "dev"
#     location    = "centralus"
#     repository  = "my-infrastructure"
#     workload    = "app"
#   }
#
#   # Access workspace properties
#   output "workspace_id" {
#     value = module.log_analytics.workspace_id
#   }
#
# Important Notes:
#   - The workspace MUST exist before using this data source
#   - Requires Reader permissions on the workspace or resource group
#   - Primary and secondary shared keys are marked as sensitive
#   - Use this module when you need to reference an existing workspace
#
# =============================================================================

# =============================================================================
# Section: Naming and Tagging Context
# =============================================================================
#
# The terraform-namer module provides consistent naming and tagging context
# even though this is a data source module. The naming outputs can be used
# to validate workspace naming conventions or for tagging resources that
# depend on this workspace.
#

module "naming" {
  source = "../terraform-terraform-namer"

  contact     = var.contact
  environment = var.environment
  location    = var.location
  repository  = var.repository
  workload    = var.workload
}

# =============================================================================
# Section: Data Sources
# =============================================================================
#
# Retrieves metadata from an existing Azure Log Analytics Workspace.
# The workspace must exist, or this data source will fail.
#

data "azurerm_log_analytics_workspace" "this" {
  name                = var.name
  resource_group_name = var.resource_group_name
}
