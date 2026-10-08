locals {
  resource_group_name = "${var.project_name}-prod"

  basic_ip_config_name = "ip-conf"
  nsg_name             = "nsg-prod"
  interface_name       = "nic-prod"
  public_name          = "ipconfig-prod"
  admin_username       = "azureuser"
  virtual_name         = "virtua"

  enable_nat = true
}