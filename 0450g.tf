terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 4.16"
    }
  }

  required_version = ">= 1.2.0"
}

provider "google" {
  region = "us-east4"
}

resource "google_compute_router" "pike" {
  name    = "pike-router"
  network = "default"
  region  = "us-east4"
}

resource "google_compute_router_nat" "pike" {
  name                               = "pike"
  router                             = google_compute_router.pike.name
  region                             = "us-east4"
  nat_ip_allocate_option             = "AUTO_ONLY"
  source_subnetwork_ip_ranges_to_nat = "ALL_SUBNETWORKS_ALL_IP_RANGES"

  log_config {
    enable = false
    filter = "ERRORS_ONLY"
  }
}
