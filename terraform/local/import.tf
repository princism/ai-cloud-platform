resource "docker_container" "import_demo" {
  name  = "terraform-import-demo"
  image = "nginx:alpine"
  env   = []
}
