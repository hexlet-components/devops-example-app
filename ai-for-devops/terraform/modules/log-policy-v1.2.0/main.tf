terraform {
  required_version = ">= 1.4.0"
}

variable "retention_days" {
  type = number
}

variable "policy_name" {
  type = string
}

resource "terraform_data" "policy" {
  input = {
    retention_days = var.retention_days
  }
  triggers_replace = var.policy_name
}
