# Virtual Machine
resource "azurerm_linux_virtual_machine" "main" {
  name                            = "react-app-vm"
  resource_group_name             = azurerm_resource_group.main.name
  location                        = azurerm_resource_group.main.location
  size                            = "Standard_D2s_v3"
  admin_username                  = "azureuser"
  admin_password                  = "Azure@12345678"
  disable_password_authentication = false

  network_interface_ids = [
    azurerm_network_interface.main.id,
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-focal"
    sku       = "20_04-lts"
    version   = "latest"
  }
}

# Outputs
output "public_ip_address" {
  value       = azurerm_public_ip.main.ip_address
  description = "Public IP of the VM"
}

output "ssh_command" {
  value       = "ssh azureuser@${azurerm_public_ip.main.ip_address}"
  description = "SSH command to connect"
}

output "app_url" {
  value       = "http://${azurerm_public_ip.main.ip_address}"
  description = "React app URL"
}
