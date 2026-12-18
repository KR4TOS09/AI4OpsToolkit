# Azure Architect Toolkit — Project Guidelines

These guidelines are the constitution for every blueprint, template, and prompt in this repository. All modules must follow these rules so they can seamlessly scale from a **single-instance personal lab** to a **multi-instance enterprise environment**.

---

## 1. Zero Hardcoding (100% Parameterized)
- **No baked-in names, IPs, regions, or IDs.** Every module must accept inputs (`workload`, `environment`, `region`, `instance`) through parameters/variables.
- **No secrets in code.** Pass secrets via Key Vault references or pipeline environment variables—never in templates or parameter files.

## 2. Standardized Naming Convention
Use one predictable formula everywhere so resources sort cleanly and automation tools (including the Cloud Control Plane) can parse them automatically:

`<resource-type>-<workload>-<environment>-<region>-<instance>`

- **Single-instance example:** `vnet-shop-prod-ne-01`, `rg-shop-prod-ne-01`
- **Multi-instance example:** `vnet-erp-prod-ne-01`, `vnet-erp-prod-ne-02`, `vnet-erp-int-ne-01`
- **Storage accounts (no hyphens allowed):** `st<workload><env><region><instance>` (e.g., `stshopprodne01`)

## 3. Composable "T-Shirt Size" Scaling
Do not build separate codebases for "small" vs. "enterprise." Build **one set of modules** controlled by a deployment size/tier toggle:

- **Small / Single-Instance (`size = 'small'`):** Single resource group, one VNet, basic SKUs, minimal redundancy, optional locks off for quick teardown.
- **Standard / Multi-Instance (`size = 'medium'`):** Segmented subnets (`Frontend`, `Backend`, `Business`), baseline NSGs, RBAC groups, `CanNotDelete` locks on critical resources, centralized Log Analytics.
- **Enterprise (`size = 'large'`):** Hub-and-spoke networking, Management Group hierarchy (`Production`, `Integration`, `Development`), private endpoints, geo-redundant storage/backups, strict Azure Policies.

## 4. Mandatory Tagging Baseline
Every resource deployed by this toolkit must carry this minimum tag object for cost tracking and automated governance:

- `workload` (e.g., `core-api`, `training`)
- `environment` (`dev` | `int` | `prod`)
- `instance` (e.g., `01`, `02`)
- `managedBy` (`iac-toolkit`)
- `costCenter` (e.g., `personal-lab`, `client-a`)

## 5. Safe by Default (Least Privilege & Opt-In Exposure)
- **Private first:** Storage, databases, and internal services default to no public access unless explicitly overridden (`allowPublicAccess = false`).
- **Locks as a toggle:** `enableResourceLock` defaults to `true` for `prod` and `false` for `dev` so lab cleanups aren't blocked and production isn't accidentally wiped.
- **Idempotent modules:** Running the same template twice must never break or duplicate resources.

## 6. Consistent Module Anatomy
Every folder under `01` through `05` must contain the same 3 files:

1. `main.bicep` (or `main.tf`) — the reusable blueprint.
2. `parameters.example.json` (or `.tfvars.example`) — safe, generic sample inputs showing both single- and multi-instance configs.