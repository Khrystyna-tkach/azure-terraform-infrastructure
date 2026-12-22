output "public_ip" {
  value = module.network.public_ip_address
}

output "fqdn" {
  value = module.network.fqdn
}

output "application_url" {
  value = "http://${module.network.public_ip_address}:8080"
}

output "vm_name" {
  value = module.compute.vm_name
}

output "storage_account_name" {
  value = module.storage.storage_account_name
}