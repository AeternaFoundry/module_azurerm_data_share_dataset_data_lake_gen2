variable "data_share_dataset_data_lake_gen2s" {
  description = <<EOT
Map of data_share_dataset_data_lake_gen2s, attributes below
Required:
    - file_system_name
    - name
    - share_id
    - storage_account_id
Optional:
    - file_path
    - folder_path
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    file_system_name   = string
    name               = string
    share_id           = string
    storage_account_id = string
    file_path          = optional(string)
    folder_path        = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.data_share_dataset_data_lake_gen2s : (
        can(regex("^[\\w-]{2,90}$", v.name))
      )
    ])
    error_message = "Dataset name can only contain number, letters, - and _, and must be between 2 and 90 characters long."
  }
  validation {
    condition = alltrue([
      for k, v in var.data_share_dataset_data_lake_gen2s : (
        can(regex("^(/[^/]+/[^/]+)+$", v.share_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_share_dataset_data_lake_gen2s : (
        can(regex("^(/[^/]+/[^/]+)+$", v.storage_account_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_share_dataset_data_lake_gen2s : (
        length(v.file_system_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_share_dataset_data_lake_gen2s : (
        v.file_path == null || (length(v.file_path) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_share_dataset_data_lake_gen2s : (
        v.folder_path == null || (length(v.folder_path) > 0)
      )
    ])
    error_message = "must not be empty"
  }
}

