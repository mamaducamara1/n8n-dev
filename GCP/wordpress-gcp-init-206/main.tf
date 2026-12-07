variable "project_id" { type = string }
variable "region" { default = "us-central1" }
variable "db_password" { sensitive = true }

provider "google" {
  project = var.project_id
  region  = var.region
}

resource "google_compute_network" "vpc" {
  name                    = "wordpress-vpc"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "public" {
  name          = "public-subnet"
  network       = google_compute_network.vpc.id
  ip_cidr_range = "10.0.1.0/24"
  region        = var.region
}

resource "google_compute_subnetwork" "private" {
  name                     = "private-subnet"
  network                  = google_compute_network.vpc.id
  ip_cidr_range            = "10.0.2.0/24"
  region                   = var.region
  private_ip_google_access = true
}

resource "google_sql_database_instance" "db" {
  name             = "wordpress-db"
  database_version = "MYSQL_8_0"
  region           = var.region
  settings {
    tier = "db-f1-micro"
    backup_configuration {
      enabled = true
      point_in_time_recovery_enabled = true
    }
    ip_configuration {
      ipv4_enabled    = false
      private_network = google_compute_network.vpc.id
    }
  }
}

resource "google_compute_instance" "wp_node" {
  name         = "wordpress-app"
  machine_type = "e1-medium"
  zone         = "${var.region}-a"

  boot_disk {
    initialize_params { image = "debian-cloud/debian-11" }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.public.id
    access_config {}
  }

  metadata_startup_script = "apt-get update && apt-get install -y apache2 php libapache2-mod-php php-mysql"
  
  service_account {
    scopes = ["logging-write", "monitoring-write"]
  }
}
