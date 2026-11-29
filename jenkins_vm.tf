resource "google_compute_instance" "jenkins_controller" {
  name         = var.jenkins_vm_name
  machine_type = var.machine_type
  zone         = var.zone
  tags         = ["jenkins-controller"]

  deletion_protection = false

  boot_disk {
    initialize_params {
      image = "projects/debian-cloud/global/images/family/debian-12"
      size  = 30
      type  = "pd-balanced"
    }
  }

  network_interface {
    network = "default"
    access_config {
      nat_ip = google_compute_address.jenkins_static_ip.address
    }
  }

  service_account {
    email  = google_service_account.jenkins_sa.email
    scopes = ["https://www.googleapis.com/auth/cloud-platform"]
  }

  metadata = {
    enable-oslogin = "TRUE"
  }

  depends_on = [
    google_project_service.enabled_apis,
    google_compute_firewall.allow_jenkins_ssh,
    google_compute_firewall.allow_jenkins_web,
    google_project_iam_member.jenkins_ar_writer,
    google_project_iam_member.jenkins_gke_developer
  ]
}
