data "azurerm_api_management_gateway" "api_management_gateway_lookup" {
  for_each = var.api_management_gateway_lookup

  api_management_id = each.value.api_management_id
  name              = each.value.name

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      read = timeouts.value.read
    }
  }
}

