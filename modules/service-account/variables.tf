variable "project_id" {
  type = string
}

variable "account_id" {
  description = "Service account ID, e.g. payment-api — becomes payment-api@<project>.iam.gserviceaccount.com"
  type        = string
}

variable "display_name" {
  type = string
}

variable "roles" {
  description = "Least-privilege project IAM roles granted to this service account"
  type        = list(string)
  default     = []
}

variable "k8s_namespace" {
  description = "Kubernetes namespace allowed to impersonate this SA via Workload Identity, or null to skip binding"
  type        = string
  default     = null
}

variable "k8s_service_account" {
  description = "Kubernetes ServiceAccount name allowed to impersonate this SA"
  type        = string
  default     = "default"
}
