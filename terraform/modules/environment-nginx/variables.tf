variable "environment" {
  description = "Deployment environment"
  type        = string

  validation {
    condition     = contains(["dev", "stg", "prod"], var.environment)
    error_message = "Environment must be dev, stg or prod."
  }
}

variable "external_port" {
  description = "Host port for Nginx"
  type        = number
}
