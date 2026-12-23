variable "db_password" {
  description = "Database password (set in terraform.tfvars, never commit it)"
  type        = string
  sensitive   = true
}
