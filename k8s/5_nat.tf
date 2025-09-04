resource "google_compute_router_nat" "mist_nat" {
    name   = "mist-nat"
    router = google_computer_router.router.name
    region = var.region
    project = locals.host_project_id
    
    nat_ip_allocate_option = "AUTO_ONLY"
    source_subnetwork_ip_ranges_to_nat = "ALL_SUBNETWORKS_ALL_IP_RANGES"
    
    log_config {
        enable = true
        filter = "ALL"
    }

    depends_on = [ google_compute_subnetwork.private]
}