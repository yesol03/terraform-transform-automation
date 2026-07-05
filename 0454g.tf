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
  project = "your-gcp-project-id"
  region  = "us-central1"
}

resource "google_compute_network" "peer" {
  name                    = "peer"
  auto_create_subnetworks = false
  routing_mode            = "REGIONAL"
}

resource "google_compute_network" "base" {
  name                    = "base"
  auto_create_subnetworks = false
  routing_mode            = "REGIONAL"
}

resource "google_compute_subnetwork" "peer" {
  name          = "peer-subnet"
  ip_cidr_range = "10.0.0.0/24"
  region        = "us-central1"
  network       = google_compute_network.peer.id
}

resource "google_compute_subnetwork" "base" {
  name          = "base-subnet"
  ip_cidr_range = "10.1.0.0/24"
  region        = "us-central1"
  network       = google_compute_network.base.id
}

resource "google_compute_network_peering" "pike_base_to_peer" {
  name         = "pike-base-to-peer"
  network      = google_compute_network.base.name
  peer_network = google_compute_network.peer.id
}

resource "google_compute_network_peering" "pike_peer_to_base" {
  name         = "pike-peer-to-base"
  network      = google_compute_network.peer.name
  peer_network = google_compute_network.base.id
}
