terraform{
        required_providers{

        azurerm ={
            source = "hashicorp/azurerm"
            version = "4.34.0"
        }
    }
     backend "azurerm" {
    resource_group_name  = "stutiRgfrpipeline"       # Replace with your resource group name
    storage_account_name = "stutipipelinestg"       # Replace with your storage account name
    container_name       = "stutipipelinecontainer"               # Replace with your container name
    key                  = "stutipipeline.tfstate"      # Path to the state file in the container
       
  }
}


provider "azurerm" {
    features {
      
    }
    subscription_id = "2f58bc69-5c25-4e57-96df-4f99e2da2be7"
  # Configuration options
}

