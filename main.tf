resource "azurerm_storage_data_lake_gen2_filesystem" "storage_data_lake_gen2_filesystems" {
  for_each = var.storage_data_lake_gen2_filesystems

  name                     = each.value.name
  storage_account_id       = each.value.storage_account_id
  default_encryption_scope = each.value.default_encryption_scope
  group                    = each.value.group
  owner                    = each.value.owner
  properties               = each.value.properties

  dynamic "ace" {
    for_each = each.value.ace != null ? each.value.ace : []
    content {
      id          = ace.value.id
      permissions = ace.value.permissions
      scope       = ace.value.scope
      type        = ace.value.type
    }
  }

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

