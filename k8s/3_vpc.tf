resource "google_compute_network" "main" {
  name                    = var.vpc_name
  project = google_compute_shared_vpc_host.project
  auto_create_subnetworks = false
  routing_mode = "REGIONAL"
  mtu = 1500
}   

resource "google_compute_subnetwork" "private" {
  name = "private-subnet"
  project = google_compute_shared_vpc_host.project
  ip_cidr_range = "10.5.0.0/20"
  region = var.region
  network = google_compute_network.main.self_link
  private_ip_google_access = true

  dynamic "secondary_ip_range" {
    for_each = locals.secondary_ip_ranges
    
    content {
      range_name    = secondary_ip_range.key
      ip_cidr_range = secondary_ip_range.value
    }
    
  }
}