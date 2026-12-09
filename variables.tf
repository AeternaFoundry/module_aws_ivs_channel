variable "ivs_channels" {
  description = <<EOT
Map of ivs_channels, attributes below
Optional:
    - authorized
    - latency_mode
    - name
    - recording_configuration_arn
    - region
    - tags
    - tags_all
    - type
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - update (optional)
EOT

  type = map(object({
    authorized                  = optional(bool)
    latency_mode                = optional(string)
    name                        = optional(string)
    recording_configuration_arn = optional(string)
    region                      = optional(string)
    tags                        = optional(map(string))
    tags_all                    = optional(map(string))
    type                        = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      update = optional(string)
    }))
  }))
  # Note: 4 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

