# External HTTPS load balancer fronting checkout-api / payment-api ingress.

resource "google_compute_global_address" "payments_lb_ip" {
  name    = "payments-prod-lb-ip"
  project = var.project_id
}

resource "google_compute_managed_ssl_certificate" "payments_cert" {
  name    = "payments-prod-cert"
  project = var.project_id

  managed {
    domains = ["api.payments.internal.paypal-mock.example"]
  }
}

resource "google_compute_health_check" "payments_hc" {
  name    = "payments-prod-hc"
  project = var.project_id

  http_health_check {
    port         = 8080
    request_path = "/healthz"
  }

  check_interval_sec  = 10
  timeout_sec         = 5
  healthy_threshold   = 2
  unhealthy_threshold = 3
}

resource "google_compute_backend_service" "payments_backend" {
  name                  = "payments-prod-backend"
  project               = var.project_id
  protocol              = "HTTPS"
  port_name             = "https"
  load_balancing_scheme = "EXTERNAL_MANAGED"
  timeout_sec           = 30

  health_checks   = [google_compute_health_check.payments_hc.id]
  security_policy = google_compute_security_policy.payments_waf.id

  log_config {
    enable      = true
    sample_rate = 1.0
  }
}

resource "google_compute_url_map" "payments_url_map" {
  name    = "payments-prod-url-map"
  project = var.project_id

  default_service = google_compute_backend_service.payments_backend.id
}

resource "google_compute_target_https_proxy" "payments_https_proxy" {
  name    = "payments-prod-https-proxy"
  project = var.project_id

  url_map          = google_compute_url_map.payments_url_map.id
  ssl_certificates = [google_compute_managed_ssl_certificate.payments_cert.id]
}

resource "google_compute_global_forwarding_rule" "payments_forwarding_rule" {
  name    = "payments-prod-forwarding-rule"
  project = var.project_id

  target                = google_compute_target_https_proxy.payments_https_proxy.id
  port_range            = "443"
  ip_address            = google_compute_global_address.payments_lb_ip.id
  load_balancing_scheme = "EXTERNAL_MANAGED"
}
