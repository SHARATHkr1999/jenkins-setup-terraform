output "jenkins_static_ip" {
  description = "Static external IP for Jenkins controller VM"
  value       = google_compute_address.jenkins_static_ip.address
}

output "jenkins_url_port_8080" {
  description = "Direct URL to access Jenkins UI on port 8080"
  value       = "http://${google_compute_address.jenkins_static_ip.address}:8080"
}

output "artifact_registry_repo" {
  description = "Full Artifact Registry Docker repository path"
  value       = "${var.region}-docker.pkg.dev/${var.project_id}/${google_artifact_registry_repository.docker_repo.repository_id}"
}

output "jenkins_service_account_email" {
  description = "Service account email used by Jenkins VM"
  value       = google_service_account.jenkins_sa.email
}
