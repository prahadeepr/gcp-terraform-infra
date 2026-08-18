# One service account per service, scoped to least-privilege roles + Workload Identity
# binding into the namespace/K8s ServiceAccount that service actually runs as.

module "sa_payment_api" {
  source = "../../modules/service-account"

  project_id   = var.project_id
  account_id   = "payment-api"
  display_name = "payment-api workload identity"

  roles = [
    "roles/cloudsql.client",
    "roles/redis.editor",
    "roles/logging.logWriter",
    "roles/monitoring.metricWriter",
  ]

  k8s_namespace       = "payments"
  k8s_service_account = "payment-api"
}

module "sa_settlement_worker" {
  source = "../../modules/service-account"

  project_id   = var.project_id
  account_id   = "settlement-worker"
  display_name = "settlement-worker workload identity"

  roles = [
    "roles/cloudsql.client",
    "roles/logging.logWriter",
    "roles/monitoring.metricWriter",
  ]

  k8s_namespace       = "payments"
  k8s_service_account = "settlement-worker"
}

module "sa_ledger_service" {
  source = "../../modules/service-account"

  project_id   = var.project_id
  account_id   = "ledger-service"
  display_name = "ledger-service workload identity"

  roles = [
    "roles/cloudsql.client",
    "roles/storage.objectAdmin",
    "roles/logging.logWriter",
  ]

  k8s_namespace       = "payments"
  k8s_service_account = "ledger-service"
}

module "sa_checkout_api" {
  source = "../../modules/service-account"

  project_id   = var.project_id
  account_id   = "checkout-api"
  display_name = "checkout-api workload identity"

  roles = [
    "roles/cloudsql.client",
    "roles/redis.editor",
    "roles/logging.logWriter",
  ]

  k8s_namespace       = "checkout"
  k8s_service_account = "checkout-api"
}

module "sa_fraud_engine" {
  source = "../../modules/service-account"

  project_id   = var.project_id
  account_id   = "fraud-engine"
  display_name = "fraud-engine workload identity"

  roles = [
    "roles/cloudsql.client",
    "roles/bigquery.dataViewer",
    "roles/logging.logWriter",
  ]

  k8s_namespace       = "risk"
  k8s_service_account = "fraud-engine"
}

module "sa_risk_scoring" {
  source = "../../modules/service-account"

  project_id   = var.project_id
  account_id   = "risk-scoring"
  display_name = "risk-scoring workload identity"

  roles = [
    "roles/bigquery.dataViewer",
    "roles/logging.logWriter",
  ]

  k8s_namespace       = "risk"
  k8s_service_account = "risk-scoring"
}

module "sa_notification_service" {
  source = "../../modules/service-account"

  project_id   = var.project_id
  account_id   = "notification-service"
  display_name = "notification-service workload identity"

  roles = [
    "roles/logging.logWriter",
    "roles/pubsub.publisher",
  ]

  k8s_namespace       = "platform"
  k8s_service_account = "notification-service"
}
