variable "servicebus_topic_lookup" {
  description = <<EOT
Map of servicebus_topic_lookup, attributes below
Required:
    - name
    - namespace_id
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    name         = string
    namespace_id = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.servicebus_topic_lookup : (
        can(regex("^[a-zA-Z0-9]([-._~/a-zA-Z0-9]{0,258}[a-zA-Z0-9])?$", v.name))
      )
    ])
    error_message = "The topic name can contain only letters, numbers, periods, hyphens, tildas, forward slashes and underscores. The namespace must start with a letter or number, and it must end with a letter or number and be less then 260 characters long."
  }
  validation {
    condition = alltrue([
      for k, v in var.servicebus_topic_lookup : (
        can(regex("^(/[^/]+/[^/]+)+$", v.namespace_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

