module "createrg" {
    source = "../Module/azurerm_resource_group"
    child_rg = var.root_rg
  
}
module "createstg" {
    depends_on = [ module.createrg ]
    source = "../Module/azurerm_storage_Account"
    child_stg = var.root_stg
  
}
module "createvnet" {
    depends_on = [ module.createrg ]
    source = "../Module/azurerm_virtual_network"
    child_vnet = var.root_vnet
}
module "createsubnet" {
    depends_on = [ module.createrg,module.createvnet ]
    source = "../Module/azurerm_subnet"
    child_subnet = var.root_subnet
  
}
  
