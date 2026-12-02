terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Uncomment after provisioning S3 & DynamoDB via `terraform/bootstrap`:
  # backend "s3" {}
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "PointOfSaleApp"
      ManagedBy   = "Terraform"
      Environment = var.environment
    }
  }
}
