output "motor_x_url" {
  value       = "http://${var.vm_ip}:${var.external_port}"
  description = "URL to access the deployed motor-x application"
}

output "container_name" {
  value       = var.container_name
  description = "Name of the running Docker container"
}

output "image_used" {
  value       = var.image
  description = "Docker image deployed"
}

output "monitoring_url" {
  value       = var.enable_monitoring ? "http://${var.vm_ip}:${var.monitoring_port}" : "disabled"
  description = "URL to access the Uptime Kuma monitoring dashboard"
}
