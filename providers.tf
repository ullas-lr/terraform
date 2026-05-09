##########################################
# PROVIDERS.TF
# Where we configure which cloud we're using
##########################################

terraform {
  required_version = ">= 1.3"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

# AWS Provider - tells Terraform to use AWS
provider "aws" {
  region = var.aws_region

  # These tags are automatically added to ALL resources
  default_tags {
    tags = {
      Project     = "Terraform-Demo"
      Environment = var.environment
      ManagedBy   = "Terraform"
      Owner       = "Student"
    }
  }
}

