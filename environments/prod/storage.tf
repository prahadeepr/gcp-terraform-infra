module "settlement_reports_bucket" {
  source = "../../modules/gcs-bucket"

  project_id  = var.project_id
  bucket_name = "paypal-settlement-reports-prod"
  location    = "US-EAST1"

  # 7-year financial record retention
  retention_days = 2555

  kms_key_name = var.kms_key_name

  labels = merge(var.labels, { team = "payments" })
}

module "audit_logs_bucket" {
  source = "../../modules/gcs-bucket"

  project_id  = var.project_id
  bucket_name = "paypal-audit-logs-prod"
  location    = "US-EAST1"

  # 10-year audit retention
  retention_days = 3650

  kms_key_name = var.kms_key_name

  labels = merge(var.labels, { team = "security" })
}
