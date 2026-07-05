provider "google" {
  region = "us-west1"
}

resource "google_compute_network" "pike" {
  name                    = "pike-network"
  auto_create_subnetworks = true
}

resource "google_compute_firewall" "pike_ingress" {
  name    = "pike-ingress-allow-all"
  network = google_compute_network.pike.name

  direction     = "INGRESS"
  source_ranges = ["0.0.0.0/0"]
  priority      = 100

  allow {
    protocol = "all"
  }
}

resource "google_compute_firewall" "pike_egress" {
  name    = "pike-egress-allow-all"
  network = google_compute_network.pike.name

  direction          = "EGRESS"
  destination_ranges = ["0.0.0.0/0"]
  priority           = 100

  allow {
    protocol = "all"
  }
}
