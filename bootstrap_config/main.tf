# A single service account resource
resource "google_service_account" "impersonate_sa" {
  project      = var.project_id
  account_id   = var.service_account_name
  display_name = "Impersonate Service Account"
}

# Assign multiple roles to the service account using for_each.
# The `for_each` loop creates one `google_project_iam_member` resource
# for each role in the `var.roles` list.
resource "google_project_iam_member" "sa_roles" {
  for_each = toset(var.roles)

  project = var.project_id
  role    = each.value
  member  = "serviceAccount:${google_service_account.impersonate_sa.email}"
}

# Data source to get the currently authenticated user's email.
# This avoids hard-coding your email address.
data "google_client_config" "current" {}

# Grant the Service Account Token Creator role to your user account
# on the newly created service account. This allows you to impersonate it.

/*
resource "google_service_account_iam_member" "token_creator_binding" {
  service_account_id = google_service_account.impersonate_sa.name
  role               = "roles/iam.serviceAccountTokenCreator"
  member             = "user:${data.google_client_config.current.user}"
}
*/



resource "google_storage_bucket" "terraform_backend_bucket" {
  project      = var.project_id
  name         = var.state_bucket_name
  location     = "US-CENTRAL1"
  uniform_bucket_level_access = true
  force_destroy = false
}
