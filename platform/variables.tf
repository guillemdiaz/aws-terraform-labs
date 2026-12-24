variable "project" {
  description = "Project name, used in resource names and tags."
  type        = string
  default     = "platform"
}

variable "environment" {
  description = "Deployment environment, such as dev or prod."
  type        = string
  default     = "dev"
}

variable "allowed_ssh_cidr" {
  description = "IPv4 CIDR allowed to SSH into the test EC2 instance, e.g. your public IP with /32."
  type        = string

  validation {
    condition     = can(cidrnetmask(var.allowed_ssh_cidr)) && var.allowed_ssh_cidr != "0.0.0.0/0"
    error_message = "allowed_ssh_cidr must be a valid IPv4 CIDR and must not be open to 0.0.0.0/0."
  }
}

variable "ssh_public_key_path" {
  description = "Local path to the SSH public key uploaded to AWS."
  type        = string
  default     = "~/.ssh/id_ed25519.pub"
}