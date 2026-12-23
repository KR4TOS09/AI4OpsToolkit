# AI 4 Ops Toolkit — Project Guidelines

These guidelines are the constitution for every blueprint, template, prompt, skill, and document in this repository. All modules must follow these rules so they can seamlessly scale from a **single-instance personal lab** to a **multi-instance enterprise environment**—and extend cleanly across **Azure, AWS, and Google Cloud**.

---

## 1. Zero Hardcoding (100% Parameterized)
- **No baked-in names, IPs, regions, or IDs.** Every module must accept inputs (`workload`, `environment`, `location`, `region_short`, `instance`) through Terraform variables with validation blocks.
- **No secrets in code.** Pass secrets via Key Vault references or pipeline environment variables—never in `.tf` files or `.tfvars.example` files.
- **Downstream wiring.** Every module after `01-governance-and-identity` accepts `resource_group_name` and `location` as inputs rather than creating its own resource group.

## 2. Terraform & Provider Standards
- **Terraform core:** `required_version = ">= 1.6.0"`
- **Azure provider:** `hashicorp/azurerm` constrained to `version = "~> 5.16"` (AzureRM v5.x).
- **No provider blocks in modules:** Never place `provider "azurerm" {}` inside reusable modules; keep provider configuration in root callers.
- **Local validation:** Every module must pass `terraform init -backend=false` and `terraform validate` cleanly.

## 3. Standardized Naming Convention
Use one predictable formula everywhere so resources sort cleanly and automation tools (including the Cloud Control Plane) can parse them automatically:

```text
<resource-type>-<workload>-<environment>-<region_short>-<instance>
```

- **Terraform local:** `name_suffix = "${var.workload}-${var.environment}-${var.region_short}-${var.instance}"`
- **Single-instance example:** `vnet-shop-prod-ne-01`, `rg-shop-prod-ne-01`
- **Multi-instance example:** `vnet-erp-prod-ne-01`, `vnet-erp-prod-ne-02`, `vnet-erp-int-ne-01`
- **No-hyphen resources (e.g., Storage Accounts):** `st<workload><environment><region_short><instance>` via `st${replace(local.name_suffix, "-", "")}` (e.g., `stshopprodne01`)

## 4. Composable "T-Shirt Size" Scaling
Do not build separate codebases for "small" vs. "enterprise." Build **one set of modules** controlled by the `size` variable (`small` | `medium` | `large`):

- **Small / Single-Instance (`size = "small"`):** Basic SKUs, single-instance footprint, minimal redundancy, and optional resource locks off by default in `dev`/`int` for quick teardown.
- **Standard / Multi-Instance (`size = "medium"`):** Multi-instance ready, segmented subnets (`Frontend`, `Backend`, `Business`), baseline NSGs, RBAC groups, baseline monitoring, and `CanNotDelete` locks on by default.
- **Enterprise (`size = "large"` or `environment = "prod"`):** Hub-and-spoke networking, Management Group hierarchy (`Production`, `Integration`, `Development`), private endpoints, geo-redundant storage/backups, strict hardening/Azure Policies, and locks on by default.

## 5. Mandatory Tagging Baseline (`common_tags`)
Every taggable resource deployed by this toolkit must apply this minimum tag map (merged with `extra_tags`) for cost tracking and automated governance:

- `workload` (e.g., `core-api`, `shop`, `training`)
- `environment` (`dev` | `int` | `prod`)
- `instance` (two-digit string, e.g., `01`, `02`)
- `managedBy` (`ai4ops-terraform`)
- `costCenter` (e.g., `personal-lab`, `client-a`)
- `size` (`small` | `medium` | `large`)

## 6. Safe by Default (Least Privilege & Opt-In Exposure)
- **Private first:** Storage, databases, and internal services default to no public access unless explicitly overridden (`allow_public_access = false`).
- **Locks as a toggle:** `enable_resource_lock` defaults to `null`, resolving to `true` for `prod`, `medium`, and `large`, and `false` for `small` in `dev`/`int`. Supported lock levels: `CanNotDelete` (default) or `ReadOnly`.
- **Least privilege & transport security:** Use least-privilege RBAC roles, avoid overly broad `*` inbound allow rules on NSGs, and enforce TLS 1.2+ and encryption at rest where supported.
- **Idempotent modules:** Running the same module twice must never break or duplicate resources.

## 7. Consistent Module Anatomy
Every folder under `01` through `05` must contain the same 5 files:

1. `main.tf` — Terraform/provider version constraints, `locals` (`name_suffix`, `common_tags`), and resource definitions (no `provider` block).
2. `variables.tf` — Typed, described inputs with `validation` blocks (`workload`, `environment`, `location`, `region_short`, `instance`, `size`, etc.).
3. `outputs.tf` — Exported IDs, names, and metadata needed by downstream modules and the Cloud Control Plane.
4. `terraform.tfvars.example` — Safe, generic sample inputs showing both single- and multi-instance configs (no secrets or real IDs).
5. `README.md` — Summary, **AI Prompt Header**, T-shirt size behavior, and quick-check commands (`terraform init -backend=false` and `terraform validate`). For PowerShell 5.1, put commands on separate lines or chain with `;` instead of `&&`.

## 8. 3-Phase Multi-Cloud Roadmap & Portability Rule
AI4OpsToolkit is intentionally built in three phases so we prove and polish the pattern on one cloud before expanding:

- **Phase 1 — Azure (Current):** Build a complete, polished Azure toolkit grounded in the AZ-104 syllabus (`hashicorp/azurerm ~> 5.16`). Track progress in [`docs/AZ-104-COVERAGE.md`](./AZ-104-COVERAGE.md).
- **Phase 2 — AWS:** Expand the toolkit with equivalent modules covering the same 5 capability domains (`01`–`05`) using AWS best practices and Terraform `hashicorp/aws`.
- **Phase 3 — Google Cloud (GCP):** Build out the toolkit to manage Google Cloud across the same 5 capability domains (`01`–`05`) using GCP best practices and Terraform `hashicorp/google`.

**Rule for all modules, docs, prompts, and skills:** Always keep multi-cloud in mind.
- **Keep core contracts cloud-agnostic:** Preserve consistent concepts across clouds (`workload`, `environment`, `location`, `region_short`, `instance`, `size`, `common_tags`, safe-by-default security, and the 5-file module anatomy).
- **Isolate provider specifics:** Put provider-only resources, SKUs, and syntax inside each cloud's module layer (e.g., future `aws/` and `gcp/` equivalents or provider folders) rather than baking Azure assumptions into shared docs, prompts, or skills.
- **Update the phase tracker in the same commit:** Whenever a module is added or extended, update its corresponding coverage tracker (`docs/AZ-104-COVERAGE.md` in Phase 1; AWS and GCP trackers in Phases 2 and 3).

### Cross-Cloud Domain Mapping (Reference)
| Domain | Phase 1: Azure | Phase 2: AWS | Phase 3: Google Cloud |
| --- | --- | --- | --- |
| `01-governance-and-identity` | Management Groups, RGs, RBAC, Policy, Locks, Tags | Organizations/OUs, Accounts, IAM, SCPs, Tag Policies | Org/Folders/Projects, IAM, Org Policies, Liens, Labels |
| `02-storage` | Storage Accounts, Blob, Azure Files, Private Endpoints | S3, EFS, Lifecycle, VPC Endpoints / Bucket Policies | Cloud Storage, Filestore, Lifecycle, VPC Service Controls |
| `03-compute` | VMs/VMSS, App Service, ACR/ACI/Container Apps | EC2/ASG, Elastic Beanstalk/App Runner, ECR/ECS | Compute Engine/MIGs, Cloud Run, Artifact Registry |
| `04-networking` | VNets, Subnets, NSGs, Peering, Private DNS, LB | VPCs, Subnets, Security Groups/NACLs, Peering, Route 53, ELB | VPCs, Subnets, Firewall Rules, Peering, Cloud DNS, Cloud LB |
| `05-monitoring-and-backup` | Azure Monitor, Log Analytics, Recovery Services / Backup Vault | CloudWatch, EventBridge, AWS Backup, DRS | Cloud Monitoring/Logging, Alerts, Backup and DR Service |