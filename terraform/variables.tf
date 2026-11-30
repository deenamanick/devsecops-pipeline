variable "vm_ip" {
  type        = string
  description = "VM IP address (VirtualBox host-only network)"
  default     = "192.168.56.10"
}

variable "image" {
  type        = string
  description = "Docker image to pull and deploy (e.g. youruser/motor-x:latest)"
  default     = "deenamanick/motor-x:latest"
}

variable "container_name" {
  type        = string
  description = "Name of the Docker container on the host"
  default     = "motor-x"
}

variable "external_port" {
  type        = number
  description = "Host port mapped to the container's port 80"
  default     = 3000
}

variable "enable_monitoring" {
  type        = bool
  description = "Deploy Uptime Kuma open-source monitoring container alongside motor-x"
  default     = true
}

variable "monitoring_image" {
  type        = string
  description = "Docker image for Uptime Kuma monitoring"
  default     = "louislam/uptime-kuma:1"
}

variable "monitoring_port" {
  type        = number
  description = "Host port mapped to Uptime Kuma's port 3001"
  default     = 3001
}
