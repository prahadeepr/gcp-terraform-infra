# payments-db mirrors the shared-Aurora example from the ideation doc (§6):
# one instance serving payment-service, checkout-service, settlement-worker,
# and reconciliation-service — which is exactly why a naive resize of this
# instance is risky without Layer 4 context.

module "payments_db" {
  source = "../../modules/cloud-sql-postgres"

  project_id = var.project_id
  region     = var.region

  instance_name    = "payments-db"
  database_version = "POSTGRES_15"
  tier             = "db-custom-8-32768"
  disk_size_gb     = 500

  network_id = module.network.network_id

  database_names = [
    "payments",
    "checkout",
    "settlement",
    "reconciliation",
  ]

  labels = merge(var.labels, { team = "payments" })
}

module "ledger_db" {
  source = "../../modules/cloud-sql-postgres"

  project_id = var.project_id
  region     = var.region

  instance_name    = "ledger-db"
  database_version = "POSTGRES_15"
  tier             = "db-custom-4-16384"
  disk_size_gb     = 250

  network_id = module.network.network_id

  database_names = ["ledger"]

  labels = merge(var.labels, { team = "ledger" })
}
