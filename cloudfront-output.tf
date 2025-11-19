output "cloudfront_domain" {
  value = aws_cloudfront_distribution.nginx_ec2.domain_name
}
