# =============================================================================
# Basic Functionality Tests for Data Source Module
# =============================================================================
#
# These tests validate the module structure and configuration using plan-only
# commands. No Azure resources are created or queried.
#
# IMPORTANT: Data source modules cannot be fully tested without an existing
# resource. These tests validate module structure, but real integration tests
# require an existing Log Analytics Workspace.
#

# =============================================================================
# Mock Provider Setup
# =============================================================================
#
# Since we can't rely on an existing workspace in CI/CD, we use mock providers
# to validate module structure without making Azure API calls.
#

mock_provider "azurerm" {
  mock_data "azurerm_log_analytics_workspace" {
    defaults = {
      id                   = "/subscriptions/12345678-1234-1234-1234-123456789012/resourceGroups/rg-test/providers/Microsoft.OperationalInsights/workspaces/log-test"
      name                 = "log-test-cu-dev-kmi-0"
      location             = "centralus"
      resource_group_name  = "rg-test-cu-dev-kmi-0"
      workspace_id         = "12345678-1234-1234-1234-123456789012"
      sku                  = "PerGB2018"
      retention_in_days    = 90
      daily_quota_gb       = -1
      primary_shared_key   = "mock-primary-key-base64-encoded"
      secondary_shared_key = "mock-secondary-key-base64-encoded"
      tags = {
        environment = "dev"
        workload    = "test"
      }
    }
  }
}

# =============================================================================
# Test: Basic Configuration
# =============================================================================

run "test_basic_retrieval" {
  command = plan

  variables {
    # Workspace identification
    name                = "log-test-cu-dev-kmi-0"
    resource_group_name = "rg-test-cu-dev-kmi-0"

    # terraform-namer inputs
    contact     = "test@example.com"
    environment = "dev"
    location    = "centralus"
    repository  = "terraform-data-azurerm-log-analytics-workspace"
    workload    = "test"
  }

  # Validate outputs exist
  assert {
    condition     = output.id != null
    error_message = "Workspace ID output must be present"
  }

  assert {
    condition     = output.workspace_id != null
    error_message = "Workspace (Customer) ID output must be present"
  }

  assert {
    condition     = output.name != null
    error_message = "Workspace name output must be present"
  }

  # Validate naming context
  assert {
    condition     = output.naming_suffix != null
    error_message = "Naming suffix from terraform-namer must be present"
  }

  assert {
    condition     = output.naming_tags != null
    error_message = "Naming tags from terraform-namer must be present"
  }
}

# =============================================================================
# Test: Production Environment
# =============================================================================

run "test_production_environment" {
  command = plan

  variables {
    name                = "log-app-cu-prd-kmi-0"
    resource_group_name = "rg-app-cu-prd-kmi-0"

    contact     = "production@company.com"
    environment = "prd"
    location    = "centralus"
    repository  = "terraform-data-azurerm-log-analytics-workspace"
    workload    = "app"
  }

  assert {
    condition     = output.id != null
    error_message = "Module must work in production environment"
  }

  assert {
    condition     = contains(keys(output.naming_tags), "Environment")
    error_message = "Naming tags must include Environment"
  }
}

# =============================================================================
# Test: Sensitive Outputs
# =============================================================================

run "test_sensitive_outputs" {
  command = plan

  variables {
    name                = "log-test-cu-dev-kmi-0"
    resource_group_name = "rg-test-cu-dev-kmi-0"

    contact     = "test@example.com"
    environment = "dev"
    location    = "centralus"
    repository  = "test-repo"
    workload    = "test"
  }

  # Validate sensitive outputs exist (values are hidden)
  assert {
    condition     = output.primary_shared_key != null
    error_message = "Primary shared key output must be present"
  }

  assert {
    condition     = output.secondary_shared_key != null
    error_message = "Secondary shared key output must be present"
  }
}

# =============================================================================
# Test: Configuration Outputs
# =============================================================================

run "test_configuration_outputs" {
  command = plan

  variables {
    name                = "log-test-cu-dev-kmi-0"
    resource_group_name = "rg-test-cu-dev-kmi-0"

    contact     = "test@example.com"
    environment = "dev"
    location    = "centralus"
    repository  = "test-repo"
    workload    = "test"
  }

  # Validate configuration outputs
  assert {
    condition     = output.sku != null
    error_message = "SKU output must be present"
  }

  assert {
    condition     = output.retention_in_days != null
    error_message = "Retention days output must be present"
  }

  assert {
    condition     = output.location != null
    error_message = "Location output must be present"
  }

  assert {
    condition     = output.tags != null
    error_message = "Tags output must be present"
  }
}
