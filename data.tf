# Existing Resource Group
data "azurerm_resource_group" "postgresql" {
  for_each = var.postgresql_servers

  name = each.value.resource_group_name
}

# Existing Key Vault
data "azurerm_key_vault" "existing" {
  name                = var.key_vault_name
  resource_group_name = var.key_vault_resource_group_name
}

# Existing Key Vault Secrets
data "azurerm_key_vault_secret" "postgresql" {
  for_each = {
    username = var.postgresql_username_secret_name
    password = var.postgresql_password_secret_name
  }

  name         = each.value
  key_vault_id = data.azurerm_key_vault.existing.id
}