output "nomad_server_public_ips" {
  description = "Public IPs of the Nomad server nodes"
  value       = module.nomad_cluster.server_public_ips
}
output "nomad_client_public_ips" {
  description = "Public IPs of the Nomad client nodes"
  value       = module.nomad_cluster.client_public_ips
}
