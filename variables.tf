variable "storage_data_lake_gen2_filesystems" {
  description = <<EOT
Map of storage_data_lake_gen2_filesystems, attributes below
Required:
    - name
    - storage_account_id
Optional:
    - default_encryption_scope
    - group
    - owner
    - properties
    - ace (block):
        - id (optional)
        - permissions (required)
        - scope (optional)
        - type (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name                     = string
    storage_account_id       = string
    default_encryption_scope = optional(string)
    group                    = optional(string)
    owner                    = optional(string)
    properties               = optional(map(string))
    ace = optional(list(object({
      id          = optional(string)
      permissions = string
      scope       = optional(string)
      type        = string
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.storage_data_lake_gen2_filesystems : (
        (can(regex("^\\$root$|^[0-9a-z-]+$", v.name))) && (length(v.name) >= 3 && length(v.name) <= 63) && (!can(regex("^-", v.name)))
      )
    ])
    error_message = "all of: only lowercase alphanumeric characters and hyphens allowed; must be between 3 and 63 characters; cannot begin with a hyphen"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_data_lake_gen2_filesystems : (
        can(regex("^(/[^/]+/[^/]+)+$", v.storage_account_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_data_lake_gen2_filesystems : (
        v.default_encryption_scope == null || (can(regex("^[0-9a-zA-Z]{4,63}$", v.default_encryption_scope)))
      )
    ])
    error_message = "must be alphanumeric, and between 4 to 63 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_data_lake_gen2_filesystems : (
        v.owner == null || ((can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.owner))) || (contains(["$superuser"], v.owner)))
      )
    ])
    error_message = "any of: must be a valid UUID; must be one of: \"$superuser\""
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_data_lake_gen2_filesystems : (
        v.group == null || ((can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.group))) || (contains(["$superuser"], v.group)))
      )
    ])
    error_message = "any of: must be a valid UUID; must be one of: \"$superuser\""
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_data_lake_gen2_filesystems : (
        v.ace == null || alltrue([for item in v.ace : (item.scope == null || (contains(["default", "access"], item.scope)))])
      )
    ])
    error_message = "must be one of: \"default\", \"access\""
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_data_lake_gen2_filesystems : (
        v.ace == null || alltrue([for item in v.ace : (contains(["user", "group", "mask", "other"], item.type))])
      )
    ])
    error_message = "must be one of: \"user\", \"group\", \"mask\", \"other\""
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_data_lake_gen2_filesystems : (
        v.ace == null || alltrue([for item in v.ace : (item.id == null || (can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", item.id))))])
      )
    ])
    error_message = "must be a valid UUID"
  }
  # Note: 4 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

