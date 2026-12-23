# AI4OpsToolkit

A generic, reusable, AI-ready Infrastructure as Code (IaC) toolkit built to deploy, govern, and automate cloud architectures of any size—from a single-instance personal lab to a multi-instance enterprise environment.

Grounded in the **Microsoft Azure Administrator (AZ-104)** syllabus for **Phase 1**, and designed with multi-cloud portability in mind to act as the blueprint engine behind a web-based Cloud Control Plane.

## 3-Phase Multi-Cloud Roadmap
Every module contract, guideline, doc, prompt, and skill in this repository is written with multi-cloud expansion in mind:

| Phase | Scope | Status |
| --- | --- | --- |
| **Phase 1** | Build a full working **Azure** toolkit and polish it (grounded in AZ-104) | `In Progress` |
| **Phase 2** | Expand the toolkit with equivalent capabilities for **AWS** | `Planned` |
| **Phase 3** | Build out the toolkit to also manage **Google Cloud (GCP)** | `Planned` |

## Core Principles
All modules follow the strict rules defined in [`docs/GUIDELINES.md`](./docs/GUIDELINES.md):
- **Zero Hardcoding:** 100% parameterized inputs (`workload`, `environment`, `location`, `region_short`, `instance`).
- **T-Shirt Sizing:** One set of modules scaled via `small`, `medium`, or `large` tiers.
- **Safe by Default:** Private-first networking, least-privilege IAM/RBAC, and toggleable deletion protection / locks.
- **Multi-Cloud Ready:** Cloud-agnostic concepts, naming, tagging, and domain boundaries across Azure, AWS, and GCP.
- **AI-Ready Structure:** Every module ships with a consistent anatomy so AI assistants can reliably read, compose, and audit deployments.

## Repository Structure
```text
AI4OpsToolkit/
├── 01-governance-and-identity/    # Management Groups, RBAC, Policies, Locks
├── 02-storage/                    # Storage accounts, lifecycle rules, Private Endpoints
├── 03-compute/                    # VMs, App Services, AKS / Container Apps, Autoscale
├── 04-networking/                 # VNets, Subnets, NSGs, Peering, Private DNS
├── 05-monitoring-and-backup/      # Log Analytics, Alerts, Recovery Services Vaults
├── ai-prompts/                    # System prompts & checklists for generating/auditing IaC
└── docs/                          # Project constitution (GUIDELINES.md), AZ-104 coverage tracker & notes
```

## AZ-104 Coverage
Track what the toolkit currently covers vs. what is still pending against the official Microsoft AZ-104 syllabus in [`docs/AZ-104-COVERAGE.md`](./docs/AZ-104-COVERAGE.md). Update that table whenever a module is added or extended.