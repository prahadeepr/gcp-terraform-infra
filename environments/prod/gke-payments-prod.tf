# payments-prod: hosts payment-sensitive workloads (payment-api, settlement-worker, ledger-service)
# Mirrors the payments-prod-cluster entity from the ideation doc (Layer 1).

module "gke_payments_prod" {
  source = "../../modules/gke-cluster"

  project_id = var.project_id
  region     = var.region

  cluster_name = "payments-prod"

  network_self_link   = module.network.network_id
  subnet_self_link    = module.network.subnet_self_links["payments-subnet"]
  pods_range_name     = module.network.subnet_secondary_ranges["payments-subnet"].pods_range_name
  services_range_name = module.network.subnet_secondary_ranges["payments-subnet"].services_range_name

  master_cidr   = "172.16.0.0/28"
  security_zone = "PAYMENT_SECURE"

  authorized_networks = [
    { cidr = "10.100.0.0/16", name = "corp-vpn" }
  ]

  labels = merge(var.labels, {
    team = "payments"
  })
}
