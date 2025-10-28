# Terraform Azure Log Analytics Workspace Data Source Module

Production-grade Terraform data source module for retrieving metadata from existing Azure Log Analytics Workspaces.

## Features

- **Data Source Only**: Retrieves existing workspace metadata without creating resources
- **Complete Metadata Access**: All workspace properties available as outputs
  - Resource IDs (ARM ID and Workspace/Customer ID)
  - Configuration (SKU, retention, daily quota)
  - Network settings (internet ingestion/query enabled)
  - Sensitive keys (primary/secondary shared keys)
  - Tags and location information
- **Naming Context**: Integrated terraform-namer for consistent tagging and naming validation
- **Comprehensive Validation**: Input validation for all variables
- **Full Test Coverage**: Mock provider tests for CI/CD compatibility
- **Production Ready**: Complete documentation, examples, and CI/CD pipeline

## Use Cases

- **Reference Existing Workspaces**: Access workspace properties for downstream resources
- **Workspace Discovery**: Retrieve workspace ID and keys for agent configuration
- **Multi-Module Integration**: Share workspace metadata across Terraform projects
- **Configuration Validation**: Verify workspace settings meet requirements
- **Tag Management**: Use workspace tags for resource correlation

## Quick Start

```hcl
module "log_analytics" {
  source = "path/to/terraform-data-azurerm-log-analytics-workspace"

  # Existing workspace identification
  name                = "log-app-cu-dev-kmi-0"
  resource_group_name = "rg-app-cu-dev-kmi-0"

  # Naming context (required for terraform-namer integration)
  contact     = "devops@company.com"
  environment = "dev"
  location    = "centralus"
  repository  = "my-infrastructure"
  workload    = "app"
}

# Use retrieved workspace metadata
resource "azurerm_monitor_diagnostic_setting" "example" {
  name                       = "diagnostics"
  target_resource_id         = azurerm_resource.example.id
  log_analytics_workspace_id = module.log_analytics.id
}

output "workspace_id" {
  value = module.log_analytics.workspace_id
}
```

## Important Notes

- **Existing Workspace Required**: The workspace must exist before using this module
- **Permissions**: Requires Reader role on the workspace or resource group
- **Sensitive Outputs**: Workspace keys are marked as sensitive
- **Not for Creation**: This module retrieves workspaces, use `terraform-azurerm-log-analytics-workspace` to create them

## Testing

This module uses mock providers for testing, enabling fast CI/CD without Azure resources:

```bash
# Run all tests
make test

# Run specific test file
terraform test -filter=tests/basic.tftest.hcl
```

See [tests/README.md](tests/README.md) for detailed testing documentation.

<!-- BEGIN_TF_DOCS -->


## Usage

```hcl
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
```

## Requirements

The following requirements are needed by this module:

- <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) (>= 1.13.4)

- <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) (~> 3.0)

## Providers

The following providers are used by this module:

- <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) (3.117.1)

## Modules

The following Modules are called:

### <a name="module_naming"></a> [naming](#module\_naming)

Source: ../terraform-terraform-namer

Version:

## Resources

The following resources are used by this module:

- [azurerm_log_analytics_workspace.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/data-sources/log_analytics_workspace) (data source)

## Required Inputs

The following input variables are required:

### <a name="input_contact"></a> [contact](#input\_contact)

Description: Contact email for resource ownership and notifications

Type: `string`

### <a name="input_environment"></a> [environment](#input\_environment)

Description: Environment name (dev, stg, prd, etc.)

Type: `string`

### <a name="input_location"></a> [location](#input\_location)

Description: Azure region where resources will be deployed

Type: `string`

### <a name="input_name"></a> [name](#input\_name)

Description: The name of the existing Log Analytics Workspace to retrieve

Type: `string`

### <a name="input_repository"></a> [repository](#input\_repository)

Description: Source repository name for tracking and documentation

Type: `string`

### <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name)

Description: The name of the resource group containing the Log Analytics Workspace

Type: `string`

### <a name="input_workload"></a> [workload](#input\_workload)

Description: Workload or application name for resource identification

Type: `string`

## Optional Inputs

No optional inputs.

## Outputs

The following outputs are exported:

### <a name="output_daily_quota_gb"></a> [daily\_quota\_gb](#output\_daily\_quota\_gb)

Description: The daily ingestion quota in GB (null if not set)

### <a name="output_id"></a> [id](#output\_id)

Description: The Log Analytics Workspace ID

### <a name="output_location"></a> [location](#output\_location)

Description: The Azure region where the workspace is deployed

### <a name="output_name"></a> [name](#output\_name)

Description: The Log Analytics Workspace name

### <a name="output_naming_suffix"></a> [naming\_suffix](#output\_naming\_suffix)

Description: The naming suffix from terraform-namer for context

### <a name="output_naming_tags"></a> [naming\_tags](#output\_naming\_tags)

Description: The standard tags from terraform-namer for context

### <a name="output_primary_shared_key"></a> [primary\_shared\_key](#output\_primary\_shared\_key)

Description: The primary shared key for the Log Analytics Workspace

### <a name="output_resource_group_name"></a> [resource\_group\_name](#output\_resource\_group\_name)

Description: The resource group name

### <a name="output_retention_in_days"></a> [retention\_in\_days](#output\_retention\_in\_days)

Description: The workspace data retention in days

### <a name="output_secondary_shared_key"></a> [secondary\_shared\_key](#output\_secondary\_shared\_key)

Description: The secondary shared key for the Log Analytics Workspace

### <a name="output_sku"></a> [sku](#output\_sku)

Description: The SKU of the Log Analytics Workspace

### <a name="output_tags"></a> [tags](#output\_tags)

Description: The tags applied to the workspace

### <a name="output_workspace_id"></a> [workspace\_id](#output\_workspace\_id)

Description: The Workspace (Customer) ID for the Log Analytics Workspace
<!-- END_TF_DOCS -->

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for development workflow and contribution guidelines.

## License

Copyright (c) 2024. All rights reserved.
