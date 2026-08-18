# Dedicated node pools inside payments-prod, tainted so only payment-sensitive
# workloads schedule here (mirrors the doc's PAYMENT_SECURE zone concept).

module "node_pool_payments_workers" {
  source = "../../modules/gke-node-pool"

  project_id   = var.project_id
  region       = var.region
  cluster_name = module.gke_payments_prod.cluster_name

  node_pool_name = "payments-workers"
  machine_type   = "n2-standard-8"
  min_node_count = 5
  max_node_count = 20
  disk_size_gb   = 100

  service_account_email = module.sa_payment_api.email

  labels = {
    team          = "payments"
    security_zone = "payment_secure"
  }

  taints = [
    { key = "workload", value = "payments", effect = "NO_SCHEDULE" }
  ]
}

module "node_pool_settlement_workers" {
  source = "../../modules/gke-node-pool"

  project_id   = var.project_id
  region       = var.region
  cluster_name = module.gke_payments_prod.cluster_name

  node_pool_name = "settlement-workers"
  machine_type   = "n2-highmem-4"
  min_node_count = 3
  max_node_count = 10
  disk_size_gb   = 100

  service_account_email = module.sa_settlement_worker.email

  labels = {
    team          = "payments"
    security_zone = "payment_secure"
    workload      = "settlement"
  }

  taints = [
    { key = "workload", value = "settlement", effect = "NO_SCHEDULE" }
  ]
}
