output "app_bucket_id" {
  value = module.app_bucket.bucket_id
}

output "app_bucket_arn" {
  value = module.app_bucket.bucket_arn
}

output "logs_bucket_id" {
  value = module.logs_bucket.bucket_id
}

output "backup_bucket_id" {
  value = module.backup_bucket.bucket_id
}