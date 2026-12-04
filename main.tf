# Outputs-only Terraform for testing the StackGuardian Outputs tab.
# It declares no providers and no resources, so an apply creates nothing and costs nothing.
# It still writes a state file holding the outputs below. Every value is fake.

terraform {
  required_version = ">= 1.3.0"
}

variable "environment" {
  description = "Used in the tags output."
  type        = string
  default     = "qa-demo"
}

output "vpc_id" {
  description = "A string."
  value       = "vpc-0a9f2c61e3d4b7e18"
}

output "vpc_cidr_block" {
  description = "A string."
  value       = "10.20.0.0/16"
}

output "private_subnet_ids" {
  description = "A list of long strings, to check truncation."
  value       = ["subnet-04b1a8f2c9e6d3a70", "subnet-05b1a8f2c9e6d3a71", "subnet-06b1a8f2c9e6d3a72"]
}

output "nat_gateway_ips" {
  description = "A list."
  value       = ["3.121.44.18", "3.121.60.207", "18.192.7.33"]
}

output "availability_zones" {
  description = "A list."
  value       = ["eu-central-1a", "eu-central-1b", "eu-central-1c"]
}

output "flow_logs_role_arn" {
  description = "A long string."
  value       = "arn:aws:iam::000000000000:role/vpc-flow-logs"
}

output "instance_count" {
  description = "A number."
  value       = 3
}

output "monitoring_enabled" {
  description = "A boolean."
  value       = true
}

output "tags" {
  description = "A map."
  value = {
    owner       = "platform"
    environment = var.environment
    cost_center = "demo"
  }
}

output "endpoints" {
  description = "A nested object."
  value = {
    api      = { url = "https://api.example.test", port = 443 }
    database = { host = "db.example.test", port = 5432 }
  }
}

output "vpn_preshared_key" {
  description = "A sensitive string. The value is fake."
  value       = "demo-not-a-real-key"
  sensitive   = true
}

output "api_credentials" {
  description = "A sensitive map. The values are fake."
  value = {
    key_id = "demo-key-id"
    secret = "demo-not-a-real-secret"
  }
  sensitive = true
}
