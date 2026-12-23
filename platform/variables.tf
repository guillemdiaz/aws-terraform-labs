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