subnets = {
  web = {
    address_prefix = "10.0.1.0/24"
  }
  backend = {
    address_prefix = "10.0.2.0/24"
  }
  db = {
    address_prefix = "10.0.3.0/24"
  }
}
vnet_name          = "vnet-chatapp"
vnet_address_space = "10.0.0.0/16"
project_name       = "3tier-app"
location           = "Malaysia West"

#web

public_ip_name = "public_ip_web"
vm_size        = "Standard_B2ats_v2"

