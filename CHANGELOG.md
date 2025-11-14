# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.0.2] - 2025-01-13

### Changed
- Updated azurerm provider version from ~> 3.0 to ~> 4.52.0

### Added
- Initial data source module creation
- Support for retrieving existing Azure Log Analytics Workspace metadata
- Integrated terraform-namer for consistent naming and tagging context
- Comprehensive outputs for all workspace properties:
  - Resource identification (id, name, workspace_id)
  - Location and resource group
  - Configuration (SKU, retention, quota)
  - Network settings (internet ingestion/query)
  - Sensitive keys (primary/secondary shared keys)
  - Tags and naming context
- Basic functionality tests with mock providers
- Input validation tests for all required variables
- Complete documentation and examples
- GitHub Actions CI/CD pipeline (7-job workflow)
- Makefile with 20+ automation targets
- Development workflow guide (CONTRIBUTING.md)

[unreleased]: https://github.com/org/terraform-data-azurerm-log-analytics-workspace/compare/v0.1.0...HEAD
