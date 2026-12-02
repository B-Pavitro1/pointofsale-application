variable "aws_region" {
  description = "AWS region for the Terraform remote state bucket and lock table"
  type        = string
  default     = "ap-southeast-2"
}

variable "environment" {
  description = "Environment label for remote state resources"
  type        = string
  default     = "shared"
}

variable "bucket_name" {
  description = "Optional globally unique S3 bucket name. Leave empty to auto-generate pos-terraform-state-<account_id>-<environment>."
  type        = string
  default     = ""
}

variable "dynamodb_table_name" {
  description = "Optional DynamoDB lock table name. Leave empty to auto-generate pos-terraform-locks-<environment>."
  type        = string
  default     = ""
}

variable "force_destroy" {
  description = "Allow destroying the state bucket when non-empty"
  type        = bool
  default     = false
}
