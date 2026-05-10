resource "aws_s3_bucket" "bucket_a" {
  bucket = "bse6-lab7-state-bucket-a"

  tags = {
    Name = "Bucket A"
    Lab  = "Lab7-PartB"
  }
}

resource "aws_s3_bucket" "bucket_secondary" {
  bucket = "bse6-lab7-state-bucket-b"

  tags = {
    Name = "Bucket B"
    Lab  = "Lab7-PartB"
  }
}

output "bucket_a_id" {
  value = aws_s3_bucket.bucket_a.id
}

output "bucket_secondary_id" {
  value = aws_s3_bucket.bucket_secondary.id
}