####################################
# S3 Bucket
####################################

resource "aws_s3_bucket" "frontend" {
  bucket = "${var.project_name}-frontend-bucket-samuelchamps"

  tags = {
    Name = "${var.project_name}-frontend-bucket"
  }
}

####################################
# Bucket Versioning
####################################

resource "aws_s3_bucket_versioning" "frontend" {
  bucket = aws_s3_bucket.frontend.id

  versioning_configuration {
    status = "Enabled"
  }
}

####################################
# Block Public Access
####################################

resource "aws_s3_bucket_public_access_block" "frontend" {
  bucket = aws_s3_bucket.frontend.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}


####################################
# ECR Repository
####################################

resource "aws_ecr_repository" "backend" {
  name = "${var.project_name}-backend-api"

  image_scanning_configuration {
    scan_on_push = true
  }

  image_tag_mutability = "MUTABLE"
}