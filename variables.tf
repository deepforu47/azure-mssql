variable "rg_name" {
  description = "name of the resource group"
  type        = string
}
variable "rg_create_enable" {
  type        = bool
  description = "Condition check for RG creation. True will create new resource group."
  default     = false
}

variable "db_version" {
  default     = "12.0"
  type        = string
  description = "MS SQL Database version"
}

variable "location" {
  description = "name of the location of resource group"
  type        = string
}


variable "sql_server_name" {
  description = "name of the sql server"
  type        = string
}

variable "sqldb_attributes" {
  type = list(object({
    name                     = string
    sku_name                 = string
    license_type             = string
    tde_enabled              = bool
    ledger_enabled           = optional(bool, false)
    zone_redundant           = optional(bool, false)
    max_size_gb              = string
    storage_account_type     = string
    audit_enabled            = optional(bool, true)
    elastic_pool_id          = optional(string, null)
    immutable_backups_enabled= optional(bool, false)
  }))
  description = <<EOT
  Attributes of the sql db(s) to be deployed per sql server:
  Name of the SQL server
  Sku name of the sql server
  Zone Redundant, Whether or not this database is zone redundant, which means the replicas of this database will be spread across multiple availability zones.
  License type
  Is TDE enabled
  Max storage size (In GB)
  Storage Account type
  Retention days
  Weekly retention
  Week of the year"
EOT
  default     = null
}

variable "tags" {
  description = "Resource tags"
  type        = map(any)
}
variable "create_resource" {
  description = "Does the resource needed to be created?"
  default     = true
  type        = bool
}

variable "usage" {
  description = "value of subtag useage "
  default     = "DataMigration"
  type        = string
}

variable "owner" {
  description = "value of subtag owner"
  default     = "DataTeam"
  type        = string
}

variable "type_of_data" {
  description = "value of subtag owner"
  default     = "Migration"
  type        = string
}

variable "admin_login" {
  description = "admin username"
  type        = string
  sensitive   = true
}

variable "admin_password" {
  description = "admin password"
  type        = string
  sensitive   = true
}

variable "ledger_enabled" {
  description = "true to enable sql db ledger"
  type        = bool
  default     = false
}
