resource "google_compute_shared_vpc_host_project" "host" {
  project = local.host_project_id
}

resource "google_compute_shared_vpc_service_project" "service" {
    host_project    = google_compute_shared_vpc_host_project.host.project
    service_project = local.service_project_id
    depends_on = [google_compute_shared_vpc_host_project.host]
}

resource "google_compute_subnetwork_iam_binding" "binding" {
    project    = local.host_project_id
    region     = var.region
    subnetwork = "private-subnet"
    role       = "roles/compute.networkUser"
    
    members = [
        "serviceAccount:${google_project_service_account.k8s.email}",
        "serviceAccount:${google_project.k8s-staging.number}@cloudservices.gserviceaccount.com",
        "serviceAccount:service-${google_project.google_project.k8s-staging.number}@container-engine-robot.iam.gserviceaccount.com"
    ]
    
    depends_on = [google_compute_shared_vpc_service_project.service]
  
}

resource "google_project_iam_binding" "container_engine" {
    project = local.host_project_id
    role    = "roles/container.hostServiceAgentUser"
    members = [
         "serviceAccount:service-${google_project.google_project.k8s-staging.number}@container-engine-robot.iam.gserviceaccount.com"
    ]
    depends_on = [google_compute_shared_vpc_service_project.service]
}