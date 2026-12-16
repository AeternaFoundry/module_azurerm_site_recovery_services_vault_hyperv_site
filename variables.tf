variable "site_recovery_services_vault_hyperv_sites" {
  description = <<EOT
Map of site_recovery_services_vault_hyperv_sites, attributes below
Required:
    - name
    - recovery_vault_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    name              = string
    recovery_vault_id = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.site_recovery_services_vault_hyperv_sites : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.site_recovery_services_vault_hyperv_sites : (
        can(regex("^(/[^/]+/[^/]+)+$", v.recovery_vault_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

