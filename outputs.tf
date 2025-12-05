output "bucket_arn" {
  description = "S3 bucket name"
  value       = aws_s3_bucket.bucket.arn
}

output "bucket_url" {
  description = "bucket name URL"
  value       = "https://${aws_s3_bucket.bucket.bucket_domain_name}"
}