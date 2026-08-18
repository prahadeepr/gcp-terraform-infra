module "payment_redis" {
  source = "../../modules/memorystore-redis"

  project_id = var.project_id
  region     = var.region

  instance_name  = "payment-redis"
  tier           = "STANDARD_HA"
  memory_size_gb = 16

  network_id = module.network.network_id

  labels = merge(var.labels, { team = "payments" })
}

module "checkout_redis" {
  source = "../../modules/memorystore-redis"

  project_id = var.project_id
  region     = var.region

  instance_name  = "checkout-redis"
  tier           = "STANDARD_HA"
  memory_size_gb = 8

  network_id = module.network.network_id

  labels = merge(var.labels, { team = "checkout" })
}
