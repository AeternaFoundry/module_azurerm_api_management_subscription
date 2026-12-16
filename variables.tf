variable "api_management_subscriptions" {
  description = <<EOT
Map of api_management_subscriptions, attributes below
Required:
    - api_management_name
    - display_name
    - resource_group_name
Optional:
    - allow_tracing
    - api_id
    - primary_key
    - primary_key_key_vault_id (with primary_key_key_vault_secret_name, reads primary_key from Key Vault instead)
    - primary_key_key_vault_secret_name (with primary_key_key_vault_id, reads primary_key from Key Vault instead)
    - product_id
    - secondary_key
    - secondary_key_key_vault_id (with secondary_key_key_vault_secret_name, reads secondary_key from Key Vault instead)
    - secondary_key_key_vault_secret_name (with secondary_key_key_vault_id, reads secondary_key from Key Vault instead)
    - state
    - subscription_id
    - user_id
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    api_management_name                 = string
    display_name                        = string
    resource_group_name                 = string
    allow_tracing                       = optional(bool)
    api_id                              = optional(string)
    primary_key                         = optional(string)
    primary_key_key_vault_id            = optional(string)
    primary_key_key_vault_secret_name   = optional(string)
    product_id                          = optional(string)
    secondary_key                       = optional(string)
    secondary_key_key_vault_id          = optional(string)
    secondary_key_key_vault_secret_name = optional(string)
    state                               = optional(string)
    subscription_id                     = optional(string)
    user_id                             = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.api_management_subscriptions : (
        (v.primary_key_key_vault_id == null) == (v.primary_key_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both primary_key_key_vault_id and primary_key_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_subscriptions : (
        (v.secondary_key_key_vault_id == null) == (v.secondary_key_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both secondary_key_key_vault_id and secondary_key_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_subscriptions : (
        v.user_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.user_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_subscriptions : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_subscriptions : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_subscriptions : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_subscriptions : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_subscriptions : (
        can(regex("^[0-9a-zA-Z-]{1,50}$", v.api_management_name))
      )
    ])
    error_message = "[from validate.ApiManagementServiceName: must match ^[0-9a-zA-Z-]{1,50}$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_subscriptions : (
        length(v.display_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_subscriptions : (
        v.product_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.product_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_subscriptions : (
        v.api_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.api_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_subscriptions : (
        v.state == null || (contains(["active", "cancelled", "expired", "rejected", "submitted", "suspended"], v.state))
      )
    ])
    error_message = "must be one of: \"active\", \"cancelled\", \"expired\", \"rejected\", \"submitted\", \"suspended\""
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

