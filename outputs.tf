output "app_public_ip" {
  description = "Public IP of the EC2 app instance"
  value       = aws_instance.app.public_ip
}

output "app_url_direct" {
  description = "Direct URL to reach the app on EC2"
  value       = "http://${aws_instance.app.public_dns}:${var.app_port}"
}

output "db_endpoint" {
  description = "RDS MySQL endpoint"
  value       = aws_db_instance.mysql.address
}

output "s3_bucket_name" {
  description = "S3 bucket for app storage"
  value       = aws_s3_bucket.storage.bucket
}

output "cloudfront_domain_name" {
  description = "CloudFront domain name"
  value       = aws_cloudfront_distribution.app_cdn.domain_name
}

output "cloudfront_url" {
  description = "HTTPS URL for the app via CloudFront"
  value       = "https://${aws_cloudfront_distribution.app_cdn.domain_name}"
}
