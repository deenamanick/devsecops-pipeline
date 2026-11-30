# ──────────────────────────────────────────────────────────
# Terraform — motor-x Docker Deployment
# Target: Vagrant / VirtualBox VM at 192.168.56.10
# ──────────────────────────────────────────────────────────

terraform {
  required_version = ">= 1.5.0"
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {
  # Connects to Docker daemon running on the self-hosted VM
  host = "unix:///var/run/docker.sock"
}

# Pull the Docker image from Docker Hub
resource "docker_image" "motor_x" {
  name         = var.image
  keep_locally = false
}

# Run the motor-x container
resource "docker_container" "motor_x" {
  name     = var.container_name
  image    = docker_image.motor_x.image_id
  must_run = true
  restart  = "always"

  ports {
    internal = 80
    external = var.external_port
  }
}
