resource "azurerm_resource_group" "rg" {
  name     = "${local.resource_group_name}-rg"
  location = var.location
}

module "network" {
  source = "git::ssh://git@github.com/DevvratDhiman/terraform-3tier-modules.git//modules/network?ref=v1.1.0"

  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  vnet_name           = var.vnet_name
  vnet_address_space  = var.vnet_address_space
  enable_nat          = local.enable_nat
  subnets             = var.subnets
}
module "web" {
  source = "git::ssh://git@github.com/DevvratDhiman/terraform-3tier-modules.git//modules/web?ref=v1.1.6"

  public_ip_name      = var.public_ip_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.location
  nsg_name            = local.nsg_name
  interface_name      = local.interface_name
  public_name         = local.public_name
  subnet_id           = module.network.subnet_ids["web"]
  virtual_name        = local.virtual_name
  vm_size             = var.vm_size
  admin_username      = local.admin_username

  admin_ssh_key = var.admin_ssh_key
  private_key   = var.private_key
}

module "back" {
  source = "git::ssh://git@github.com/DevvratDhiman/terraform-3tier-modules.git//modules/backend?ref=v1.1.0"

  vm_name             = local.virtual_name
  nsg_name            = local.nsg_name
  location            = var.location
  resource_group_name = azurerm_resource_group.rg.name
  web_subnet_prefix   = var.subnets["web"].address_prefix
  nic_name            = local.interface_name
  ip_config_name      = local.basic_ip_config_name
  subnet_id           = module.network.subnet_ids["backend"]
  vm_size             = var.vm_size
  admin_username      = local.admin_username
  admin_ssh_key       = var.admin_ssh_key
}

module "databa" {
  source = "git::ssh://git@github.com/DevvratDhiman/terraform-3tier-modules.git//modules/database?ref=v1.1.5"

  vm_name             = local.virtual_name
  nsg_name            = local.nsg_name
  location            = var.location
  resource_group_name = azurerm_resource_group.rg.name
  back_subnet_prefix  = var.subnets["backend"].address_prefix
  nic_name            = local.interface_name
  ip_config_name      = local.basic_ip_config_name
  subnet_id           = module.network.subnet_ids["backend"]
  vm_size             = var.vm_size
  admin_username      = local.admin_username
  admin_ssh_key       = var.admin_ssh_key
}
