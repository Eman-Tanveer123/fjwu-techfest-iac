provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project   = "TechFest"
      Course    = "CC-Lab-15"
      ManagedBy = "Terraform"
    }
  }
}
