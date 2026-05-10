output "bucket_id" {
  description = "The unique ID of the created S3 bucket"
  value       = aws_s3_bucket.main.id
}

output "bucket_arn" {
  description = "The ARN of the S3 bucket"
  value       = aws_s3_bucket.main.arn
}

output "versioning_status" {
  description = "Current versioning status of the bucket"
  value       = aws_s3_bucket_versioning.main.versioning_configuration[0].status
}

output "applied_tags" {
  description = "All tags applied to the bucket"
  value       = aws_s3_bucket.main.tags_all
}