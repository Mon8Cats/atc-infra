variable "project_id" {
  description = "The ID of the GCP project where resources will be created."
  type        = string
}

variable "service_account_name" {
  description = "The desired name for the new service account."
  type        = string
}

variable "roles" {
  description = "A list of IAM roles to assign to the service account."
  type        = list(string)
  default     = [
    "roles/storage.objectViewer",
    "roles/compute.viewer",
  ]
}

variable "state_bucket_name" {
  description = "The name of the GCS bucket to store Terraform state."
  type        = string
}