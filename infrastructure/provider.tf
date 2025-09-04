terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 5.0.0"
    }
  }

  backend "gcs" {
    # Replace with the name of the bucket you created in the bootstrap directory
    bucket = "REPLACE_WITH_YOUR_BUCKET_NAME"
    prefix = "terraform/state"
  }
}

provider "google" {
  project = var.project_id
  region = "us-central1"
  zone  = "us-central1-a"
  credentials = keys.json   # abs(path("credentials.json"))
}

# terraform init -backend-config="bucket=REPLACE_WITH_YOUR_BUCKET_NAME"
# cannot use variables in backend config, must use -backend-config flag