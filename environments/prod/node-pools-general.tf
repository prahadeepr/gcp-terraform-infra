# Node pool inside general-prod for non-payment-sensitive workloads.

module "node_pool_general_workers" {
  source = "../../modules/gke-node-pool"

  project_id   = var.project_id
  region       = var.region
  cluster_name = module.gke_general_prod.cluster_name

  node_pool_name = "general-workers"
  machine_type   = "n2-standard-4"
  min_node_count = 3
  max_node_count = 12
  disk_size_gb   = 100

  service_account_email = module.sa_notification_service.email

  labels = {
    team          = "platform"
    security_zone = "general_workload"
  }

  taints = []
}
