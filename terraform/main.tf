terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = var.region
}

module "networking" {
  source = "./modules/networking"

  project_name          = var.project_name
  region                = var.region
  vpc_cidr              = var.vpc_cidr
  public_subnet_1_cidr  = var.public_subnet_1_cidr
  public_subnet_2_cidr  = var.public_subnet_2_cidr
  private_subnet_1_cidr = var.private_subnet_1_cidr
  private_subnet_2_cidr = var.private_subnet_2_cidr
}

module "eks" {
  source = "./modules/eks"

  project_name    = var.project_name
  cluster_name    = var.cluster_name
  cluster_version = var.cluster_version

  vpc_id             = module.networking.vpc_id
  public_subnet_ids  = module.networking.public_subnet_ids
  private_subnet_ids = module.networking.private_subnet_ids
}

module "storage" {
  source = "./modules/storage"

  project_name = var.project_name
}

module "database" {
  source = "./modules/database"

  project_name = var.project_name

  vpc_id                     = module.networking.vpc_id
  private_subnet_ids         = module.networking.private_subnet_ids
  eks_node_security_group_id = module.eks.cluster_security_group_id

  db_username = var.db_username
  db_password = var.db_password
}

module "iam" {

  source = "./modules/iam"

  project_name = var.project_name

}

module "cdn" {
  source = "./modules/cdn"

  project_name       = var.project_name
  bucket_name        = module.storage.bucket_name
  bucket_domain_name = module.storage.bucket_domain_name

  alb_dns_name = "a7e2fabbddb0b48d39ffb2835950886f-792339700.us-east-1.elb.amazonaws.com"
}