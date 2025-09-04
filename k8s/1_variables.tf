variable "project_id" {
  description = "The ID of the GCP project where resources will be created."
  type        = string
  default = "valued-hawk-388606" # Replace with your GCP project ID
}


variable "region" {
  description = "The GCP region where resources will be created."
  type        = string
  default     = "us-central1" 
}

variable "vpc_name" {
  description = "The name of the VPC network."
  type        = string
  default     = "k8s-vpc" 
}