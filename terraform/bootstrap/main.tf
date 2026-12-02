module "remote_state" {
  source = "../modules/remote_state"

  environment         = var.environment
  bucket_name         = var.bucket_name
  dynamodb_table_name = var.dynamodb_table_name
  force_destroy       = var.force_destroy
}
