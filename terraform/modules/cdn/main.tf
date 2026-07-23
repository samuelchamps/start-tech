resource "aws_cloudfront_origin_access_control" "oac" {
  name                              = "starttech-oac"
  description                       = "Origin Access Control for S3"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}

resource "aws_cloudfront_distribution" "frontend" {

  enabled             = true
  default_root_object = "index.html"

  ###################################################
  # S3 Origin
  ###################################################
  origin {
    domain_name              = var.bucket_domain_name
    origin_id                = "S3-Frontend"
    origin_access_control_id = aws_cloudfront_origin_access_control.oac.id

    s3_origin_config {
      origin_access_identity = ""
    }
  }

  ###################################################
  # ALB Origin
  ###################################################
  origin {
    domain_name = var.alb_dns_name
    origin_id   = "ALB-Backend"

    custom_origin_config {
      http_port  = 80
      https_port = 443

      # Change to https-only if your ALB has HTTPS configured
      origin_protocol_policy = "http-only"

      origin_ssl_protocols = [
        "TLSv1.2"
      ]
    }
  }

  ###################################################
  # Default Behaviour (Frontend)
  ###################################################
  default_cache_behavior {

    target_origin_id       = "S3-Frontend"
    viewer_protocol_policy = "redirect-to-https"
    compress               = true

    allowed_methods = [
      "GET",
      "HEAD",
      "OPTIONS"
    ]

    cached_methods = [
      "GET",
      "HEAD"
    ]

    forwarded_values {
      query_string = false

      cookies {
        forward = "none"
      }
    }
  }

  ###################################################
  # API Behaviour
  ###################################################
  ordered_cache_behavior {

    path_pattern = "/api/*"

    target_origin_id       = "ALB-Backend"
    viewer_protocol_policy = "redirect-to-https"
    compress               = true

    allowed_methods = [
      "GET",
      "HEAD",
      "OPTIONS",
      "PUT",
      "POST",
      "PATCH",
      "DELETE"
    ]

    cached_methods = [
      "GET",
      "HEAD"
    ]

    forwarded_values {
      query_string = true

      headers = [
        "*"
      ]

      cookies {
        forward = "all"
      }
    }
  }

  ###################################################
  # SPA Error Pages
  ###################################################
  custom_error_response {
    error_code            = 403
    response_code         = 200
    response_page_path    = "/index.html"
    error_caching_min_ttl = 0
  }

  custom_error_response {
    error_code            = 404
    response_code         = 200
    response_page_path    = "/index.html"
    error_caching_min_ttl = 0
  }

  ###################################################
  # Restrictions
  ###################################################
  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  ###################################################
  # SSL Certificate
  ###################################################
  viewer_certificate {
    cloudfront_default_certificate = true
  }

  ###################################################
  # Price Class
  ###################################################
  price_class = "PriceClass_100"

  ###################################################
  # Tags
  ###################################################
  tags = {
    Name = "starttech-cloudfront"
  }
}

###################################################
# Allow CloudFront to Read from S3
###################################################

resource "aws_s3_bucket_policy" "frontend" {
  bucket = var.bucket_name

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Sid    = "AllowCloudFrontServicePrincipal"
        Effect = "Allow"

        Principal = {
          Service = "cloudfront.amazonaws.com"
        }

        Action = "s3:GetObject"

        Resource = "arn:aws:s3:::${var.bucket_name}/*"

        Condition = {
          StringEquals = {
            "AWS:SourceArn" = aws_cloudfront_distribution.frontend.arn
          }
        }
      }
    ]
  })
}