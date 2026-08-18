variable "project_id" {
  description = "GCP project ID this network is created in"
  type        = string
}

variable "region" {
  description = "Primary region for subnets and Cloud NAT"
  type        = string
}

variable "network_name" {
  description = "Name of the VPC network"
  type        = string
  default     = "paypal-prod-vpc"
}

variable "subnets" {
  description = "Map of subnet name to primary/secondary CIDR ranges"
  type = map(object({
    cidr          = string
    pods_cidr     = string
    services_cidr = string
  }))
}
