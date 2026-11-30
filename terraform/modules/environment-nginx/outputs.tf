output "environment" {
  value = var.environment
}

output "container_id" {
  value = docker_container.nginx.id
}

output "network_name" {
  value = docker_network.environment.name
}

output "url" {
  value = "http://localhost:${var.external_port}"
}
