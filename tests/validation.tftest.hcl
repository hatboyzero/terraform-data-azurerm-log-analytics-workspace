# =============================================================================
# Input Validation Tests
# =============================================================================
#
# These tests validate that input variables are properly constrained and
# that invalid inputs trigger appropriate validation errors.
#

# =============================================================================
# Mock Provider Setup
# =============================================================================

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
      primary_shared_key   = "mock-primary-key"
      secondary_shared_key = "mock-secondary-key"
      tags                 = {}
    }
  }
}

# =============================================================================
# Test: Invalid Environment
# =============================================================================

run "test_invalid_environment" {
  command = plan

  variables {
    name                = "log-test"
    resource_group_name = "rg-test"

    contact     = "test@example.com"
    environment = "invalid-environment"
    location    = "centralus"
    repository  = "test-repo"
    workload    = "test"
  }

  expect_failures = [
    var.environment,
  ]
}

# =============================================================================
# Test: Invalid Location
# =============================================================================

run "test_invalid_location" {
  command = plan

  variables {
    name                = "log-test"
    resource_group_name = "rg-test"

    contact     = "test@example.com"
    environment = "dev"
    location    = "invalid-region"
    repository  = "test-repo"
    workload    = "test"
  }

  expect_failures = [
    var.location,
  ]
}

# =============================================================================
# Test: Invalid Contact Format
# =============================================================================

run "test_invalid_contact_format" {
  command = plan

  variables {
    name                = "log-test"
    resource_group_name = "rg-test"

    contact     = "not-an-email-address"
    environment = "dev"
    location    = "centralus"
    repository  = "test-repo"
    workload    = "test"
  }

  expect_failures = [
    var.contact,
  ]
}

# =============================================================================
# Test: Empty Required Fields
# =============================================================================

run "test_empty_workspace_name" {
  command = plan

  variables {
    name                = ""
    resource_group_name = "rg-test"

    contact     = "test@example.com"
    environment = "dev"
    location    = "centralus"
    repository  = "test-repo"
    workload    = "test"
  }

  expect_failures = [
    var.name,
  ]
}

run "test_empty_resource_group_name" {
  command = plan

  variables {
    name                = "log-test"
    resource_group_name = ""

    contact     = "test@example.com"
    environment = "dev"
    location    = "centralus"
    repository  = "test-repo"
    workload    = "test"
  }

  expect_failures = [
    var.resource_group_name,
  ]
}

run "test_empty_workload" {
  command = plan

  variables {
    name                = "log-test"
    resource_group_name = "rg-test"

    contact     = "test@example.com"
    environment = "dev"
    location    = "centralus"
    repository  = "test-repo"
    workload    = ""
  }

  expect_failures = [
    var.workload,
  ]
}

run "test_empty_repository" {
  command = plan

  variables {
    name                = "log-test"
    resource_group_name = "rg-test"

    contact     = "test@example.com"
    environment = "dev"
    location    = "centralus"
    repository  = ""
    workload    = "test"
  }

  expect_failures = [
    var.repository,
  ]
}

# =============================================================================
# Test: Workspace Name Length Constraints
# =============================================================================

run "test_workspace_name_too_long" {
  command = plan

  variables {
    name                = "this-is-a-very-long-workspace-name-that-exceeds-the-maximum-allowed-length-of-63-characters"
    resource_group_name = "rg-test"

    contact     = "test@example.com"
    environment = "dev"
    location    = "centralus"
    repository  = "test-repo"
    workload    = "test"
  }

  expect_failures = [
    var.name,
  ]
}

# =============================================================================
# Test: Workspace Name Character Constraints
# =============================================================================

run "test_workspace_name_invalid_characters" {
  command = plan

  variables {
    name                = "log_test_invalid_underscores"
    resource_group_name = "rg-test"

    contact     = "test@example.com"
    environment = "dev"
    location    = "centralus"
    repository  = "test-repo"
    workload    = "test"
  }

  expect_failures = [
    var.name,
  ]
}

# =============================================================================
# Test: Workload Length Constraints
# =============================================================================

run "test_workload_too_long" {
  command = plan

  variables {
    name                = "log-test"
    resource_group_name = "rg-test"

    contact     = "test@example.com"
    environment = "dev"
    location    = "centralus"
    repository  = "test-repo"
    workload    = "this-workload-name-is-way-too-long-and-exceeds-limit"
  }

  expect_failures = [
    var.workload,
  ]
}
