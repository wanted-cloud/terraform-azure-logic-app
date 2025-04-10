/*
 * # wanted-cloud/terraform-azure-logic-app
 * 
 * Terraform building block module helping you manage Azure Logic Application.
 */

resource "azurerm_logic_app_standard" "this" {
  name     = var.name
  location = var.location != "" ? var.location : data.azurerm_resource_group.this.location

  resource_group_name        = data.azurerm_resource_group.this.name
  app_service_plan_id        = data.azurerm_app_service_plan.this.id
  storage_account_name       = data.azurerm_storage_account.this.name
  storage_account_access_key = data.azurerm_storage_account.this.primary_access_key

  app_settings = {
    "FUNCTIONS_WORKER_RUNTIME"     = "node"
    "WEBSITE_NODE_DEFAULT_VERSION" = "~18"
  }
}