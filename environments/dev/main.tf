module "rg" {
  source   = "../../modules/azurerm_resource_group"
  name     = "rg-lz-${var.environment}-01"
  location = var.location
  tags     = var.tags
}

module "vnet" {
  source              = "../../modules/azurerm_virtual_network"
  name                = "vnet-lz-${var.environment}-01"
  location            = var.location
  resource_group_name = module.rg.name
  address_space       = var.vnet_address_space
  tags                = var.tags
}

module "frontend_subnet" {
  source               = "../../modules/azurerm_subnet"
  name                 = "snet-frontend-${var.environment}"
  resource_group_name  = module.rg.name
  virtual_network_name = module.vnet.name
  address_prefixes     = ["10.10.1.0/24"]
}

module "backend_subnet" {
  source               = "../../modules/azurerm_subnet"
  name                 = "snet-backend-${var.environment}"
  resource_group_name  = module.rg.name
  virtual_network_name = module.vnet.name
  address_prefixes     = ["10.10.2.0/24"]
}

module "database_subnet" {
  source               = "../../modules/azurerm_subnet"
  name                 = "snet-database-${var.environment}"
  resource_group_name  = module.rg.name
  virtual_network_name = module.vnet.name
  address_prefixes     = ["10.10.3.0/24"]
}
