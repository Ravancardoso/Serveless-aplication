locals {
  environment_tags = {
    Environment = "dev"
  }

  default_tags = {
    Project     = "Serveless-aplication"
    Owner       = "Ravan Cardoso"
    ManagedBy   = "Terraform"
    Departament = "Devops"
  }
}