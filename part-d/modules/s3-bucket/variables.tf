variable "bucket_name" {
  type        = string
  description = "Name of the S3 bucket to create"
}

variable "enable_versioning" {
  type        = bool
  description = "Whether to enable versioning"
  default     = false
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to the bucket"
  default     = {}
}