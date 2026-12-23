# AZ-104 vs. AI4OpsToolkit Coverage Tracker

A living comparison between the official [Microsoft AZ-104 (Azure Administrator) Study Guide](https://learn.microsoft.com/en-us/credentials/certifications/resources/study-guides/az-104) (**Skills measured as of April 17, 2026**) and what **AI4OpsToolkit** currently covers in reusable Terraform (AzureRM v5.x) modules.

> **Phase 1 Tracker (Azure):** Part of the 3-phase multi-cloud roadmap (Phase 1: Azure → Phase 2: AWS → Phase 3: Google Cloud). Equivalent trackers for AWS and GCP will be added in Phases 2 and 3.
>
> **Last updated:** 2026-12-23 (baseline at commit `67e41bb` — `01-governance-and-identity` complete; modules `02`–`05` not yet implemented)

---

## Status Legend

| Badge | Meaning |
| --- | --- |
| `✅ Covered` | Implemented in a validated Terraform module matching `docs/GUIDELINES.md`. |
| `🟡 Partial` | Baseline or subset implemented; remaining capabilities listed in **Notes / Gap**. |
| `⬜ Not Covered Yet` | Automatable in IaC, planned for a toolkit module, not built yet. |
| `➖ Operational / Exam` | Day-2 ops, portal/CLI action, troubleshooting skill, or alternative IaC format (ARM/Bicep) rather than a Terraform module resource. |

---

## Summary by AZ-104 Domain

| # | AZ-104 Domain | Exam Weight | Toolkit Folder | ✅ Covered | 🟡 Partial | ⬜ Not Covered | ➖ Operational | Total |
| --- | --- | --- | --- | :---: | :---: | :---: | :---: | :---: |
| 1 | Manage Azure identities and governance | 20–25% | [`01-governance-and-identity/`](../01-governance-and-identity/) | 2 | 3 | 8 | 2 | 15 |
| 2 | Implement and manage storage | 15–20% | `02-storage/` *(pending)* | 0 | 0 | 15 | 2 | 17 |
| 3 | Deploy and manage Azure compute resources | 20–25% | `03-compute/` *(pending)* | 0 | 0 | 18 | 6 | 24 |
| 4 | Implement and manage virtual networking | 15–20% | `04-networking/` *(pending — next)* | 0 | 0 | 10 | 3 | 13 |
| 5 | Monitor and maintain Azure resources | 10–15% | `05-monitoring-and-backup/` *(pending)* | 0 | 0 | 9 | 4 | 13 |
| | **Total** | **100%** | | **2** | **3** | **60** | **17** | **82** |

*Of the **65 IaC-automatable objectives** (excluding 17 operational/exam-only items), **2 are Covered**, **3 are Partial**, and **60 are Not Covered Yet**.*

---

## 1. Manage Azure Identities and Governance (20–25%)

**Primary module:** [`01-governance-and-identity/`](../01-governance-and-identity/)

| Sub-area | Official AZ-104 Objective | Status | Toolkit Coverage / Target | Notes / Gap |
| --- | --- | :---: | --- | --- |
| Entra ID users & groups | Create users and groups | `⬜ Not Covered Yet` | Future `azuread` / identity module | Requires `hashicorp/azuread` provider (outside AzureRM v5.x module scope). |
| Entra ID users & groups | Manage user and group properties | `⬜ Not Covered Yet` | Future `azuread` / identity module | Same as above. |
| Entra ID users & groups | Manage licenses in Microsoft Entra ID | `⬜ Not Covered Yet` | Future `azuread` / Graph automation | Tenant-level licensing; evaluate IaC vs. runbook. |
| Entra ID users & groups | Manage external users | `⬜ Not Covered Yet` | Future `azuread` / identity module | Guest/B2B invitations and access lifecycle. |
| Entra ID users & groups | Configure self-service password reset (SSPR) | `➖ Operational / Exam` | Tenant portal config | Configured at Entra tenant level rather than per-workload Terraform. |
| Access to Azure resources | Manage built-in Azure roles | `🟡 Partial` | [`01-governance-and-identity/main.tf`](../01-governance-and-identity/main.tf) | `azurerm_role_assignment.this` assigns built-in roles via `role_definition_name`. Custom roles / role lookup helpers not added. |
| Access to Azure resources | Assign roles at different scopes | `🟡 Partial` | [`01-governance-and-identity/main.tf`](../01-governance-and-identity/main.tf) | Currently scoped to the Resource Group only. Subscription, Management Group, and individual resource scopes not yet covered. |
| Access to Azure resources | Interpret access assignments | `➖ Operational / Exam` | CLI / Portal audit skill | Reading effective permissions & deny assignments (future runbook/AI audit helper possible). |
| Subscriptions & governance | Implement and manage Azure Policy | `⬜ Not Covered Yet` | `01-governance-and-identity/` (extension) | Policy definitions/initiatives/assignments (e.g., allowed regions, required tags) planned for `large` tier. |
| Subscriptions & governance | Configure resource locks | `✅ Covered` | [`01-governance-and-identity/main.tf`](../01-governance-and-identity/main.tf) | `azurerm_management_lock.this` supports `CanNotDelete` (default) and `ReadOnly`, auto-enabled for `prod`, `medium`, and `large`. |
| Subscriptions & governance | Apply and manage tags on resources | `🟡 Partial` | [`01-governance-and-identity/main.tf`](../01-governance-and-identity/main.tf) | `common_tags` (`workload`, `environment`, `instance`, `managedBy`, `costCenter`, `size` + `extra_tags`) applied on RG and exported. Pending rollout to modules `02`–`05` and Azure Policy enforcement. |
| Subscriptions & governance | Manage resource groups | `✅ Covered` | [`01-governance-and-identity/main.tf`](../01-governance-and-identity/main.tf) | `azurerm_resource_group.this` with standardized naming, validation, and outputs. |
| Subscriptions & governance | Manage subscriptions | `⬜ Not Covered Yet` | Future landing-zone module | Subscription vending/aliasing and subscription-level settings. |
| Subscriptions & governance | Manage costs (alerts, budgets, Azure Advisor) | `⬜ Not Covered Yet` | `01-governance-and-identity/` or FinOps module | Consumption budgets, forecast/actual alerts, and Advisor cost recommendations. |
| Subscriptions & governance | Configure management groups | `⬜ Not Covered Yet` | `01-governance-and-identity/` (extension) | `Production` / `Integration` / `Development` hierarchy planned for `large` tier. |

---

## 2. Implement and Manage Storage (15–20%)

**Target module:** `02-storage/` *(not created yet)*

| Sub-area | Official AZ-104 Objective | Status | Toolkit Coverage / Target | Notes / Gap |
| --- | --- | :---: | --- | --- |
| Access to storage | Configure Azure Storage firewalls and virtual networks | `⬜ Not Covered Yet` | `02-storage/` | Default deny (`allow_public_access = false`), VNet rules, and trusted services. |
| Access to storage | Create and use shared access signature (SAS) tokens | `⬜ Not Covered Yet` | `02-storage/` + runbook | Avoid committing tokens; document short-lived / Entra-preferred access patterns. |
| Access to storage | Configure stored access policies | `⬜ Not Covered Yet` | `02-storage/` | Container/share stored access policies for revocable SAS. |
| Access to storage | Manage access keys | `➖ Operational / Exam` | Security policy / Key Vault | Toolkit favors Entra ID auth and disabling shared key access where possible; key rotation is day-2 ops. |
| Access to storage | Configure identity-based access for Azure Files | `⬜ Not Covered Yet` | `02-storage/` | Entra ID / Kerberos / AD DS integration options for SMB shares. |
| Storage accounts | Create and configure storage accounts | `⬜ Not Covered Yet` | `02-storage/` | No-hyphen naming (`st${replace(local.name_suffix, "-", "")}`), TLS 1.2+ enforced. |
| Storage accounts | Configure Azure Storage redundancy | `⬜ Not Covered Yet` | `02-storage/` | T-shirt size mapping (e.g., `LRS` for `small`, `ZRS`/`GRS`/`GZRS` for `medium`/`large`). |
| Storage accounts | Configure object replication | `⬜ Not Covered Yet` | `02-storage/` | Async cross-region blob replication rule toggle. |
| Storage accounts | Configure storage account encryption | `⬜ Not Covered Yet` | `02-storage/` | Microsoft-managed keys default; optional customer-managed keys (CMK) via Key Vault. |
| Storage accounts | Manage data using Azure Storage Explorer and AzCopy | `➖ Operational / Exam` | CLI / Tooling runbook | Data plane transfer tasks rather than Terraform provisioning. |
| Files & Blob Storage | Create and configure a file share in Azure Files | `⬜ Not Covered Yet` | `02-storage/` | Parameterized shares, quotas, and access tiers. |
| Files & Blob Storage | Create and configure a container in Azure Blob Storage | `⬜ Not Covered Yet` | `02-storage/` | Private container access level by default. |
| Files & Blob Storage | Configure storage tiers | `⬜ Not Covered Yet` | `02-storage/` | Hot / Cool / Cold / Archive tier defaults. |
| Files & Blob Storage | Configure soft delete for blobs and containers | `⬜ Not Covered Yet` | `02-storage/` | Retention days scaled by T-shirt size / environment. |
| Files & Blob Storage | Configure snapshots and soft delete for Azure Files | `⬜ Not Covered Yet` | `02-storage/` | Share soft-delete retention and snapshot policy hooks. |
| Files & Blob Storage | Configure blob lifecycle management | `⬜ Not Covered Yet` | `02-storage/` | `azurerm_storage_management_policy` rules for tiering and expiry. |
| Files & Blob Storage | Configure blob versioning | `⬜ Not Covered Yet` | `02-storage/` | Toggleable by tier/workload. |

---

## 3. Deploy and Manage Azure Compute Resources (20–25%)

**Target module:** `03-compute/` *(not created yet)*

> **Note on IaC tools:** AZ-104 tests ARM templates and Bicep, while **AI4OpsToolkit** intentionally standardizes on **Terraform (AzureRM v5.x)**. The five ARM/Bicep objectives are tracked below as `➖ Operational / Exam` so they remain visible for exam prep without duplicating the codebase in two IaC languages.

| Sub-area | Official AZ-104 Objective | Status | Toolkit Coverage / Target | Notes / Gap |
| --- | --- | :---: | --- | --- |
| ARM / Bicep automation | Interpret an ARM template or a Bicep file | `➖ Operational / Exam` | Study / Exam only | Toolkit uses Terraform HCL instead of ARM/Bicep. |
| ARM / Bicep automation | Modify an existing ARM template | `➖ Operational / Exam` | Study / Exam only | Toolkit uses Terraform HCL instead of ARM/Bicep. |
| ARM / Bicep automation | Modify an existing Bicep file | `➖ Operational / Exam` | Study / Exam only | Toolkit uses Terraform HCL instead of ARM/Bicep. |
| ARM / Bicep automation | Deploy resources using an ARM template or Bicep file | `➖ Operational / Exam` | Study / Exam only | Toolkit uses Terraform HCL instead of ARM/Bicep. |
| ARM / Bicep automation | Export a deployment as an ARM template or convert ARM to Bicep | `➖ Operational / Exam` | Study / Exam only | Toolkit uses Terraform HCL instead of ARM/Bicep. |
| Virtual machines | Create a virtual machine | `⬜ Not Covered Yet` | `03-compute/` | Linux/Windows VM options, private IP by default, Key Vault / SSH auth. |
| Virtual machines | Configure encryption at host for Azure VMs | `⬜ Not Covered Yet` | `03-compute/` | Opt-in/tier-based `encryption_at_host_enabled`. |
| Virtual machines | Move a VM to another RG, subscription, or region | `➖ Operational / Exam` | Day-2 ops / Runbook | Migration operation; in IaC you re-deploy or manage state moves. |
| Virtual machines | Manage virtual machine sizes | `⬜ Not Covered Yet` | `03-compute/` | SKU selection driven by T-shirt `size` (`small` / `medium` / `large`). |
| Virtual machines | Manage virtual machine disks | `⬜ Not Covered Yet` | `03-compute/` | Managed OS and data disks, SKU tiers, optional disk encryption sets. |
| Virtual machines | Deploy VMs to availability zones and availability sets | `⬜ Not Covered Yet` | `03-compute/` | Multi-zone redundancy for `medium`/`large`. |
| Virtual machines | Deploy and configure Azure VM Scale Sets (VMSS) | `⬜ Not Covered Yet` | `03-compute/` | Autoscaling rules and rolling upgrades. |
| Containers | Create and manage an Azure Container Registry (ACR) | `⬜ Not Covered Yet` | `03-compute/` | SKU scaling, private endpoint option for `large`. |
| Containers | Provision a container using Azure Container Instances (ACI) | `⬜ Not Covered Yet` | `03-compute/` | Lightweight container option for `small` / labs. |
| Containers | Provision a container using Azure Container Apps | `⬜ Not Covered Yet` | `03-compute/` | Managed container apps + environment. |
| Containers | Manage sizing and scaling for containers (ACI & Container Apps) | `⬜ Not Covered Yet` | `03-compute/` | CPU/memory and min/max replica rules by tier. |
| App Service | Provision an App Service plan | `⬜ Not Covered Yet` | `03-compute/` | OS type and SKU scaled by T-shirt `size`. |
| App Service | Configure scaling for an App Service plan | `⬜ Not Covered Yet` | `03-compute/` | Scale-up / autoscale rules. |
| App Service | Create an App Service | `⬜ Not Covered Yet` | `03-compute/` | Linux/Windows Web App defaults, managed identity enabled. |
| App Service | Configure certificates and TLS for an App Service | `⬜ Not Covered Yet` | `03-compute/` | HTTPS-only, minimum TLS 1.2+, managed/Key Vault certs. |
| App Service | Map an existing custom DNS name to an App Service | `⬜ Not Covered Yet` | `03-compute/` | Custom hostname binding + TXT/CNAME records. |
| App Service | Configure backup for an App Service | `⬜ Not Covered Yet` | `03-compute/` / `05-monitoring-and-backup/` | Scheduled backup to storage account (Standard+ plans). |
| App Service | Configure networking settings for an App Service | `⬜ Not Covered Yet` | `03-compute/` | VNet integration, access restrictions, Private Endpoint toggle. |
| App Service | Configure deployment slots for an App Service | `⬜ Not Covered Yet` | `03-compute/` | Staging/slot swap support for `medium`/`large`. |

---

## 4. Implement and Manage Virtual Networking (15–20%)

**Target module:** `04-networking/` *(not created yet — next up)*

| Sub-area | Official AZ-104 Objective | Status | Toolkit Coverage / Target | Notes / Gap |
| --- | --- | :---: | --- | --- |
| Virtual networks | Create and configure virtual networks and subnets | `⬜ Not Covered Yet` | `04-networking/` | Parameterized CIDR space; T-shirt subnet segmentation (`small` vs. `medium`/`large`). |
| Virtual networks | Create and configure virtual network peering | `⬜ Not Covered Yet` | `04-networking/` | Toggleable spoke-to-hub / multi-VNet peering. |
| Virtual networks | Configure public IP addresses | `⬜ Not Covered Yet` | `04-networking/` | Opt-in only (safe by default), Standard SKU. |
| Virtual networks | Configure user-defined routes (UDRs) | `⬜ Not Covered Yet` | `04-networking/` | Route tables and custom routes for hub/NVA inspection. |
| Virtual networks | Troubleshoot network connectivity | `➖ Operational / Exam` | Day-2 ops / Diagnostics | Uses Network Watcher IP flow verify, next hop, packet capture. |
| Secure network access | Create and configure NSGs and ASGs | `⬜ Not Covered Yet` | `04-networking/` | Baseline least-privilege rules (no broad `*` inbound allows); optional ASGs. |
| Secure network access | Evaluate effective security rules in NSGs | `➖ Operational / Exam` | Day-2 ops / Audit | Inspection skill via Azure Portal / CLI. |
| Secure network access | Implement Azure Bastion | `⬜ Not Covered Yet` | `04-networking/` | Optional `AzureBastionSubnet` + Bastion host toggle (`medium`/`large`). |
| Secure network access | Configure service endpoints for Azure PaaS | `⬜ Not Covered Yet` | `04-networking/` | Optional subnet service endpoints where Private Endpoints aren't used. |
| Secure network access | Configure private endpoints for Azure PaaS | `⬜ Not Covered Yet` | `04-networking/` + `02-storage/` | Dedicated `private-endpoints` subnet + Private DNS integration. |
| DNS & load balancing | Configure Azure DNS | `⬜ Not Covered Yet` | `04-networking/` | Private DNS zones + VNet links; optional public DNS zone. |
| DNS & load balancing | Configure an internal or public load balancer | `⬜ Not Covered Yet` | `04-networking/` | Standard Load Balancer, backend pools, probes, and rules. |
| DNS & load balancing | Troubleshoot load balancing | `➖ Operational / Exam` | Day-2 ops / Diagnostics | Health probes, NSG conflicts, SNAT port exhaustion checks. |

---

## 5. Monitor and Maintain Azure Resources (10–15%)

**Target module:** `05-monitoring-and-backup/` *(not created yet)*

| Sub-area | Official AZ-104 Objective | Status | Toolkit Coverage / Target | Notes / Gap |
| --- | --- | :---: | --- | --- |
| Monitor resources | Interpret metrics in Azure Monitor | `➖ Operational / Exam` | Day-2 ops / Portal | Reading platform metrics and charts. |
| Monitor resources | Configure log settings in Azure Monitor | `⬜ Not Covered Yet` | `05-monitoring-and-backup/` | Log Analytics Workspace + Diagnostic Settings wiring. |
| Monitor resources | Query and analyze logs in Azure Monitor | `➖ Operational / Exam` | Day-2 ops / KQL | Writing KQL queries (could add saved query packs later). |
| Monitor resources | Set up alert rules, action groups, and alert processing rules | `⬜ Not Covered Yet` | `05-monitoring-and-backup/` | Baseline metric/log alerts + notification action groups. |
| Monitor resources | Configure and interpret monitoring via Azure Monitor Insights | `⬜ Not Covered Yet` | `05-monitoring-and-backup/` | VM / Storage / Network Insights via Data Collection Rules (DCRs). |
| Monitor resources | Use Azure Network Watcher and Connection Monitor | `⬜ Not Covered Yet` | `05-monitoring-and-backup/` / `04-networking/` | Watcher enablement, NSG flow logs/VNet flow logs, Connection Monitor tests. |
| Backup & recovery | Create a Recovery Services vault | `⬜ Not Covered Yet` | `05-monitoring-and-backup/` | GRS/ZRS/LRS scaled by T-shirt `size`, soft-delete enabled. |
| Backup & recovery | Create an Azure Backup vault | `⬜ Not Covered Yet` | `05-monitoring-and-backup/` | For blobs, managed disks, PostgreSQL, AKS, etc. |
| Backup & recovery | Create and configure a backup policy | `⬜ Not Covered Yet` | `05-monitoring-and-backup/` | Retention schedules scaled by environment/tier. |
| Backup & recovery | Perform backup and restore operations using Azure Backup | `➖ Operational / Exam` | Day-2 ops / Runbook | Triggering on-demand backups and restores is operational. |
| Backup & recovery | Configure Azure Site Recovery for Azure resources | `⬜ Not Covered Yet` | `05-monitoring-and-backup/` | Region-to-region replication setup for `large` / critical workloads. |
| Backup & recovery | Perform a failover to a secondary region using Site Recovery | `➖ Operational / Exam` | Day-2 ops / DR Drill | Test/planned/unplanned failover runbook. |
| Backup & recovery | Configure and interpret reports and alerts for backups | `⬜ Not Covered Yet` | `05-monitoring-and-backup/` | Backup job failure alerts and diagnostic reporting to Log Analytics. |

---

## How to Keep This Document Updated

Update this file in the same commit whenever you add or change a module:

1. Flip each affected row's **Status** (`⬜ Not Covered Yet` → `🟡 Partial` or `✅ Covered`).
2. Link the exact module file/path in **Toolkit Coverage / Target** and update **Notes / Gap** (what's covered vs. still missing).
3. Recalculate the counts in the **Summary by AZ-104 Domain** table and the total line underneath it.
4. Update the **Last updated** date and commit reference at the top.
5. Check the official [AZ-104 Study Guide](https://learn.microsoft.com/en-us/credentials/certifications/resources/study-guides/az-104) periodically in case Microsoft updates the syllabus.
