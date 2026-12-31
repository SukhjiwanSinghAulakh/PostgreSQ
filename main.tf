# PostgreSQL Flexible Server
resource "azurerm_postgresql_flexible_server" "postgresql" {
  for_each = var.postgresql_servers

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location

  version = each.value.version

  administrator_login = data.azurerm_key_vault_secret.postgresql["username"].value

  administrator_password = data.azurerm_key_vault_secret.postgresql["password"].value

  sku_name     = each.value.sku_name
  storage_mb   = each.value.storage_mb
  storage_tier = each.value.storage_tier

  backup_retention_days        = each.value.backup_retention_days
  geo_redundant_backup_enabled = each.value.geo_redundant_backup_enabled

  public_network_access_enabled = true

  tags = each.value.tags
}

# PostgreSQL Database
resource "azurerm_postgresql_flexible_server_database" "database" {
  for_each = {
    for item in flatten([
      for server_key, server in var.postgresql_servers : [
        for db_key, db in server.databases : {
          key        = "${server_key}-${db_key}"
          server_key = server_key
          name       = db.name
          charset    = db.charset
          collation  = db.collation
        }
      ]
    ]) : item.key => item
  }

  name      = each.value.name
  server_id = azurerm_postgresql_flexible_server.postgresql[each.value.server_key].id

  charset   = each.value.charset
  collation = each.value.collation
}