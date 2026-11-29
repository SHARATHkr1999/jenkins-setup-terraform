resource "google_compute_address" "jenkins_static_ip" {
  name       = "${var.jenkins_vm_name}-ip"
  region     = var.region
  depends_on = [google_project_service.enabled_apis]
}

resource "google_compute_firewall" "allow_jenkins_ssh" {
  name    = "${var.jenkins_vm_name}-allow-ssh"
  network = "default"

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = [var.allowed_ssh_cidr]
  target_tags   = ["jenkins-controller"]
  depends_on    = [google_project_service.enabled_apis]
}

resource "google_compute_firewall" "allow_jenkins_web" {
  name    = "${var.jenkins_vm_name}-allow-web"
  network = "default"

  allow {
    protocol = "tcp"
    ports    = ["8080"]
  }

  source_ranges = [var.allowed_http_cidr]
  target_tags   = ["jenkins-controller"]
  depends_on    = [google_project_service.enabled_apis]
}
