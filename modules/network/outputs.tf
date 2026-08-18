output "network_id" {
  value = google_compute_network.this.id
}

output "network_name" {
  value = google_compute_network.this.name
}

output "subnet_ids" {
  value = { for k, v in google_compute_subnetwork.subnets : k => v.id }
}

output "subnet_self_links" {
  value = { for k, v in google_compute_subnetwork.subnets : k => v.self_link }
}

output "subnet_secondary_ranges" {
  description = "Pods/services secondary range names, keyed by subnet name"
  value = {
    for k, v in google_compute_subnetwork.subnets : k => {
      pods_range_name     = "${k}-pods"
      services_range_name = "${k}-services"
    }
  }
}
