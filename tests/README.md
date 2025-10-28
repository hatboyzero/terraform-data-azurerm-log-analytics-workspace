# Test Suite Documentation

## Overview

This test suite validates the `terraform-data-azurerm-log-analytics-workspace` data source module using Terraform's native testing framework (requires Terraform >= 1.6.0).

## Data Source Module Testing Approach

Unlike resource modules, data source modules cannot create resources for testing. This suite uses **mock providers** to validate module structure and behavior without requiring actual Azure resources.

## Test Philosophy

- **Fast**: Uses mock providers - no Azure API calls
- **Cost-Free**: No Azure resources created or queried
- **Comprehensive**: Cover functionality, validation, and edge cases
- **CI/CD Friendly**: No authentication or existing resources needed

## Test Files

### basic.tftest.hcl

Tests core module functionality with mocked data sources:
- ✅ Basic data source retrieval structure
- ✅ Required outputs are generated
- ✅ Naming context from terraform-namer
- ✅ Sensitive outputs (keys) are present
- ✅ Configuration outputs (SKU, retention, etc.)
- ✅ Production environment configuration

### validation.tftest.hcl

Tests input validation rules:
- ❌ Invalid environment values are rejected
- ❌ Invalid locations are rejected
- ❌ Invalid contact formats are rejected
- ❌ Empty required strings are rejected
- ❌ Workspace name length constraints (1-63 chars)
- ❌ Workspace name character constraints (alphanumeric + hyphens)
- ❌ Workload name length constraints (1-20 chars)

## Running Tests

```bash
# Run all tests (from module root)
make test

# Run tests without pre-checks (faster)
make test-quick

# Run specific test file
terraform test -filter=tests/basic.tftest.hcl

# Run with verbose output
terraform test -verbose
```

## Mock Provider Details

The test suite uses Terraform's mock provider feature to simulate Azure API responses:

```hcl
mock_provider "azurerm" {
  mock_data "azurerm_log_analytics_workspace" {
    defaults = {
      id                 = "mock-resource-id"
      name               = "mock-workspace-name"
      workspace_id       = "mock-workspace-guid"
      sku                = "PerGB2018"
      retention_in_days  = 90
      # ... other properties
    }
  }
}
```

This allows testing without:
- Azure authentication
- Existing workspaces
- Azure API costs
- Network connectivity

## Integration Testing

For **real integration testing** with actual Azure workspaces:

1. Create a test workspace:
```bash
az group create --name rg-test-integration --location centralus
az monitor log-analytics workspace create \
  --resource-group rg-test-integration \
  --workspace-name log-test-integration \
  --location centralus
```

2. Update `examples/default/main.tf` with real workspace details

3. Run example:
```bash
cd examples/default
terraform init
terraform plan
```

4. Clean up:
```bash
az group delete --name rg-test-integration --yes
```

## Test Coverage

| Category | Coverage |
|----------|----------|
| Required Variables | 100% |
| Optional Variables | N/A (none) |
| Output Values | 100% |
| Validation Rules | 100% |

## CI/CD Integration

These tests run automatically via GitHub Actions on:
- Every push to any branch
- Every pull request
- Must pass before merging

The mock provider approach ensures tests work in CI/CD without Azure credentials or existing resources.

See `.github/workflows/test.yml` for pipeline details.

## Limitations of Mock Testing

Mock providers validate:
- ✅ Module structure and configuration
- ✅ Input validation logic
- ✅ Output definitions
- ✅ terraform-namer integration

Mock providers cannot validate:
- ❌ Actual Azure API calls
- ❌ Real workspace permissions
- ❌ Network connectivity to Azure
- ❌ Workspace data accuracy

For full validation, perform manual integration testing with real workspaces.

## Troubleshooting

### Tests fail with "mock provider not supported"

Ensure you're using Terraform >= 1.6.0:
```bash
terraform version
```

### Tests fail with "workspace not found"

This shouldn't happen with mock providers. If you see this error, check:
1. Mock provider block is present in test file
2. No real Azure provider is being used
3. No backend configuration is interfering

### Need to test with real workspace

See "Integration Testing" section above for manual testing approach.
