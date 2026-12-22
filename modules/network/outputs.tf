output "subnet_id" {
  value = azurerm_subnet.main.id

  depends_on = [
    azurerm_subnet_network_security_group_association.main
  ]
}

output "public_ip_id" {
  value = azurerm_public_ip.main.id
}

output "public_ip_address" {
  value = azurerm_public_ip.main.ip_address
}

output "fqdn" {
  value = azurerm_public_ip.main.fqdn
}