resource "aws_cloudfront_distribution" "nginx_ec2" {
  enabled         = true
  is_ipv6_enabled = true
  comment         = "CloudFront in front of EC2 with NGINX on port 80"

  origin {
    domain_name = module.ec2_public.public_dns
    origin_id   = "ec2-nginx-origin"

    custom_origin_config {
      http_port              = 80
      https_port             = 443
      origin_protocol_policy = "http-only"
      origin_ssl_protocols   = ["TLSv1.2"]
    }
  }


  default_cache_behavior {
    target_origin_id = "ec2-nginx-origin"

    # Clients must use HTTPS; HTTP will be redirected to HTTPS
    viewer_protocol_policy = "redirect-to-https"

    allowed_methods = ["GET", "HEAD", "OPTIONS"]
    cached_methods  = ["GET", "HEAD"]

    compress = true

    forwarded_values {
      query_string = true

      cookies {
        forward = "all"
      }
    }
  }

  # --- Viewer certificate (CloudFront default *.cloudfront.net) ---
  viewer_certificate {
    cloudfront_default_certificate = true
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  # Cheaper regions only (US, Canada, Europe)
  price_class = "PriceClass_100"
}
