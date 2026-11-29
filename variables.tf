variable "project_id" {
  description = "GCP Project ID"
  type        = string
  default     = "project-d16ab7f2-22dd-4ec8-a69"
}

variable "region" {
  description = "GCP Region"
  type        = string
  default     = "asia-south1"
}

variable "zone" {
  description = "GCP Zone"
  type        = string
  default     = "asia-south1-a"
}

variable "jenkins_vm_name" {
  description = "Name of the Jenkins controller VM"
  type        = string
  default     = "jenkins-controller-vm"
}

variable "machine_type" {
  description = "Machine type for Jenkins controller VM"
  type        = string
  default     = "e2-medium"
}

variable "artifact_repo_id" {
  description = "Artifact Registry Docker repository ID"
  type        = string
  default     = "jenkins-apps-repo"
}

variable "allowed_ssh_cidr" {
  description = "Your IP/CIDR allowed for SSH (replace with YOUR_IP/32 for tighter security)"
  type        = string
  default     = "0.0.0.0/0"
}

variable "allowed_http_cidr" {
  description = "CIDR allowed to access Jenkins HTTP port 8080 (replace with YOUR_IP/32 if desired)"
  type        = string
  default     = "0.0.0.0/0"
}
