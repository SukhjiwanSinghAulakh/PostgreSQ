# PostgreSQL Server IDs
output "postgresql_server_ids" {
  description = "PostgreSQL Flexible Server IDs"

  value = {
    for key, server in azurerm_postgresql_flexible_server.postgresql :
    key => server.id
  }
}

# PostgreSQL Server Names
output "postgresql_server_names" {
  description = "PostgreSQL Flexible Server names"

  value = {
    for key, server in azurerm_postgresql_flexible_server.postgresql :
    key => server.name
  }
}

# PostgreSQL Server FQDN
output "postgresql_server_fqdns" {
  description = "PostgreSQL Flexible Server FQDNs"

  value = {
    for key, server in azurerm_postgresql_flexible_server.postgresql :
    key => server.fqdn
  }
}

# PostgreSQL Server Location
output "postgresql_server_locations" {
  description = "PostgreSQL server locations"

  value = {
    for key, server in azurerm_postgresql_flexible_server.postgresql :
    key => server.location
  }
}

# PostgreSQL Database IDs
output "postgresql_database_ids" {
  description = "PostgreSQL database IDs"

  value = {
    for key, database in azurerm_postgresql_flexible_server_database.database :
    key => database.id
  }
}

# PostgreSQL Database Names
output "postgresql_database_names" {
  description = "PostgreSQL database names"

  value = {
    for key, database in azurerm_postgresql_flexible_server_database.database :
    key => database.name
  }
}