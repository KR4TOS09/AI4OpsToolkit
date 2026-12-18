variable "workload" {
  type        = string
  description = "Short workload identifier (lowercase alphanumeric and hyphens only, e.g., core-api, shop, training)."
  validation {
    condition     = can(regex("^[a-z0-9-]+$", var.workload))
    error_message = "workload must contain only lowercase letters, numbers, and hyphens."
  }
}

variable "environment" {
  type        = string
  description = "Target environment: dev, int, or prod."
  validation {
    condition     = contains(["dev", "int", "prod"], var.environment)
    error_message = "environment must be one of: dev, int, prod."
  }
}

variable "location" {
  type        = string
  description = "Full Azure region name (e.g., North Europe, UK South)."
}

variable "region_short" {
  type        = string
  description = "Short lowercase region code for naming (e.g., ne, uks)."
  validation {
    condition     = can(regex("^[a-z0-9]{2,6}$", var.region_short))
    error_message = "region_short must be 2 to 6 lowercase alphanumeric characters."
  }
}

variable "instance" {
  type        = string
  default     = "01"
  description = "Two-digit instance number for multi-instance scaling (e.g., 01, 02)."
  validation {
    condition     = can(regex("^[0-9]{2}$", var.instance))
    error_message = "instance must be a two-digit number string (e.g., 01, 02)."
  }
}

variable "size" {
  type        = string
  default     = "small"
  description = "T-shirt size controlling defaults: small, medium, or large."
  validation {
    condition     = contains(["small", "medium", "large"], var.size)
    error_message = "size must be one of: small, medium, large."
  }
}

variable "cost_center" {
  type        = string
  default     = "personal-lab"
  description = "Cost center tag for billing and chargeback."
}

variable "enable_resource_lock" {
  type        = bool
  default     = null
  description = "Optional override for the resource group lock. Null uses T-shirt/environment defaults."
}

variable "lock_level" {
  type        = string
  default     = "CanNotDelete"
  description = "Lock level: CanNotDelete or ReadOnly."
  validation {
    condition     = contains(["CanNotDelete", "ReadOnly"], var.lock_level)
    error_message = "lock_level must be CanNotDelete or ReadOnly."
  }
}

variable "rbac_assignments" {
  type = map(object({
    role_definition_name = string
    principal_id         = string
    description          = optional(string)
  }))
  default     = {}
  description = "Map of RBAC role assignments keyed by a unique label (e.g., platform-admins)."
}

variable "extra_tags" {
  type        = map(string)
  default     = {}
  description = "Optional additional tags merged with the mandatory baseline."
}