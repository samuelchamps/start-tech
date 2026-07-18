#############################################
# Grader IAM User
#############################################

resource "aws_iam_user" "grader" {
  name = "${var.project_name}-grader"

  tags = {
    Name = "${var.project_name}-grader"
  }
}

#############################################
# Custom IAM Policy
#############################################

resource "aws_iam_policy" "grader_policy" {

  name = "${var.project_name}-grader-policy"

  policy = jsonencode({

    Version = "2012-10-17"

    Statement = [

      {
        Sid    = "GraderReadOnlyS3"
        Effect = "Allow"

        Action = [
          "s3:ListAllMyBuckets",
          "s3:GetBucketPublicAccessBlock",
          "s3:ListBucket"
        ]

        Resource = "*"
      },

      {
        Sid    = "GraderReadOnlyCloudFront"
        Effect = "Allow"

        Action = [
          "cloudfront:ListDistributions",
          "cloudfront:GetDistributionConfig"
        ]

        Resource = "*"
      },

      {
        Sid    = "GraderReadOnlyEKS"
        Effect = "Allow"

        Action = [
          "eks:DescribeCluster",
          "eks:ListNodegroups",
          "eks:DescribeNodegroup"
        ]

        Resource = "*"
      },

      {
        Sid    = "GraderReadOnlyElastiCache"
        Effect = "Allow"

        Action = [
          "elasticache:DescribeCacheClusters"
        ]

        Resource = "*"
      }

    ]

  })
}

#############################################
# Attach Policy
#############################################

resource "aws_iam_user_policy_attachment" "grader" {

  user = aws_iam_user.grader.name

  policy_arn = aws_iam_policy.grader_policy.arn

}

#############################################
# Access Key
#############################################

resource "aws_iam_access_key" "grader" {

  user = aws_iam_user.grader.name

}