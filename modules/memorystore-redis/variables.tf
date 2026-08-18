variable "project_id" {
  type = string
}

variable "region" {
  type = string
}

variable "instance_name" {
  type = string
}

variable "tier" {
  description = "BASIC or STANDARD_HA"
  type        = string
  default     = "STANDARD_HA"
}

variable "memory_size_gb" {
  type = number
}

variable "network_id" {
  type = string
}

variable "labels" {
  type    = map(string)
  default = {}
}
