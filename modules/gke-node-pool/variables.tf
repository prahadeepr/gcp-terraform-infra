variable "project_id" {
  type = string
}

variable "region" {
  type = string
}

variable "cluster_name" {
  type = string
}

variable "node_pool_name" {
  type = string
}

variable "machine_type" {
  type    = string
  default = "n2-standard-4"
}

variable "min_node_count" {
  type = number
}

variable "max_node_count" {
  type = number
}

variable "disk_size_gb" {
  type    = number
  default = 100
}

variable "service_account_email" {
  type = string
}

variable "labels" {
  type    = map(string)
  default = {}
}

variable "taints" {
  type = list(object({
    key    = string
    value  = string
    effect = string
  }))
  default = []
}
