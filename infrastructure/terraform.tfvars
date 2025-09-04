# Replace with your actual GCP project ID
project_id = "my-gcp-project-12345"

# The name for your new service account
service_account_name = "impersonate-sa"

# The list of roles you want to apply to the service account
roles = [
  "roles/iam.serviceAccountUser",
  "roles/iam.serviceAccountTokenCreator",
  "roles/bigquery.jobUser"
]

state_bucket_name = "value"