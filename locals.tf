locals {
  tags = merge({ "Usage" = var.usage, "Owner" = var.owner, "TypeOfData" = var.type_of_data }, var.tags)
}
