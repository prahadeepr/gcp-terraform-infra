resource "google_compute_security_policy" "payments_waf" {
  name    = "payments-prod-waf-policy"
  project = var.project_id

  rule {
    action   = "deny(403)"
    priority = 1000

    match {
      versioned_expr = "SRC_IPS_V1"
      config {
        src_ip_ranges = length(var.blocked_ip_ranges) > 0 ? var.blocked_ip_ranges : ["0.0.0.0/32"]
      }
    }

    description = "Block explicitly denylisted IP ranges"
  }

  rule {
    action   = "throttle"
    priority = 2000

    match {
      versioned_expr = "SRC_IPS_V1"
      config {
        src_ip_ranges = ["*"]
      }
    }

    rate_limit_options {
      conform_action = "allow"
      exceed_action  = "deny(429)"
      enforce_on_key = "IP"

      rate_limit_threshold {
        count        = 1000
        interval_sec = 60
      }
    }

    description = "Rate limit to protect payment-sensitive endpoints"
  }

  rule {
    action   = "allow"
    priority = 2147483647

    match {
      versioned_expr = "SRC_IPS_V1"
      config {
        src_ip_ranges = ["*"]
      }
    }

    description = "Default allow"
  }
}
