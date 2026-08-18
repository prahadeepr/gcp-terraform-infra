resource "google_service_account" "this" {
  account_id   = var.account_id
  project      = var.project_id
  display_name = var.display_name
}

resource "google_project_iam_member" "bindings" {
  for_each = toset(var.roles)

  project = var.project_id
  role    = each.value
  member  = "serviceAccount:${google_service_account.this.email}"
}

# Lets a Kubernetes ServiceAccount impersonate this GCP service account
# (Workload Identity) instead of shipping a JSON key into the pod.
resource "google_service_account_iam_member" "workload_identity" {
  count = var.k8s_namespace != null ? 1 : 0

  service_account_id = google_service_account.this.name
  role                = "roles/iam.workloadIdentityUser"
  member              = "serviceAccount:${var.project_id}.svc.id.goog[${var.k8s_namespace}/${var.k8s_service_account}]"
}
