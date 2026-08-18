variable "project_id" {
  type = string
}

variable "region" {
  type = string
}

variable "instance_name" {
  type = string
}

variable "database_version" {
  type    = string
  default = "POSTGRES_15"
}

variable "tier" {
  description = "Cloud SQL machine tier, e.g. db-custom-8-32768"
  type        = string
}

variable "disk_size_gb" {
  type = number
}

variable "network_id" {
  description = "VPC network ID for private services access peering"
  type        = string
}

variable "database_names" {
  description = "Logical databases created on this instance (services it serves)"
  type        = list(string)
}

variable "labels" {
  type    = map(string)
  default = {}
}
