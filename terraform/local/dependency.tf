resource "docker_container" "dependency_first" {
  name  = "terraform-dependency-first"
  image = module.nginx.image_id
}

resource "docker_container" "dependency_second" {
  name  = "terraform-dependency-second"
  image = module.nginx.image_id

  depends_on = [
    docker_container.dependency_first
  ]
}
