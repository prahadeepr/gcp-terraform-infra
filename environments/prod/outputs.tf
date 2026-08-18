output "payments_prod_cluster" {
  value = module.gke_payments_prod.cluster_name
}

output "general_prod_cluster" {
  value = module.gke_general_prod.cluster_name
}

output "payments_db_connection_name" {
  value = module.payments_db.connection_name
}

output "ledger_db_connection_name" {
  value = module.ledger_db.connection_name
}

output "payment_redis_host" {
  value = module.payment_redis.host
}

output "checkout_redis_host" {
  value = module.checkout_redis.host
}

output "payments_lb_ip" {
  value = google_compute_global_address.payments_lb_ip.address
}
