variable "project_id" {
  type = string
}

variable "bucket_name" {
  type = string
}

variable "location" {
  type    = string
  default = "US-EAST1"
}

variable "retention_days" {
  description = "Age (days) after which objects are deleted — set per compliance requirement"
  type        = number
}

variable "kms_key_name" {
  description = "Optional CMEK key for default bucket encryption"
  type        = string
  default     = null
}

variable "labels" {
  type    = map(string)
  default = {}
}
