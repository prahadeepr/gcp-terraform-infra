# general-prod: non-payment-sensitive workloads (notification-service, general risk tooling)

module "gke_general_prod" {
  source = "../../modules/gke-cluster"

  project_id = var.project_id
  region     = var.region

  cluster_name = "general-prod"

  network_self_link   = module.network.network_id
  subnet_self_link    = module.network.subnet_self_links["general-subnet"]
  pods_range_name     = module.network.subnet_secondary_ranges["general-subnet"].pods_range_name
  services_range_name = module.network.subnet_secondary_ranges["general-subnet"].services_range_name

  master_cidr   = "172.16.0.16/28"
  security_zone = "GENERAL_WORKLOAD"

  authorized_networks = [
    { cidr = "10.100.0.0/16", name = "corp-vpn" }
  ]

  labels = merge(var.labels, {
    team = "platform"
  })
}
