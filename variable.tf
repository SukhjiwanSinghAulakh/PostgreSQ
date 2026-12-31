# Key Vault Name
variable "key_vault_name" {
  description = "Existing Key Vault name"
  type        = string
}

# Key Vault Resource Group
variable "key_vault_resource_group_name" {
  description = "Existing Key Vault resource group"
  type        = string
}

# PostgreSQL Username Secret
variable "postgresql_username_secret_name" {
  description = "Key Vault username secret name"
  type        = string
}

# PostgreSQL Password Secret
variable "postgresql_password_secret_name" {
  description = "Key Vault password secret name"
  type        = string
}

# PostgreSQL Flexible Server Configuration
variable "postgresql_servers" {
  description = "PostgreSQL Flexible Server configuration"

  type = map(object({

    name                = string
    resource_group_name = string
    location            = string

    version = string

    sku_name     = string
    storage_mb   = number
    storage_tier = string

    backup_retention_days        = number
    geo_redundant_backup_enabled = bool

    tags = optional(map(string), {})

    databases = map(object({
      name      = string
      charset   = optional(string, "UTF8")
      collation = optional(string, "en_US.utf8")
    }))
  }))
}