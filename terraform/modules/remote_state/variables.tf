variable "environment" {
  description = "Environment label for remote state resources (e.g., shared, dev, staging, prod)"
  type        = string
  default     = "shared"
}

variable "bucket_name" {
  description = "Globally unique S3 bucket name for Terraform state. Leave empty to auto-generate using AWS account ID."
  type        = string
  default     = ""
}

variable "dynamodb_table_name" {
  description = "DynamoDB table name for Terraform state locking. Leave empty to auto-generate."
  type        = string
  default     = ""
}

variable "force_destroy" {
  description = "Allow destroying the S3 state bucket even if it contains objects (keep false in staging/prod)"
  type        = bool
  default     = false
}

variable "noncurrent_version_retention_days" {
  description = "Number of days to retain noncurrent Terraform state file versions in S3"
  type        = number
  default     = 90
}

variable "kms_key_id" {
  description = "Optional KMS Key ARN for S3 SSE-KMS encryption. Leave empty to use AES256 (SSE-S3)."
  type        = string
  default     = ""
}

variable "enable_point_in_time_recovery" {
  description = "Enable DynamoDB point-in-time recovery for the state lock table"
  type        = bool
  default     = true
}
