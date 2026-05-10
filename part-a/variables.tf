variable "project_name" {
  type        = string
  description = "Name of the project used as a prefix for all resources"
}

variable "environment" {
  type        = string
  description = "Deployment environment: dev, staging, or prod"
  default     = "dev"
}

variable "bucket_count" {
  type        = number
  description = "Number of S3 buckets to create"
  default     = 1
}

variable "enable_versioning" {
  type        = bool
  description = "Whether to enable versioning on the S3 bucket"
  default     = false
}

variable "resource_tags" {
  type        = map(string)
  description = "Tags to apply to all resources"

  default = {
    ManagedBy = "Terraform"
  }
}