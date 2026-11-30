terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 4.2.0"
    }
  }
}

provider "docker" {}

module "nginx" {
  source = "../../modules/environment-nginx"

  environment   = "prod"
  external_port = 8183
}

output "url" {
  value = module.nginx.url
}

output "container_id" {
  value = module.nginx.container_id
}

output "network_name" {
  value = module.nginx.network_name
}
