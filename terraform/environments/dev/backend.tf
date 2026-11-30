terraform {
  backend "pg" {
    conn_str    = "postgres://terraform@127.0.0.1:15432/terraform_state?sslmode=disable"
    schema_name = "terraform_dev"
  }
}
