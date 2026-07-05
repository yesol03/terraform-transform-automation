terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }

  required_version = ">= 1.2.0"
}

provider "google" {
  region = "us-east1"
}

resource "google_compute_network" "example" {
  name                    = "example"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "example" {
  name          = "example-subnet"
  ip_cidr_range = "10.0.0.0/16"
  region        = "us-east1"
  network       = google_compute_network.example.id
}

resource "google_compute_firewall" "example_ingress" {
  name    = "example-ingress"
  network = google_compute_network.example.name

  direction     = "INGRESS"
  source_ranges = ["10.3.0.0/18"]

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }

  priority = 1000
}

resource "google_compute_firewall" "example_egress" {
  name    = "example-egress"
  network = google_compute_network.example.name

  direction          = "EGRESS"
  destination_ranges = ["10.3.0.0/18"]

  allow {
    protocol = "tcp"
    ports    = ["443"]
  }

  priority = 1000
}
