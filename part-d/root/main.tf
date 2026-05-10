variable "project" {
  type    = string
  default = "bse6-pipeline"
}

variable "environment" {
  type    = string
  default = "dev"
}

locals {
  prefix = "${var.project}-${var.environment}"

  common_tags = {
    Project     = var.project
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

module "input_bucket" {
  source = "../modules/s3-bucket"

  bucket_name       = "${local.prefix}-input"
  enable_versioning = false
  tags              = merge(local.common_tags, { Purpose = "Input" })
}

module "processed_bucket" {
  source = "../modules/s3-bucket"

  bucket_name       = "${local.prefix}-processed"
  enable_versioning = true
  tags              = merge(local.common_tags, { Purpose = "Processed" })
}

module "logs_bucket" {
  source = "../modules/s3-bucket"

  bucket_name       = "${local.prefix}-logs"
  enable_versioning = false
  tags              = merge(local.common_tags, { Purpose = "Logs" })
}