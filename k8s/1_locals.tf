locals {
    region         = "us-central1"
    org_id        = "1044178810124"
    billing_account = "01A4E6-5F3D4B-8C1E2A"
    host_project_name = "valued-hawk"
    service_project_name = "impersonation-service"
    host_project_id = "${local.host_project_name}-${random_integer.int.result}"
    service_project_id = "${local.service_project_name}-${random_integer.int.result}"
    projects_api = "container.googleapis.com"
    secondary_ip_range = {
        "pod-ip-range" = "10.0.0.0/14",
        "service-ip-range" = "10.4.0.0/19"
    }
}