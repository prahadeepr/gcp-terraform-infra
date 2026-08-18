variable "project_id" {
  type = string
}

variable "region" {
  type = string
}

variable "cluster_name" {
  type = string
}

variable "network_self_link" {
  type = string
}

variable "subnet_self_link" {
  type = string
}

variable "pods_range_name" {
  type = string
}

variable "services_range_name" {
  type = string
}

variable "master_cidr" {
  description = "RFC 1918 /28 CIDR for the private GKE control plane"
  type        = string
}

variable "authorized_networks" {
  description = "CIDR ranges permitted to reach the GKE master endpoint"
  type = list(object({
    cidr = string
    name = string
  }))
  default = []
}

variable "security_zone" {
  description = "PAYMENT_SECURE or GENERAL_WORKLOAD — drives binary authorization enforcement"
  type        = string
  default     = "GENERAL_WORKLOAD"

  validation {
    condition     = contains(["PAYMENT_SECURE", "GENERAL_WORKLOAD"], var.security_zone)
    error_message = "security_zone must be PAYMENT_SECURE or GENERAL_WORKLOAD."
  }
}

variable "labels" {
  type    = map(string)
  default = {}
}
