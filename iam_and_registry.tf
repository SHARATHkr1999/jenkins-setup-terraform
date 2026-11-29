resource "google_service_account" "jenkins_sa" {
  account_id   = "jenkins-ci-sa"
  display_name = "Jenkins CI/CD Service Account"
  depends_on   = [google_project_service.enabled_apis]
}

resource "google_project_iam_member" "jenkins_ar_writer" {
  project = var.project_id
  role    = "roles/artifactregistry.writer"
  member  = "serviceAccount:${google_service_account.jenkins_sa.email}"
}

resource "google_project_iam_member" "jenkins_gke_developer" {
  project = var.project_id
  role    = "roles/container.developer"
  member  = "serviceAccount:${google_service_account.jenkins_sa.email}"
}

resource "google_artifact_registry_repository" "docker_repo" {
  location      = var.region
  repository_id = var.artifact_repo_id
  description   = "Docker images built by Jenkins for GKE deployments"
  format        = "DOCKER"
  depends_on    = [google_project_service.enabled_apis]
}
