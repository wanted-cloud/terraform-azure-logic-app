data "azurerm_service_plan" "this" {
  name                = var.service_plan_name
  resource_group_name = var.service_plan_resource_group_name != "" ? var.service_plan_resource_group_name : data.azurerm_resource_group.this.name
}