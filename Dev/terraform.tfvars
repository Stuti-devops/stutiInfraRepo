root_rg = {
    rg1={
        resource_group_name = "Todoinfra"
        location = "westus"
    }
}
root_stg = {
    stg1={
        storage_account_name = "todoinfrastg"
        resource_group_name = "Todoinfra"
        location = "westus"
        account_tier = "Standard"
        account_replication_type = "LRS"
    }
}
root_vnet = {
    vnet1={
    virtual_network_name= "todovnet"
    resource_group_name = "Todoinfra"
    location = "westus"
    address_space = ["10.0.0.0/16"]
    }
}
root_subnet = {
    subnet1 ={
         subnet_name = "todosbunet"
         resource_group_name = "Todoinfra" 
         virtual_network_name = "todovnet"
         address_prefixes = ["10.0.1.0/24"]
    }
}
