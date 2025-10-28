# =============================================================================
# Resource Identification Outputs
# =============================================================================

output "id" {
  value       = data.azurerm_log_analytics_workspace.this.id
  description = "The Log Analytics Workspace ID"
}

output "name" {
  value       = data.azurerm_log_analytics_workspace.this.name
  description = "The Log Analytics Workspace name"
}

output "workspace_id" {
  value       = data.azurerm_log_analytics_workspace.this.workspace_id
  description = "The Workspace (Customer) ID for the Log Analytics Workspace"
}

# =============================================================================
# Location and Resource Group Outputs
# =============================================================================

output "location" {
  value       = data.azurerm_log_analytics_workspace.this.location
  description = "The Azure region where the workspace is deployed"
}

output "resource_group_name" {
  value       = data.azurerm_log_analytics_workspace.this.resource_group_name
  description = "The resource group name"
}

# =============================================================================
# Workspace Configuration Outputs
# =============================================================================

output "sku" {
  value       = data.azurerm_log_analytics_workspace.this.sku
  description = "The SKU of the Log Analytics Workspace"
}

output "retention_in_days" {
  value       = data.azurerm_log_analytics_workspace.this.retention_in_days
  description = "The workspace data retention in days"
}

output "daily_quota_gb" {
  value       = data.azurerm_log_analytics_workspace.this.daily_quota_gb
  description = "The daily ingestion quota in GB (null if not set)"
}

# =============================================================================
# Workspace Keys (Sensitive)
# =============================================================================

output "primary_shared_key" {
  value       = data.azurerm_log_analytics_workspace.this.primary_shared_key
  description = "The primary shared key for the Log Analytics Workspace"
  sensitive   = true
}

output "secondary_shared_key" {
  value       = data.azurerm_log_analytics_workspace.this.secondary_shared_key
  description = "The secondary shared key for the Log Analytics Workspace"
  sensitive   = true
}

# =============================================================================
# Tagging Outputs
# =============================================================================

output "tags" {
  value       = data.azurerm_log_analytics_workspace.this.tags
  description = "The tags applied to the workspace"
}

# =============================================================================
# Naming Context Outputs
# =============================================================================

output "naming_suffix" {
  value       = module.naming.resource_suffix
  description = "The naming suffix from terraform-namer for context"
}

output "naming_tags" {
  value       = module.naming.tags
  description = "The standard tags from terraform-namer for context"
}
