output "vpc_id" {
  value = module.networking.vpc_id
}

output "public_subnet_ids" {
  value = module.networking.public_subnet_ids
}

output "private_subnet_ids" {
  value = module.networking.private_subnet_ids
}

output "cluster_name" {
  value = module.eks.cluster_name
}

output "cluster_endpoint" {
  value = module.eks.cluster_endpoint
}

output "cluster_arn" {
  value = module.eks.cluster_arn
}

output "bucket_name" {
  value = module.storage.bucket_name
}

output "bucket_arn" {
  value = module.storage.bucket_arn
}

output "ecr_repository_name" {
  value = module.storage.ecr_repository_name
}

output "ecr_repository_url" {
  value = module.storage.ecr_repository_url
}

output "db_endpoint" {
  value = module.database.db_endpoint
}

output "db_name" {
  value = module.database.db_name
}

output "grader_username" {

  value = module.iam.grader_username

}

output "grader_access_key_id" {

  value = module.iam.grader_access_key_id

}

output "grader_secret_access_key" {

  value = module.iam.grader_secret_access_key

  sensitive = true

}

output "cloudfront_domain_name" {
  value = module.cdn.cloudfront_domain_name
}

output "cloudfront_distribution_id" {
  value = module.cdn.distribution_id
}