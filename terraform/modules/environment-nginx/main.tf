terraform {
  required_providers {
    docker = {
      source = "kreuzwerker/docker"
    }
  }
}

data "docker_image" "nginx" {
  name = "nginx:alpine"
}

resource "docker_network" "environment" {
  name   = "terraform-env-${var.environment}-network"
  driver = "bridge"
}

resource "docker_container" "nginx" {
  name  = "terraform-env-${var.environment}-nginx"
  image = data.docker_image.nginx.id

  networks_advanced {
    name = docker_network.environment.name
  }

  ports {
    internal = 80
    external = var.external_port
    ip       = "127.0.0.1"
  }
}
