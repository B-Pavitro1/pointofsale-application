output "s3_bucket_name" {
  description = "S3 bucket name for Terraform remote state"
  value       = module.remote_state.s3_bucket_id
}

output "s3_bucket_arn" {
  description = "ARN of the S3 state bucket"
  value       = module.remote_state.s3_bucket_arn
}

output "dynamodb_table_name" {
  description = "DynamoDB table name for Terraform state locking"
  value       = module.remote_state.dynamodb_table_name
}

output "backend_config" {
  description = "Ready-to-use backend configuration values for terraform/backend.hcl"
  value       = <<-EOT
    bucket         = "${module.remote_state.s3_bucket_id}"
    key            = "pos-app/dev/terraform.tfstate"
    region         = "${var.aws_region}"
    dynamodb_table = "${module.remote_state.dynamodb_table_name}"
    encrypt        = true
  EOT
}
