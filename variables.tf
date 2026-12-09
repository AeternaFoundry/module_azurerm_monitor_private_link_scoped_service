variable "monitor_private_link_scoped_services" {
  description = <<EOT
Map of monitor_private_link_scoped_services, attributes below
Required:
    - linked_resource_id
    - name
    - resource_group_name
    - scope_name
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    linked_resource_id  = string
    name                = string
    resource_group_name = string
    scope_name          = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.monitor_private_link_scoped_services : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_private_link_scoped_services : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_private_link_scoped_services : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_private_link_scoped_services : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_private_link_scoped_services : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_private_link_scoped_services : (
        (length(v.scope_name) >= 1 && length(v.scope_name) <= 255) && (can(regex("^[a-zA-Z0-9()-_.]*[a-zA-Z0-9_-]$", v.scope_name)))
      )
    ])
    error_message = "all of: must be between 1 and 255 characters; only allows alphanumeric characters, periods, underscores, hyphens and parenthesis and cannot end in a period"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

