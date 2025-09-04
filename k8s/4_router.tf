resource "google_computer_router" "router" {
  name = "router"
  region = var.region
  project = locals.host_project_id
  network = google_compute_network.main.self_link
}