# azure-infra-baseline — outputs.tf

output "resource_group_name" {
  description = "Name of the provisioned resource group"
  value       = azurerm_resource_group.main.name
}

output "vnet_id" {
  description = "Resource ID of the virtual network"
  value       = azurerm_virtual_network.main.id
}

output "vnet_name" {
  description = "Name of the virtual network"
  value       = azurerm_virtual_network.main.name
}

output "subnet_ids" {
  description = "Resource IDs for each subnet"
  value = {
    management = azurerm_subnet.management.id
    workloads  = azurerm_subnet.workloads.id
    dmz        = azurerm_subnet.dmz.id
  }
}

output "nsg_ids" {
  description = "Resource IDs for each network security group"
  value = {
    management = azurerm_network_security_group.management.id
    workloads  = azurerm_network_security_group.workloads.id
    dmz        = azurerm_network_security_group.dmz.id
  }
}
