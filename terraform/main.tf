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

# ──────────────────────────────────────────────────────────
# Open-Source Monitoring: Uptime Kuma
# Monitors motor-x availability and sends alerts (Slack/Discord/ntfy/Email)
# ──────────────────────────────────────────────────────────
resource "docker_volume" "uptime_kuma_data" {
  count = var.enable_monitoring ? 1 : 0
  name  = "uptime-kuma-data"
}

resource "docker_image" "uptime_kuma" {
  count        = var.enable_monitoring ? 1 : 0
  name         = var.monitoring_image
  keep_locally = false
}

resource "docker_container" "uptime_kuma" {
  count    = var.enable_monitoring ? 1 : 0
  name     = "uptime-kuma"
  image    = docker_image.uptime_kuma[0].image_id
  must_run = true
  restart  = "always"

  volumes {
    volume_name    = docker_volume.uptime_kuma_data[0].name
    container_path = "/app/data"
  }

  ports {
    internal = 3001
    external = var.monitoring_port
  }
}
