variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project Serveless-aplication"
  type        = string
  default     = "serverless-app"
}

variable "service_domain" {
  description = "Project Serveless-aplication"
  type        = string
  default     = "api-todos"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}
