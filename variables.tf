variable "resourceexplorer2_indices" {
  description = <<EOT
Map of resourceexplorer2_indices, attributes below
Required:
    - type
Optional:
    - region
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - update (optional)
EOT

  type = map(object({
    type   = string
    region = optional(string)
    tags   = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      update = optional(string)
    }))
  }))
}

