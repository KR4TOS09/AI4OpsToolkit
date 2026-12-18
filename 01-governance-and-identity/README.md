# 01 — Governance & Identity

Reusable Terraform module provisioning a standardized Azure Resource Group, mandatory baseline tags, an optional `CanNotDelete` / `ReadOnly` management lock, and data-driven RBAC role assignments.

## AI Prompt Header
Use this module as the base container whenever deploying any new workload (`small`, `medium`, or `large`). Output `resource_group_name` and `location` must be passed into all downstream Networking, Storage, Compute, and Monitoring modules.

## T-Shirt Size Behavior
- **`small` (`dev`/`int`):** Lock defaults to `false` for fast teardown.
- **`medium` / `large` (or any `prod`):** Lock defaults to `true` (`CanNotDelete`).

## Quick Check
```bash
cd 01-governance-and-identity
terraform init -backend=false
terraform validate