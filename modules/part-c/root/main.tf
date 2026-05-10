module "app_bucket" {
  source = "../../modules/s3-bucket"

  bucket_name       = "bse6-lab7-app-bucket"
  enable_versioning = true

  tags = {
    Name        = "Application Bucket"
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}

module "logs_bucket" {
  source = "../../modules/s3-bucket"

  bucket_name       = "bse6-lab7-logs-bucket"
  enable_versioning = false

  tags = {
    Name        = "Logs Bucket"
    Environment = "dev"
    Purpose     = "Log Storage"
  }
}

module "backup_bucket" {
  source = "../../modules/s3-bucket"

  bucket_name       = "bse6-lab7-backup-bucket"
  enable_versioning = true

  tags = {
    Name    = "Backup Bucket"
    Purpose = "Backup"
  }
}