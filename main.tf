
#------------------------------------------------
# SQL Server Resource Group
#------------------------------------------------
resource "azurerm_resource_group" "rg" {
  count    = var.rg_create_enable ? 1 : 0
  name     = var.rg_name
  location = var.location
  tags     = local.tags
}

resource "azurerm_mssql_server" "sql_server" {
  name                                     = var.sql_server_name
  resource_group_name                      = var.rg_create_enable ? azurerm_resource_group.rg[0].name : var.rg_name
  location                                 = var.location
  version                                  = var.db_version
  public_network_access_enabled            = false
#   primary_user_assigned_identity_id        = azurerm_user_assigned_identity.usr_idnty.id
  administrator_login                      = var.admin_login
  administrator_login_password             = var.admin_password
  tags = local.tags
}

#------------------------------------------------
# MS SQL Database
#------------------------------------------------
resource "azurerm_mssql_database" "sql_db" {
  for_each                            = { for att in var.sqldb_attributes : att.name => att }
  name                                = each.value["name"]
  server_id                           = azurerm_mssql_server.sql_server.id
  sku_name                            = each.value["sku_name"]
  license_type                        = each.value["license_type"]
  transparent_data_encryption_enabled = each.value["tde_enabled"]
  max_size_gb                         = each.value["max_size_gb"]
  storage_account_type                = each.value["storage_account_type"]
  zone_redundant                      = each.value["zone_redundant"]
  ledger_enabled                      = each.value["ledger_enabled"]
  elastic_pool_id                     = each.value["elastic_pool_id"]
  tags                                = merge({ "DB_Name" = each.value["name"] }, local.tags)
  short_term_retention_policy {
    retention_days = 7
  }
  depends_on = [azurerm_mssql_server.sql_server]
}

resource "azapi_update_resource" "ltrp" {
  for_each = azurerm_mssql_database.sql_db

  type      = "Microsoft.Sql/servers/databases/backupLongTermRetentionPolicies@2024-11-01-preview"
  name      = "default"
  parent_id = each.value.id  
  body = {
    properties = {
      weeklyRetention              = "P1W"
      weekOfYear                   = 1
      timeBasedImmutability        = "Enabled"
      timeBasedImmutabilityMode    = "Unlocked"
    }
  }

  depends_on = [
    azurerm_mssql_database.sql_db
  ]
}


resource "azurerm_mssql_server_transparent_data_encryption" "tde" {
  server_id = azurerm_mssql_server.sql_server.id
}