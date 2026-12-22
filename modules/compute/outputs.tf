output "vm_id" {
  value = azurerm_linux_virtual_machine.main.id
}

output "vm_name" {
  value = azurerm_linux_virtual_machine.main.name
}

output "extension_id" {
  value = azurerm_virtual_machine_extension.install_app.id
}