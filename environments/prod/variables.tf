variable "project_id" {
  type    = string
  default = "paypal-payments-prod"
}

variable "region" {
  type    = string
  default = "us-east1"
}

variable "labels" {
  type = map(string)
  default = {
    environment = "prod"
    managed_by  = "terraform"
    repository  = "cloud-infrastructure"
  }
}

variable "kms_key_name" {
  description = "CMEK key used for long-retention compliance buckets"
  type        = string
  default     = "projects/paypal-payments-prod/locations/us-east1/keyRings/payments-keyring/cryptoKeys/payments-bucket-key"
}

variable "blocked_ip_ranges" {
  description = "IP ranges to explicitly deny at the Cloud Armor layer"
  type        = list(string)
  default     = []
}
